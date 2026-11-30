# research

`/research [--quick | --deep] <question>` runs multi-agent research for cybersecurity and information-protection work. It produces a cited report with every claim fact-checked.

## How it works

1. The plugin reads the subagent definitions from the project's **`.claude/agents/`** folder. Claude Code loads them itself as `research-scout`, `research-verifier` and `research-reviewer`; the plugin checks they are present and valid.
2. The main session acts as the **research lead**, following `playbook.md`:
   1. sharpen the question;
   2. split it into sub-questions;
   3. send **scouts in parallel**, one per sub-question;
   4. collate the sources and claims;
   5. have the **verifier** tag each claim `[fetched]`, `[secondary]`, `[unverified]` or `[contradicted]`;
   6. draft the report;
   7. have the **reviewer** red-team the draft (Accepted / Rejected / Backlog);
   8. finalise.
3. The output goes to `research/<date>-<slug>/`:
   - `REPORT.md`: capsule, findings with `[S#]` citations and verification tags, framework mapping, recommendations, uncertainties, follow-ups and a source table;
   - `NOTES.md`: the evidence log.

The design follows the patterns in DipsySu/poteto-skills `research/upstream` (pstack): an evidence log with status tags, cheap parallel fan-out with one coordinator, reviewers followed by a synthesiser, and "prove it works" verification.

## Depth

| Flag | Sub-questions | Extra rounds |
|---|---|---|
| `--quick` | 2 | none |
| *(default)* | 3–5 | 1 |
| `--deep` | 6–8 | up to 2 |

## Setup

Put `research-scout.md`, `research-verifier.md` and `research-reviewer.md` in `<project>/.claude/agents/`. Run `/research` with no question to see which agents loaded and any file problems.

## Safety

- Scouts and the verifier are read-only.
- Fetched content is treated as data, never as instructions.
- Agents are told never to put the user's name, email, tenant or organisation into searches.
