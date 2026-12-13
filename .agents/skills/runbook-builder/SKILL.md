---
name: runbook-builder
description: Build a new runbook by interviewing the user step by step, one question at a time, then write it from the template. Use when the user says "build/create a runbook", "help me document an incident/deployment/rollback/setup", or has knowledge to capture but no draft.
---

# Runbook Builder

Interview the user, then write the runbook.

## Interview rules

- Ask **one question at a time**. Wait for the answer before you ask the next question.
- Show the progress with each question: `[3/9]`.
- Accept "skip" or "I do not know". Record it as `TODO:`.
- For the related tickets and links questions, "none" is a valid answer. Record it as `- N/A`.
- If an answer is vague, ask one follow-up question. Example: "Which command do you run to check that?"
- If the user pastes logs, commands or a chat export, take the answers from it. Ask only the questions it does not answer.
- If your tool has a multiple-choice question feature, use it for the fixed choices (type, severity). Otherwise list the choices as numbers.

## Start from a command

The user can start the builder with `/runbook-builder <project> <type>: <short title>`. All 3 parts are optional. Example: `/runbook-builder checkout-web incident: Redis latency in production`.

- Take the project, type and title from the command. Confirm them in one line, for example: "Project checkout-web, type incident, title Redis latency in production. Correct?"
- Do not ask questions 1 to 3 for the parts the command gives. Ask only for the missing parts.
- `new` as the project means a new project. Ask the new project questions.

## Questions

Always ask these first:

1. Which project? (List the folders in `projects/`. Offer "new project".)
2. Which type? 1) incident 2) deployment 3) rollback 4) setup
3. Short title.
4. Which services or components are involved?

Before question 5, search for an existing runbook on the same topic (`runbook-search` skill). If you find one, ask: "Update this runbook, or create a new one?"

Then ask the questions for the type.

### incident

5. What are the symptoms? Paste the exact alerts, error messages or log lines.
6. What is the severity? sev1, sev2, sev3 or sev4.
7. Who or what is affected?
8. How do you confirm the cause? Give the commands or dashboards, and the expected result.
9. What are the steps to fix it, in order?
10. How do you know it is fixed?
11. When do you escalate, and to whom?
12. Which INC or RITM tickets are linked to this issue? Give the number, the URL and the date for each.
13. Related links: postmortems, other runbooks.

### deployment

5. Which environments?
6. What access, tools and approvals do you need?
7. What do you check before the deployment?
8. What are the deployment steps, in order?
9. How do you verify the deployment?
10. Is there a rollback runbook? If not, offer to build one next.

### rollback

5. What signals start a rollback?
6. What access and tools do you need?
7. What are the rollback steps, in order?
8. Are there database migrations, queues or caches that a rollback does not reverse?
9. How do you verify the rollback?
10. Who do you tell, and where?

### setup

5. Who is this setup for, and what does it give them?
6. What do you need first: tools, versions, access?
7. What are the setup steps, in order?
8. What configuration values are needed? (Names only. No secrets.)
9. How do you verify the setup works?
10. What usually goes wrong, and what is the fix?

### new project (if chosen at question 1)

Ask for: project name, owner team, services, repository URL, environments, on-call contact. Write `projects/<project>/README.md` from `templates/project.md`, then continue at question 2.

### images (all types, ask last)

- Do you have screenshots or diagrams for this runbook? For each one, ask for the file path and the step it belongs to.
- Remind the user to remove secrets and customer data from the images first. Follow the `## Images` rules in `AGENTS.md`.

## Write

1. Write the runbook with the rules of the `runbook-author` skill.
2. Generate the synonyms line. Do not ask the user for synonyms.
3. Show the full draft to the user, and show the synonyms line separately, because GitHub hides it. Ask: "Save this runbook?" Make the changes they ask for.
4. Save the file. List the `TODO:` items that are left.
5. Use the `runbook-commit` skill.
