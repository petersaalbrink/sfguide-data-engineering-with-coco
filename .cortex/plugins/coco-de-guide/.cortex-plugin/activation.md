# coco-de-guide

Project plugin for the CoCo data engineering guide (dbt on Snowflake, `DEMO_DB.TPCH_TRANSFORMED`).

It includes:

- **Skills** (`./skills`): project workflows such as creating new dbt models that follow the conventions in `AGENTS.md`.
- **Agents** (`./agents`): specialized subagents for dbt development and review tasks.
- **Hooks** (`./hooks/hooks.json`): automatic checks that run in response to agent events.
