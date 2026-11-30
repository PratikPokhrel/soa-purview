import type { Register } from 'claude-code'

// The research subagents live in the project's own .claude/agents folder, which Claude Code loads natively
// (as research-scout, research-verifier, research-reviewer). This plugin only checks they are there and valid,
// then hands the main session the playbook naming them.
const AGENTS_DIR = '.claude/agents'
const ROLES = { scout: 'research-scout', verifier: 'research-verifier', reviewer: 'research-reviewer' } as const

const DEPTHS = {
  quick: { rule: '2 sub-questions, one research round, reviewer optional', rounds: 'no second round' },
  standard: { rule: '3-5 sub-questions, at most one extra round', rounds: 'one extra round allowed' },
  deep: { rule: '6-8 sub-questions, up to two extra rounds', rounds: 'up to two extra rounds' },
} as const
type Depth = keyof typeof DEPTHS

type AgentFile = { name: string; description: string; prompt: string }

/** Reads an agent file's frontmatter name/description and body; returns a problem string if it isn't usable. */
export function parseAgent(text: string): AgentFile | string {
  const m = /^---\r?\n([\s\S]*?)\r?\n---\r?\n?([\s\S]*)$/.exec(text)
  if (!m) return 'no frontmatter'
  const meta: Record<string, string> = {}
  for (const line of (m[1] ?? '').split(/\r?\n/)) {
    const kv = /^([A-Za-z][\w-]*):\s*(.*)$/.exec(line)
    if (kv) meta[(kv[1] ?? '').toLowerCase()] = (kv[2] ?? '').trim().replace(/^["']|["']$/g, '')
  }
  const prompt = (m[2] ?? '').trim()
  if (!meta.name || !meta.description || !prompt) return 'needs name, description and a body'
  return { name: meta.name, description: meta.description, prompt }
}

/** Finds the agents in .claude/agents; returns agent names keyed by name, and any problems. */
async function findAgents($: any): Promise<{ names: Record<string, string>; problems: string[] }> {
  const names: Record<string, string> = {}
  const problems: string[] = []
  const dir = `${await $.session.root()}/${AGENTS_DIR}`
  if (!(await $.fs.exists(dir))) return { names, problems: [`${AGENTS_DIR}/ not found in the project`] }
  for (const entry of await $.fs.list(dir)) {
    if (entry.kind !== 'file' || !entry.name.endsWith('.md')) continue
    try {
      const parsed = parseAgent(await $.fs.read(`${dir}/${entry.name}`))
      if (typeof parsed === 'string') problems.push(`${entry.name}: ${parsed}`)
      else names[parsed.name] = parsed.name
    } catch (err) {
      problems.push(`${entry.name}: ${err instanceof Error ? err.message : String(err)}`)
    }
  }
  return { names, problems }
}

const USAGE = [
  'Usage: /research [--quick | --deep] <question>',
  '',
  '  /research Does Purview DLP satisfy ISM-0565 for inbound email?',
  '  /research --deep Compare Microsoft Purview and Netskope for Australian PROTECTED data',
  '',
  `Agents come from ${AGENTS_DIR}/ (research-scout, research-verifier, research-reviewer).`,
  'Reports are written to research/<date>-<slug>/REPORT.md with a NOTES.md evidence log.',
].join('\n')

export const register: Register = on => {
  on('session.start', async ($, e, next) => {
    const result = await next(e)
    await $.command.register({
      name: 'research',
      description: 'Advanced multi-agent research: scouts in parallel, verifier, reviewer, cited report',
      argumentHint: '[--quick|--deep] <question>',
    })
    return result
  })

  on('command.run', { command: 'research' }, async ($, e) => {
    let args = e.args.trim()
    let depth: Depth = 'standard'
    const flag = /^--(quick|deep|standard)\b\s*/.exec(args)
    if (flag) {
      depth = flag[1] as Depth
      args = args.slice(flag[0].length).trim()
    }

    const { names, problems } = await findAgents($)
    const scout = names[ROLES.scout]
    const verifier = names[ROLES.verifier]
    const reviewer = names[ROLES.reviewer]
    const missing = Object.values(ROLES).filter(r => !names[r])
    const found = Object.keys(names).map(n => `  ${n}`).join('\n') || '  (none)'
    const problemText = problems.length ? `\nProblems:\n  ${problems.join('\n  ')}` : ''

    if (!args) return { text: `${USAGE}\n\nAgents found:\n${found}${problemText}`, isTextDisplayOnly: true }
    if (!scout || !verifier || !reviewer) {
      return {
        text: `Can't start: missing agent file(s) in ${AGENTS_DIR}/: ${missing.join(', ')}.\nAgents found:\n${found}${problemText}`,
        isTextDisplayOnly: true,
      }
    }

    const today = new Date().toISOString().slice(0, 10)
    const playbook = (await $.fs.read(`${$.plugin.root}/playbook.md`))
      .replaceAll('{{scout}}', scout)
      .replaceAll('{{verifier}}', verifier)
      .replaceAll('{{reviewer}}', reviewer)
      .replaceAll('{{depth}}', depth)
      .replaceAll('{{depthRule}}', DEPTHS[depth].rule)
      .replaceAll('{{rounds}}', DEPTHS[depth].rounds)
      .replaceAll('{{today}}', today)

    // The playbook reaches the model as hidden context; the visible turn is just the question.
    // A command.run hook can't submit a prompt itself (it would wait on the turn the hook holds),
    // so a timer submits it just after the hook returns; it then runs once the session is idle.
    $.clock.after(0, () => void $.prompt.submit({ text: `Research (${depth}): ${args}` }))
    return {
      text: `Research started (${depth}) with agents from ${AGENTS_DIR}/.${problemText}`,
      context: [playbook],
    }
  })
}
