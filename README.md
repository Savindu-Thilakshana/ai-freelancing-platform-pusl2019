# AI Projects and Services Freelancing Platform (PUSL2019)

A SQL Server database plus a small Node.js web app for an AI freelancing platform.

## Team
| Member | Name | Main part |
|---|---|---|
| 1 (Leader) | _write name_ | Repo, database setup, web app base, testing |
| 2 | _write name_ | Freelancers, skills, services |
| 3 | _write name_ | Clients, projects, requirements |
| 4 | _write name_ | Proposals, assignments, triggers |
| 5 | _write name_ | Payments, reviews, stored procedures |
| 6 | _write name_ | Functions, views, reports |

## How to run it (about 10 minutes)

### 1. Create the database in SSMS
Open and run the files in `database/` **in number order, 01 to 11** (press F5 for each).
Run `12_test_queries.sql` last to check everything.

### 2. Allow the web app to log in (once per computer)
1. In SSMS: right-click the server name -> **Properties -> Security** -> choose **SQL Server and Windows Authentication mode** -> OK.
2. Restart the SQL Server service (SQL Server Configuration Manager, or right-click the server in SSMS -> Restart).
3. For SQL Server Express: in SQL Server Configuration Manager, open **SQL Server Network Configuration -> Protocols**, enable **TCP/IP**, and restart the service.
4. Make sure `03_setup_login.sql` was run (it creates the user `freelance_user`).

### 3. Start the web app in VS Code
1. Install Node.js (LTS) from nodejs.org.
2. In VS Code: **File -> Open Folder** and choose this repo folder. Open the terminal with **Ctrl + `**.
3. Run:
```
cd webapp
copy .env.example .env      (Mac/Linux: cp .env.example .env)
npm install
npm start
```
4. Open http://localhost:3000 in your browser.

If it cannot connect, check `webapp/.env` (server name, port 1433, user and password) and step 2.

## Folder guide
- `database/` - all SQL scripts (numbered = run order)
- `webapp/` - the web application (`server.js`, `routes/`, `public/`)
- `docs/` - diagrams, screenshots, member instruction sheets

## Rules for the team
- Only edit **your own files**.
- Commit small and often, with clear messages. Your commit history shows your contribution.
- Never commit the `.env` file.
