# Output templates

The agent reads the relevant template before generating in that format, so editing a
file here changes what it produces. Add your own — mention it during Step 4 and the
agent will offer to save it.

| File | Format |
|---|---|
| `tabular.md` | Markdown tables grouped by module. Good for review in a PR or Confluence. |
| `gherkin.feature` | BDD / Gherkin, tagged by type and priority. |
| `zephyr-scale-jira.csv` | Zephyr Scale (Jira) import. Multi-step: repeat the row with `Name` blank. |
| `testrail.csv` | TestRail import. Steps and expected results are newline-separated in one cell. |
| `xray.csv` | Xray (Jira) import. Multi-step: repeat the row with the same `TCID`. |

## ⚠️ Verify the CSV headers against your own instance

**The three CSV templates are starting points, not authoritative schemas.** Importer
columns differ by tool version, by edition (Zephyr Squad vs Scale vs Cloud), and by
whatever custom fields your admin configured. These reflect common default layouts —
they are not guaranteed to match your instance.

Before the first bulk import:

1. Export a handful of existing test cases from your tool and compare the headers.
2. Fix the template here to match what you exported.
3. Dry-run the import with 2–3 rows into a scratch folder before importing a full suite.

A mismatched header usually fails loudly, but the bad case is a column that silently
imports into the wrong field — which is why the small dry-run matters.
