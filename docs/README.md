# Documentation

Choose the section by the question you want to answer. Paths in commands are relative to the repository root unless stated otherwise.

| Question | Start here |
| --- | --- |
| What should the planner do? | [Project specification](architecture/project-specification.md) |
| How is the code organized? | [Project structure](architecture/project-structure.md) |
| What is running, and how are environments separated? | [Local environments](architecture/local-environments.md) |
| How do I start or connect to the database? | [Database operating guide](development/database.md) |
| How do issues, branches, PRs, and CI work in this project? | [Development workflow](development/workflow.md) |
| What should I learn next? | [Five-step learning path](learning/README.md) |
| What have I practiced or demonstrated? | [Learning progress](learning/progress.md) |
| Where are the original ideas and old ticket references? | [Original notes](history/original-notes.md), [ticket migration](history/ticket-migration.md) |

## Where new documents belong

- `architecture/`: requirements, structure, relationships, and design decisions. Distinguish planned behavior from implemented behavior.
- `development/`: operational instructions, troubleshooting, and contribution workflow.
- `learning/`: explanations, guided inspection, independent exercises, and learning evidence. Publish a lesson when there is something concrete to explain or practice; keep future topics in the learning path rather than adding empty lessons.
- `history/`: original notes and reference mappings. Current scope and delivery status belong in [GitHub Issues](https://github.com/Sonne1996/Personal-Goal-Planner/issues) and the [Kanban board](https://github.com/users/Sonne1996/projects/3/views/1).

The root [README](../README.md) is the project entry point. [AGENTS.md](../AGENTS.md) remains at the root so agents discover it. Tool-specific usage stays beside the scripts in [scripts/README.md](../scripts/README.md). The independent playground code remains outside this repository.
