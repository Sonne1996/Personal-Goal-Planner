# Personal Goal Planner — Project Specification

Status: planned project. This document describes the intended application, not completed implementation.

Based on the original notes and the project clarification discussion of 3 December 2026. `docs/history/original-notes.md` (originally the local README) preserves the original idea; this document collects the clarified requirements and the questions still to be answered. The README created on GitHub is a separate document.

## 1. What I want to build

I want a personal goal planner that I mainly use at the end of the year to plan the next year, but also use during the year to record progress and adjust my plans.

It should support categories, subcategories, goals, subgoals, routines, and different ways of tracking progress. It needs to work for both abstract ambitions and precise targets. The application provides the tools; I still need to decide what makes a goal meaningful and how to measure it.

The application is for me initially. Multiple users are outside the current scope. I want to implement authentication myself later as a learning exercise.

## 2. Why I want to build it

Besides getting a working planner, I want to learn React, Spring Boot, and databases. I use React at work and want to understand the concepts well enough to apply them independently.

I expect to build the main project with AI assistance. Alongside it, I want a separate playground where I can recreate concepts myself and check whether I actually understand them.

Relevant learning topics include:

- React components, props, state, effects, routing, and application structure.
- Forms and schemas, with the exact libraries still to be decided.
- Policy management or authorization concepts used at work; whether these are custom application patterns still needs clarification.
- Spring Boot application structure, persistence with JPA, and database relationships.
- Authentication as a later exercise.

## 3. Planning structure

### Categories

Categories organize areas of life, such as Career, Personal, and Health. Categories can have subcategories, including further nested subcategories. For example, Career could contain Work — Inteco and Private Upskilling.

The maximum nesting depth and whether a goal can belong to multiple categories are still open questions. Category organization and goal relationships should be treated as separate concerns.

### Goals and shared subgoals

A goal can stand alone or contain subgoals. Subgoals can have their own subgoals.

A subgoal must be able to contribute to more than one parent goal. For example, “Learn React props” contributes to both “Build a React frontend without AI help” and “Create the planner application.” It should be one shared goal with one tracking history, rather than two copies that need separate updates.

This means goal relationships form a graph rather than a strict tree. Proposed technical constraint: prevent circular parent/subgoal relationships so that progress can be calculated consistently.

### Supporting relationships

Some activities support an outcome without directly determining its measured progress. The application should distinguish these supporting links from subgoal relationships used to calculate progress.

For example, CrossFit training and a daily calorie target can support a body-fat target. Completing a workout does not imply a calculated reduction in body-fat percentage.

The exact names and presentation of these relationship types remain to be designed.

## 4. Goals, routines, and tracking

A goal can describe a one-time outcome or a repeated target. A routine describes repetition and can exist independently or support another goal. “Train three times per week” can be both a goal and a routine; the model should allow this overlap.

Initial tracking capabilities should include:

| Tracking method | Example |
| --- | --- |
| Binary completion | Complete a one-time task or demonstrate an exercise |
| Checklist or steps | Complete the steps needed to learn a concept |
| Numeric accumulation | Read a number of pages or books |
| Recorded measurement | Log weight, body-fat percentage, or a running time |
| Time spent | Record time spent studying or training |
| Repeated completion target | Train three times in a calendar week |

Time tracking belongs in the intended toolkit, although its practical usefulness is still to be explored.

Manual tracking comes first. Different targets may need different units, directions, and completion rules. These details should be worked out through concrete features rather than assumed to fit one universal formula.

### Progress display and calculation

The user should be able to choose whether a goal displays a percentage or a less numerical representation, such as statuses and completed subgoals. Abstract goals do not need an artificial percentage.

The proposed default is that each direct subgoal has equal weight in its parent's progress. A subgoal can contain many steps while still counting as one direct contribution to each parent.

For example, a parent with four equally weighted subgoals could show 25% progress when one is complete and the other three have no progress. If that completed subgoal contains 100 steps, those steps do not become 100 separate contributions to its parent.

Still to decide:

- Whether partially completed subgoals contribute proportionally or only when complete.
- Whether custom weights are needed in the first version.
- How shared descendants are handled when several paths lead to the same ancestor, to avoid unintended double counting.
- How a goal combines its own measurements with progress from subgoals, if both are allowed.
- How recurring targets affect an annual goal's progress.
- How skipped, cancelled, or archived subgoals affect the calculation.

### Tracking history

Tracking must preserve dated log entries, not just the latest total. This supports reviewing progress over time and correcting earlier entries.

Examples include individual workouts, daily calorie entries, weekly measurements, time spent, and completed learning steps. The exact correction and deletion behavior remains to be defined; a full audit trail is not yet a confirmed requirement.

## 5. Example: health planning

An illustrative outcome is reaching a body-fat percentage of 10%. This is an example of modeling relationships, not a prescribed health target.

- The outcome is tracked through recorded body-fat measurements.
- A recurring check every seven days prompts recording weight and calculating or entering body-fat percentage. The calculation method is still unspecified.
- CrossFit, HIIT, and a daily calorie target support the outcome through links.
- A CrossFit goal can contain an exercise goal, with an easier exercise variant as a subgoal toward a harder variant.
- Training and exercise completion track the relevant training goals; they do not automatically change the body-fat measurement.

The model must make these relationships expressible without claiming that different kinds of progress are mathematically interchangeable.

## 6. Annual planning and calendar

Plans are organized around one year. Importing or carrying a plan into the following year is a later feature to make repeated planning easier. The rules for copying goals, routines, and historical progress remain open.

A calendar representation is needed to understand routines and tracking over time. For “train three times per week,” the initial requirement is to count any three workouts within a calendar week. Assigning specific training days can be considered later.

Calendar details still to decide include:

- Which views are needed first: weekly, monthly, or both.
- How planned activities and completed entries appear together.
- Week boundaries, timezone behavior, and routines that cross year boundaries.
- Whether “every seven days” means a fixed schedule or seven days after the previous completion.
- How missed occurrences, pauses, and rescheduling work.

The application's own calendar representation is part of the product requirements. Integration with an external calendar is a later step.

## 7. Technology and development approach

Confirmed stack:

| Area | Choice |
| --- | --- |
| Backend | Java and Spring Boot |
| Frontend | React |
| Styling | Tailwind CSS |
| Database | PostgreSQL |
| Frontend tooling | Node.js ecosystem; exact tooling to be selected |
| Local setup and deployment | Docker; exact service layout to be designed |

JPA is the intended persistence approach so entity mapping does not need to be written entirely by hand. Database structure and relationships still need deliberate design. Flyway is a candidate for migrations, not a confirmed choice. ORM mapping and schema migration solve different parts of persistence; the migration strategy remains open.

The earlier idea of starting with RAM-only logic has been replaced by feature-based vertical development. Each feature should connect the relevant React interface, Spring Boot logic, and PostgreSQL persistence from the beginning.

Core rules must remain testable. Progress calculations, shared-goal relationships, and recurring periods are particularly important test cases. Each vertical feature should also be checked through its persistence and interface behavior as appropriate.

Proposed architecture: keep domain and application logic separate from interface-specific code so it can later be reused by both the web API and an MCP interface. Spring Boot is the chosen backend foundation; MCP will still require its own interface work later.

## 8. Main project and learning playground

The main Git repository should contain only the planner project. A separate playground folder alongside the repository is agreed as the learning setup. It can contain its own React and Spring Boot applications for independently recreating concepts used in the planner.

Proposed database arrangement:

- Use separate planner and playground databases so experiments cannot change planner data.
- They may use the same schema structure, copied or recreated when useful for an exercise.
- A single local PostgreSQL service could host both databases; separate database containers are also possible.
- Do not require the playground to stay synchronized with every planner change.

Here, “same schema structure” means equivalent tables and relationships in separate databases, not both applications editing the same tables. The exact approach is a proposal to confirm during setup.

The desired development experience is to keep services running and see code changes quickly. React hot reload and an appropriate backend restart workflow should be configured. Whether that runs inside containers or with application processes on the host is still open. Rebuilding a Docker image on every source edit is not itself a requirement.

The playground is for personal practice, not a substitute for automated tests or a formal test environment.

## 9. Hosting and access

The application will be hosted on the home server. The existing setup includes Nextcloud accessed through Tailscale.

Initial access should be within the local subnet. Later access should fit the existing Tailscale setup, with possible Nextcloud integration afterward. The meaning and scope of Nextcloud integration still need to be defined.

The frontend should be clean and usable on both mobile and desktop.

## 10. Later capabilities

After the core planning and manual tracking work:

- Notifications and reminders. SMS, email, and app notifications are possibilities; no delivery channel is chosen yet.
- Semi-manual tracking, such as replying to a message and having the response recorded against the correct goal or routine.
- Automatic tracking, including the original idea of assumed completion, with or without a confirmation question. Rules for distinguishing assumed and confirmed records must be decided before implementing this.
- AI-assisted tracking and an MCP interface for agents.
- External calendar and Nextcloud integrations.
- Authentication implemented as a learning exercise.
- Importing a previous year's plan into a new year.

A dedicated mobile application is a possibility if notification needs justify it, not a committed part of the current stack.

## 11. Suggested implementation sequence

This is a proposal, not a fixed delivery plan. Every step should be implemented vertically with the interface, backend, persistence, and relevant checks.

1. Establish the development setup and implement a minimal annual plan with a category and a manually completable goal.
2. Add nested categories, nested and shared subgoals, supporting links, and relationship validation.
3. Add dated tracking entries, the different tracking methods, and configurable progress displays.
4. Add recurring targets and a calendar representation, including weekly completion counts.
5. Refine the workflow using actual planning and tracking experience before choosing notifications and other integrations.

## 12. Decisions to make during implementation

The document intentionally leaves product questions open where no decision has been made. The main ones are:

- Category membership and nesting rules.
- The precise goal/routine data model and relationship terminology.
- Progress aggregation, partial completion, weights, and shared-descendant behavior.
- Measurement baselines, units, decreasing targets, and combining measurements with subgoals.
- Calendar views, recurrence rules, and annual rollover behavior.
- Editing and deleting tracking history and shared goals.
- Migration tooling and database schema management.
- Local service layout, reload workflow, and playground schema reuse.
- Authentication approach and timing.
- Notification channels and the scope of later integrations.

These questions should be resolved as the relevant features are designed, using concrete examples from the planner rather than treating the whole specification as finalized in advance.
