\# The Lost Island



A text adventure game developed in \*\*Inform 7\*\*.



\## Project Structure



\- `The lost Island - Git.inform/` – Main Inform 7 project.

&#x20; - `Source/story.ni` – Main source code.

&#x20; - `Settings.plist` – Project settings.

&#x20; - `Skein.skein` – Gameplay testing history.

&#x20; - `uuid.txt` – Project identifier.

\- `The lost Island - Git.materials/` – Project materials and supporting assets.



\## Development



The project is maintained using Git and GitHub.



\- \*\*Main branch:\*\* `main`

\- \*\*Repository:\*\* Private GitHub repository.

\- \*\*Version control:\*\* GitHub Desktop.



\## AI-Assisted Development



ChatGPT and Claude.ai may be used to:



\- Review and audit Inform 7 source code.

\- Identify logical errors and potential bugs.

\- Suggest improvements to game mechanics.

\- Help implement new features.



\### Important Rules



1\. `Source/story.ni` is the authoritative source code.

2\. Always work with the latest version of the source file.

3\. Review all AI-generated changes before accepting them.

4\. Never overwrite the source code without reviewing the differences.

5\. Compile and test the game after code changes.

6\. Commit working changes to Git regularly.

7\. Do not modify the original project outside this repository.



\## Version Control Workflow



1\. Fetch or pull the latest changes.

2\. Make changes to the source code.

3\. Review the differences in GitHub Desktop.

4\. Compile and test the project in Inform 7.

5\. Commit verified changes.

6\. Push commits to GitHub.

## Dialogue Authoring

See [Documentation/DIALOGUE_AUTHORING.md](Documentation/DIALOGUE_AUTHORING.md) for the dialogue tables, editing recipes, verification notes, and a hand-off prompt for ChatGPT, Claude, and Gemini.

For spreadsheet editing, open [Dialogue/dialogue_workbook.xlsx](Dialogue/dialogue_workbook.xlsx) in LibreOffice Calc and follow [Documentation/DIALOGUE_WORKBOOK.md](Documentation/DIALOGUE_WORKBOOK.md). The readable one-file overview is [Dialogue/dialogue_overview.md](Dialogue/dialogue_overview.md).

## Audit remediation

See [Documentation/AUDIT_REMEDIATION.md](Documentation/AUDIT_REMEDIATION.md) for the plan, decisions, the v1.0.0–v1.7.0 version record, and the 26-scenario acceptance result for the findings in the technical audit. The remediation lives on `fix/audit-remediation-b6d0dc7` and has not been merged into `main`. The public fork snapshot is at <https://github.com/hadrino/The-lost-Island-audit-remediation>.
