# soa-purview

A Microsoft Purview lab for **Meridian Partners Australia**, a fictional Australian audit, tax and advisory firm. It includes a Statement of Applicability (SoA) and the scripts that build the controls.

## Frameworks

The SoA maps controls to 8 frameworks only. Each one has a single job:

| Framework | Role in this project |
|---|---|
| ISO/IEC 27001:2022 | Management system (ISMS) |
| NIST SP 800-37 r2 (RMF) | Process |
| NIST SP 800-53 r5.2.0 | Mapping key: every control row has exactly one 800-53 control |
| ASD ISM (at OFFICIAL: Sensitive) and Essential Eight | Selection basis |
| OAIC (Privacy Act, NDB) and APRA CPS 234 | Obligations |
| NIST CSF 2.0 | Reporting |

Laws such as the Corporations Act, AML/CTF Act, TASA and PSPF are recorded as *legal drivers*. They explain why a control exists, but they aren't mapped or assessed.

## Layout

| Path | Contents |
|---|---|
| `deliverables/` | SoA (v0.2 is current) and the Information Asset Register |
| `entra/` | Scripts that create the lab users and groups, and enable container labels |
| `purview/` | Sensitivity labels, label policies, and the government protective-marking DLP policy |
| `scripts/` | Data flattening and the SoA generator (`build_soa_v02.py`) |
| `data/` | NIST CSF 2.0, SP 800-53 and ASD ISM catalogues, flattened to TSV |
| `research/` | Research reports and notes, with fact-checked sources |
| `.claude/` | Knowledgebase (build log, operating model), skills and research agents |
| `plugins/research/` | The `/research` Claude Code plugin |

All names, people and the organisation are fictional.
