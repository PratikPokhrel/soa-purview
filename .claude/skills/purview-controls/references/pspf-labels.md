# Australian Government PSPF Label Taxonomy & Email Markings for Purview

Source: Microsoft Learn ANZ PSPF guide (pspf-required-labels, pspf-dlp-marking, pspf-requirements; updated 2026-09-01; based on PSPF Release 2024 and ISM March 2025). Confirm against the current PSPF Policy 8 and Annex F (Email Protective Marking Standard) before production use.

## Published label taxonomy (OFFICIAL: Sensitive / PROTECTED tenant)

```
UNOFFICIAL
OFFICIAL
OFFICIAL: Sensitive            (parent)
  ├ OFFICIAL: Sensitive
  ├ OFFICIAL: Sensitive Personal Privacy
  ├ OFFICIAL: Sensitive Legal Privilege
  └ OFFICIAL: Sensitive Legislative Secrecy
PROTECTED                      (parent)
  ├ PROTECTED
  ├ PROTECTED Personal Privacy
  ├ PROTECTED Legal Privilege
  ├ PROTECTED Legislative Secrecy
  └ PROTECTED CABINET
```
- Labels are single choices: every classification + caveat/IMM combination is its own sublabel.
- Caveats (e.g. CABINET) only with PROTECTED or higher. IMMs are optional under PSPF Policy 8.
- NATIONAL CABINET is being phased out - keep existing label but remove it from label policies.
- Multiple IMMs order: classification → caveat → most sensitive IMM → less sensitive IMM. Beware x-header length truncation.
- **Unpublished** (ISM-0272): SECRET, TOP SECRET (and PROTECTED if the system is only authorised to OS) - publish only to a break-glass admin so DLP/auto-labelling can use them.
- Optional encryption sublabels, e.g. *OFFICIAL: Sensitive Internal Only*, *Recipients Only*, *Project X Only*.
- Recommended colours (PSPF 2026 guidance quoted by Microsoft): grey, yellow, blue for colour markings.

## X-Protective-Marking header (Annex F syntax)
```
X-Protective-Marking: VER=<version>, NS=gov.au, SEC=<classification>, CAVEAT=<type>:<value>,
  EXPIRES=<date|event>, DOWNTO=<classification>, ACCESS=<IMM>, NOTE=<comment>, ORIGIN=<authorEmail>
```
Microsoft's guide notes the standard VER as v2018.6 while its example rules use `VER=2024.1` - use the version your PSPF release specifies. ORIGIN must not change on reply/forward; use a generic address if stamped by rule.

| Label | Header value | Subject marking |
|---|---|---|
| UNOFFICIAL | `VER=2024.1, NS=gov.au, SEC=UNOFFICIAL` | `[SEC=UNOFFICIAL]` |
| OFFICIAL | `… SEC=OFFICIAL` | `[SEC=OFFICIAL]` |
| OFFICIAL: Sensitive | `… SEC=OFFICIAL:Sensitive` | `[SEC=OFFICIAL:Sensitive]` |
| OS Personal Privacy | `… SEC=OFFICIAL:Sensitive, ACCESS=Personal-Privacy` | `[SEC=OFFICIAL:Sensitive, ACCESS=Personal-Privacy]` |
| OS Legal Privilege | `… ACCESS=Legal-Privilege` | same pattern |
| OS Legislative Secrecy | `… ACCESS=Legislative-Secrecy` | same pattern |
| PROTECTED | `… SEC=PROTECTED` | `[SEC=PROTECTED]` |
| PROTECTED CABINET | `… SEC=PROTECTED, CAVEAT=SH:CABINET` | `[SEC=PROTECTED, CAVEAT=SH:CABINET]` |

## Implementation pattern
- **One Exchange DLP policy** ("EXO - Add PSPF x-header and subject marking"), **one rule per label**: condition = label is X; actions = *Set header* `X-Protective-Marking` and *Modify subject* (remove regex `\s*?\[SEC=.*?\]`, append marking); exception = header already present.
- X-header is primary; subject marking is auxiliary; x-header wins if they conflict.
- Inbound: service-side auto-labelling maps received `X-Protective-Marking` / subject markings to the matching label (receipt-time classification, not user marking - document re ISM-0271).
- Blocking rule: header/subject/label = SECRET or TOP SECRET → block, high severity, incident report (ISM-0565, ISM-1023).
- Downgrade detection: DLP rule matching earlier marking text in body higher than current label (ISM-1089 compensating control).
- Licence check: using **sensitivity labels as DLP conditions** and auto-labelling may require E5/Purview Suite - verify in tenant before relying on Business Premium.
