# SkillSwap — Al-Qarn Learning Center

Ruby on Rails SaaS prototype for peer skill exchange at Al-Qarn Learning Center (SENG 361).

## Scope (US-01 to US-05 — 21 Story Points)
- **US-01:** Browse and search available skills.
- **US-02:** Publish a new skill offer.
- **US-03:** Request a skill exchange session.
- **US-04:** Coordinator review and session approval.
- **US-05:** Mark sessions as completed.

## Project Structure
- `config/routes.rb` — Application routing
- `db/schema.rb` — Database schema (`users`, `skills`, `sessions`)
- `app/models/` — Domain models and validations
- `app/controllers/` — Request handling and workflow actions
- `app/views/` — ERB templates for skills and sessions

## Git Workflow
- `main`: Integrated baseline
- `feature/us-01-us-02-skills`: Skill catalog and creation
- `feature/us-03-us-05-sessions`: Session booking, approval, and completion