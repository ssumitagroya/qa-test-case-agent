# QA Test Case Chatbot Agent

A conversational QA assistant for generating test cases from requirements, BRDs, designs, and feature descriptions.

## What it does

- Guides users with follow-up questions and captures complete context before generating cases
- Supports plain text, user stories, BRDs, Figma links, API descriptions, and file paths
- Produces test cases in table, BDD/Gherkin, Markdown, or step-by-step formats
- Exports results for common test management systems like Jira, Zephyr, TestRail, and Xray

## AI provider setup

This agent works with:

- OpenAI via `OPENAI_API_KEY`
- Anthropic / Claude via `ANTHROPIC_API_KEY`
- Google Gemini via `GEMINI_API_KEY`

Optional settings:

- `AI_PROVIDER` = `openai`, `anthropic`, or `gemini`
- `AI_MODEL` = model name to use

## Configuration

Create a runtime config file:

```bash
cp .env.example .env
```

Edit `.env` and add your provider and API key:

```env
AI_PROVIDER=anthropic
AI_MODEL=claude-3-5-sonnet-latest
ANTHROPIC_API_KEY=your_key_here
```

Or export values in your shell:

```bash
export ANTHROPIC_API_KEY="your_key_here"
export AI_PROVIDER="anthropic"
export AI_MODEL="claude-3-5-sonnet-latest"
```

## Run the agent

1. Ensure the environment variables are set in `.env` or your shell.
2. Start the agent using:

```bash
/manual-test-cases
```

3. Provide a prompt such as:

```text
Create test cases for the contract analysis assistant. Use tabular format and include positive, negative, edge, UI, API, and performance cases.
```

4. Answer any follow-up questions and choose where to save the output.

## Project structure

```text
.claude/skills/manual-test-cases/SKILL.md   agent instructions
templates/                                  output format templates
artifacts/                                  input files and sample documents
output/                                     generated test case output by default
```

## Templates

The `templates/` folder contains output templates and sample import formats. Check the relevant template before generating Jira, Zephyr, TestRail, or Xray exports.

## Agent capabilities

This agent generates test cases with:

1. Traceability references for every case, linked to BRD sections, requirement IDs, or user stories.
2. Test data for each case, including valid input, invalid input, and boundary conditions.
3. Risk-based prioritization such as smoke, regression, critical, high, medium, and low.
4. Export options for table, Gherkin, Markdown, CSV, and test-management-friendly formats.
5. Ambiguity detection with follow-up questions and clear assumption summaries.
6. Automatic generation of smoke, regression, functional, negative/edge, UI, and API suites.
7. Coverage gap detection for missing tests like error handling, performance, accessibility, or integration failures.
8. Conversational refinement based on statements like “make it shorter” or “only include high-risk cases”.
9. Reusable domain templates for legal, banking, healthcare, e-commerce, and SaaS workflows.
10. Versioned output storage so results are preserved and easy to compare.

## Moving this folder

If you relocate the workspace, update the `AGENT_HOME` path in [.claude/skills/manual-test-cases/SKILL.md](.claude/skills/manual-test-cases/SKILL.md) and reset any symlinks.
