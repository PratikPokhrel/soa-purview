import { expect, mock, test } from 'claude-code/testing'

// Frontmatter copied from the project's .claude/agents files (bodies shortened).
const FILES: Record<string, string> = {
  'research-scout.md':
    '---\nname: research-scout\ndescription: Gathers and reads sources for ONE sub-question.\nmodel: inherit\nclaude-model: sonnet\ntools: WebSearch, WebFetch, Read, Grep, Glob\nreadonly: true\n---\n\nYou are a research scout.\n',
  'research-verifier.md':
    '---\nname: research-verifier\ndescription: Fact-checks claims.\nmodel: inherit\ntools: WebFetch, WebSearch, Read, Grep, Glob\nreadonly: true\n---\n\nYou are the research verifier.\n',
  'research-reviewer.md':
    '---\r\nname: research-reviewer\r\ndescription: Red-team reviewer.\r\nmodel: inherit\r\ntools: Read, Grep, Glob, WebSearch, WebFetch\r\nreadonly: true\r\n---\r\n\r\nYou are the research reviewer.\r\n',
  'broken.md': 'no frontmatter here',
}
const PLAYBOOK = 'lead: {{scout}} | {{verifier}} | {{reviewer}} | depth={{depth}} | rule={{depthRule}} | {{today}}'

function engine(on: any, files: Record<string, string>) {
  const registered: any[] = []
  const submitted: string[] = []
  const clock = mock.clock(on)
  on('session.root', () => ({ value: '/proj' }))
  on('command.register', (_: any, e: any) => ({ value: { command: e.name } }))
  on('session.start', (_: any, e: any) => ({ cwd: e.cwd }))
  // The engine normalises paths for the OS (C:\proj\.claude\agents on Windows), so compare loosely.
  on('fs.exists', (_: any, e: any) => ({ value: /[\\/]proj[\\/]\.claude[\\/]agents$/.test(e.path) }))
  on('fs.list', () => ({
    value: Object.keys(files).map(name => ({ name, kind: 'file', size: 1, mtimeMs: 0 })),
  }))
  on('fs.read', (_: any, e: any) => {
    if (/[\\/]playbook\.md$/.test(e.path)) return { value: PLAYBOOK }
    const name = e.path.split(/[\\/]/).pop()
    if (name in files) return { value: files[name] }
    throw new Error(`ENOENT ${e.path}`)
  })
  on('agent.register', (_: any, e: any) => {
    registered.push(e)
    return { value: { agent: `research:${e.name}` } }
  })
  on('prompt.submit', (_: any, e: any) => {
    submitted.push(e.text)
    return { text: e.text }
  })
  return { registered, submitted, clock }
}

test('finds the .claude/agents files, registers nothing, and starts a deep research run', async ($, on) => {
  const { registered, submitted, clock } = engine(on, FILES)
  await $.session.start({ cwd: '/proj', surface: 'terminal', isInteractive: true })

  const out = await $.command.run({ command: 'research', args: '--deep Does Purview DLP meet ISM-0565?' } as any) // the kit fills origin and presentation
  await clock.advance(1) // the prompt is submitted by a timer after the command hook returns

  expect(registered.length).toBe(0) // Claude Code loads .claude/agents itself
  expect(out.text).toContain('Research started (deep)')
  expect(out.text).toContain('broken.md: no frontmatter')
  expect(out.context?.[0]).toContain('lead: research-scout | research-verifier | research-reviewer | depth=deep')
  expect(submitted.at(-1)).toBe('Research (deep): Does Purview DLP meet ISM-0565?')
})

test('no question shows usage and the loaded agents, and submits nothing', async ($, on) => {
  const { submitted } = engine(on, FILES)
  await $.session.start({ cwd: '/proj', surface: 'terminal', isInteractive: true })
  const out = await $.command.run({ command: 'research', args: '' } as any) // the kit fills origin and presentation
  expect(out.text).toContain('Usage: /research')
  expect(out.text).toContain('Agents found:')
  expect(out.text).toContain('  research-scout')
  expect(submitted.length).toBe(0)
})

test('a missing agent file stops the run with a clear message', async ($, on) => {
  const { 'research-verifier.md': _gone, ...rest } = FILES
  const { submitted } = engine(on, rest)
  await $.session.start({ cwd: '/proj', surface: 'terminal', isInteractive: true })
  const out = await $.command.run({ command: 'research', args: 'anything' } as any) // the kit fills origin and presentation
  expect(out.text).toContain("Can't start: missing agent file(s)")
  expect(out.text).toContain('research-verifier')
  expect(submitted.length).toBe(0)
})
