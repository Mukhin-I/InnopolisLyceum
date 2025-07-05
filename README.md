## Usage

### Public User Access

Once deployed, your MVP v2 is available at the main website:  
🌐 [Visit the site](https://innolyceum.ddns.net/)

Users can:

- Scroll through the **main page**, which includes featured content.
- Navigate to:
  - **Мероприятия** (Events) – view upcoming events.
  - **Новости** (News) – view the latest news
  - **О лицее** (About Lyceum), which contains:
    - **Общая информация** – General Information
    - **Педагогический состав** – Teaching Staff
    - **Достижения** – Achievements
  - **Спонсорство** (Donation) – for sponsorship information.

All pages are reachable via the header or footer for a seamless browsing experience.

---

### Admin Access (Content Editing)

Administrators can log in to the Wagtail CMS to manage content:

1. Go to: [https://innolyceum.ddns.net/admin](https://innolyceum.ddns.net/admin)
2. Use the following credentials:
   - **Login**: `pavel`
   - **Password**: `123`

3. After login:
   - Navigate to **"Страницы" (Pages)**.
   - Open the **"Главная" (Main)** folder.
   - Choose a page to edit, update fields, save, and publish changes.

To add new content:

- Click the ➕ next to **"Мероприятия" (Events)** or **"Страница новостей" (News Page)** to create a new item.
- Fill in the fields, save, and publish.
- The new content will appear immediately on the site.

## Architecture

### Static view

The system architecture is illustrated in a [UML Component Diagram](docs/architecture/static-view)

- **Django** handles core logic, **Wagtail** manages content, and connectors manage access to DB/cache.**Django** handles core logic, **Wagtail** manages content, and **connectors** abstract DB/cache access.
- Components have clear responsibilities, making the codebase easy to modify, test, and analyze.
- Loose coupling allows parts to evolve independently, improving maintainability and scalability.

### Dynamic view

The dynamic behavior of our system is illustrated using a [UML Sequence Diagram](docs/architecture/dynamic-view), showcasing the events page request flow. This non-trivial scenario involves Wagtail, Redis, Django, and Postgres, demonstrating multiple transactions and our cache-first strategy.

**Performance (based on integration tests):**

- Main page response time:
  - With cache: ~1 second
  - Without cache: ~2 seconds
- Events list (AJAX): ~1 second

These results confirm that our caching strategy significantly improves responsiveness and meets our performance requirements.

### Deployment view

Our system is deployed using a containerized architecture to support modularity and scalability.  
[Deployment Diagram](docs/architecture/deployment-view)

**Deployment Overview:**

- The application runs on a Linux Debian “Bookworm” server for stability and security.
- The system is split into **three containers**:
  1. **Web container** – hosts Django and Wagtail (main app logic and CMS).
  2. **PostgreSQL container** – handles persistent data storage.
  3. **Redis container** – manages caching to boost performance.

**Deployment Notes for the Customer:**

- Use Docker or Docker Compose to launch all services with isolated configurations.
- Each service can be updated or scaled independently, reducing downtime and complexity.
- This setup allows future infrastructure changes (e.g. moving DB to managed service) with minimal app-side changes.

## Development

### Kanban board
[Link to Kanban board](https://gitlab.pg.innopolis.university/p.khramov/innolyceum/-/boards)

### Board Columns and Entry Criteria

Each column in the Kanban board has specific entry criteria that must be satisfied before an issue can be moved into it. 
**Definition of Done (DoD)**: An issue is considered complete once it reaches the **Done** column.

#### To Do
**Entry Criteria:**
- The backlog item was groomed and reviewed.
- The issue was created using one of the templates: **User_Story**, **Bug_Report**, or **Technical_Task**.
- The label **Prioritization** was added.
- A **Story Points** label was assigned.
- The issue was added to a current sprint.
- The label **To Do** was added.

#### In Progress
**Entry Criteria:**
- The issue description was revised to provide any missing implementation or design details.
- The issue was added to the current sprint.
- Developer or team member was **assigned**.

#### In Review
**Entry Criteria:**
- All code related to the issue has been committed and pushed.
- A merge request (MR) has been opened and linked to the issue.
- A peer review by another team member has been requested or is in progress.

#### Ready To Deploy
**Entry Criteria:**
- All comments from the peer reviewer have been addressed and resolved.
- The merge request has passed all stages of the CI/CD pipeline successfully.
- The code is ready to be deployed to the staging or production environment.

#### User Tests
**Entry Criteria:**
- All unit and integration tests have been completed successfully.
- The issue-related changes have been deployed to the server.
- Manual testing was completed successfully on the deployed server environment.

#### Done
**Entry Criteria:**
- All changes were deployed to the **production** environment.
- Acceptance criteria specified in the issue were verified in production.
- No critical bugs or regressions were found during user testing.

---

### Git workflow
We use a GitLab Flow–inspired workflow that combines feature branching with strong integration of issues, merge requests (MRs), and continuous integration (CI/CD). This ensures clean collaboration, traceability, and reliable deployments.


#### 1. Creating Issues

All work begins with the creation of a GitLab issue. To ensure clarity, consistency, and alignment with the team’s workflow, the following entry criteria must be met before an issue is considered ready for development.

##### Entry Criteria for New Issues:
- The backlog item was **groomed and reviewed** by the team or product owner.
- The issue was created using one of the approved templates:
  - **User_Story**
  - **Bug_Report**
  - **Technical_Task**
- The label **Prioritization** was added to indicate review for business value.
- A **Story Points** label (e.g., `1`, `3`, `5`, `8`, etc.) was assigned to estimate effort.
- The issue was added to the **current sprint** (GitLab milestone or board list).
- The label **To Do** was applied to reflect that the item is ready to be picked up.
- Ensure the issue has a **clear, descriptive title** and a complete body (filled via the selected template).


#### 2. Labelling Rules

- Every issue **must have exactly one** of each:
  - **Priority** label: `Highest`, `High`, `Medium`, `Low`, or `Lowest`
  - **Story Point** label: one of `SP: 1`, `SP: 2`, `SP: 3`, `SP: 5`, `SP: 8`, `SP: 13`, `SP: 21`
  - **Status** label: `To Do`, `In Progress`, `In Review`, `User Testing`, `Ready To Deploy`, or `Done`

- Labels must be applied when the issue is created and updated as the issue progresses.


#### 3. Assigning Issues

- New issues are **unassigned by default** unless there is a prior agreement that a specific team member will handle the issue.
- Team members **may assign issues to themselves** only when the issue appears in the `To Do` column on the Kanban board.
- Issues should only be assigned when the assignee is ready to start work or take ownership.


#### 4. Creating, Naming, and Merging Branches

##### Creating Branches
- Frontend developers create branches from the latest `FrontEnd` branch.
- Backend developers create branches from the latest `back_dev` branch.
- Always sync your base branch (`frontend` `back_dev` or `main`) before creating a new branch to avoid conflicts.

##### Naming Branches
- Use these branch name formats:
  - `feature/<issue-id>-<short-description>` — for new features  
    *Example:* `feature/123-login-page`
  - `bugfix/<issue-id>-<short-description>` — for bug fixes  
    *Example:* `bugfix/234-fix-navbar`
- Use lowercase letters and hyphens to separate words.
- Keep descriptions concise and meaningful.

##### Merging Branches
- Merge only via GitLab Merge Requests (MRs).
- Before merging:
  - Get at least one approval from a reviewer.
  - Update your branch with the latest changes from `FrontEnd` `back_dev`, or `main` as applicable.
- Delete branches after merging.


#### 5. Commit Message Format

- Use the format: `<type>(<issue-id>): <short descriptive message>`
- Types include:
  - **feat**: Short for *feature*. Use when adding a new feature or functionality.
  - **fix**: Use when fixing a bug or incorrect behavior.
  - **docs**: For documentation-only changes, like updating README or comments.
  - **chore**: Routine tasks that don’t affect app behavior or add features (e.g., dependency updates, build script changes).
  - **refactor**: Code improvements or restructuring without adding features or fixing bugs (e.g., simplifying code, renaming variables).
- Always include the related GitLab issue ID (without `#`).
- Write messages in the imperative mood (e.g., “add,” not “added”).
- Keep the subject concise, ideally 50 characters or less.
- For longer explanations, separate the subject from the body with a blank line.
- Use the body to explain the why and how of the change.
- Examples:
  - `feat(123): add login form validation`
  - `fix(234): correct navbar dropdown behavior`
  - `docs(345): update README with installation steps`


#### 6. Creating a Merge Request

To ensure consistency and traceability, follow these rules when opening a Merge Request (MR) for an issue:

- **Always create an MR from a feature or bugfix branch to the appropriate base branch** (`FrontEnd`, `back_dev`, or `main`).
- **Link the MR to the related issue** by mentioning it in the description (e.g., `Closes #123`).
- **Use the predefined Merge Request Template** to provide structured information.
  - [View MR template here](https://gitlab.pg.innopolis.university/p.khramov/innolyceum/-/blob/main/.gitlab/merge_request_templates/Default.md)


### 7. Code Reviews

- Every MR must be reviewed by at least one team member.
- Reviewer checks code quality, style, and issue linkage.
- Use comments for questions or required changes.
- Author must resolve comments before merging.


### 8. Merging Merge Requests

- MRs can be merged only after passing review and CI checks.
- After merging, move the related issue to **Ready To Deploy** or close it if complete.


### 9. Resolving Issues

- An issue is resolved only after its related MR is merged and tested.
- Move the issue to **Ready To Deploy** or **User Testing** as appropriate.
- Close the issue once verified in staging or production.
- Make sure labels and assignees are updated before closing.


### Git Workflow Diagram

[Git Workflow Diagram in Mermaid](https://www.mermaidchart.com/app/projects/dfc650c3-3a65-4556-9b83-ab29c1f97555/diagrams/5e590f42-9b4f-4719-a449-d93ca69aa8f7/version/v0.1/edit)

### Secrets Management

Our project handles sensitive information such as passwords, API keys, and configuration secrets with strong security measures to prevent accidental exposure.

- Secrets are stored primarily in a `.env` file containing sensitive configuration for services like PostgreSQL and Redis.
- Before pushing code to the repository, the `.env` file is encrypted using **SOPS** with an asymmetric encryption algorithm to ensure confidentiality.
- The **private decryption key** is securely stored in **1Password**, a trusted secrets and password management tool.
- When developers work locally, they decrypt the `.env` file using **SOPS** and the private key retrieved from **1Password**.
- This workflow guarantees that encrypted secrets are safe in version control while allowing secure local access for development.

## Quality assurance

### Quality attribute scenarios

Detailed quality attribute scenarios describing the quality requirements and tests for this project can be found in the [quality attribute scenarios documentation](docs/quality-assurance/quality-attribute-scenarios.md).

### Automated tests

We use **Pytest** as the primary testing framework for this project.

#### Types of tests implemented

- **Unit tests**: 5 tests covering individual functions and components to ensure correctness at the smallest scope.
- **Integration tests**: 5 tests verifying the interaction between components and external systems such as the CMS and database.

#### Location of tests in the repository

All unit and integration tests are located in the file:  
[`innolyceum/lyceum/mainpage/tests/unit_tests.py`](innolyceum/lyceum/mainpage/tests/unit_tests.py)

### User acceptance tests

All user acceptance tests are documented in the following file:  
- [User Acceptance Tests](docs/quality-assurance/user-acceptance-tests.md)

## Build and deployment

### Continuous Integration

#### CI Workflow Files

- [gitlab-ci.yml](https://gitlab.pg.innopolis.university/p.khramov/innolyceum/-/blob/back_dev/.gitlab-ci.yml?ref_type=heads) — Main workflow that runs on each merge request and push to `main`, `back_dev`, `nginx`.

#### Static Analysis and Testing Tools Used

- **Pytest**: Runs automated unit and integration tests to verify code functionality.

#### Where to See CI Workflow Runs

You can view all CI pipeline runs and logs in the [GitLab Pipelines page](https://gitlab.pg.innopolis.university/p.khramov/innolyceum/-/pipelines).

### Continuous Deployment

#### CD Workflow Files

- [gitlab-ci.yml](https://gitlab.pg.innopolis.university/p.khramov/innolyceum/-/blob/back_dev/.gitlab-ci.yml?ref_type=heads) — Includes the `deploy` job that runs after testing stages, responsible for deploying the website to the server.

#### Deployment Strategy

- **Recreate / Replace**: The deployment strategy involves fully recreating or replacing the existing application instance to ensure a clean and up-to-date environment.

#### Tools and Scripts Used

- **SSH remote deploy**: Securely connects to the target server for remote deployment and management.
- **Docker Compose orchestration**: Manages multi-container Docker applications to build, run, and update the environment reliably.
- **Test coverage reporting**: Generates and reports test coverage data as part of the pipeline to ensure code quality.
- **Docker image lint & patch build**: Lints Docker images for best practices and applies patch builds as part of the deployment process.

#### Deployment Logs and Status

You can track deployment logs and status in the same [GitLab Pipelines page](https://gitlab.pg.innopolis.university/p.khramov/innolyceum/-/pipelines). Look for the `deploy` stage or job at the bottom of each pipeline.