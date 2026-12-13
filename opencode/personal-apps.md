# Personal app guide

## Where work happens

- **Blackwing** (`blackwing.local`, Bazzite DX) is for source checkouts, builds, local tests, and disposable dev services. The Mac is a client: Ghostty and VS Code Remote SSH can use the same Blackwing checkout, and tmux keeps terminal work running there.
- **Mainframe** (`mainframe.local`, Debian 13) is the always-on production host for deployed apps and storage. Services there must run independently of Blackwing.

## Start or update an app

- Choose the stack that fits. C# and ASP.NET Core are familiar options. Follow the project's native dependency, build, and test conventions; use mise to install workstation SDKs when useful. For an existing app, start with its `AGENTS.md` and reuse its existing tooling.
- Keep the repo's build, test, local run, and configuration instructions current. Verify changes on Blackwing using local dependencies; Compose is the default when a test database or sidecar is needed. Use disposable data for migrations and recovery tests. Keep automated jobs and real outbound messages off during local testing unless explicitly requested.
- For browser UIs, use Planner as the first reference for Catppuccin Latte, Frappé, Macchiato, and Mocha. Let users change the theme and remember their choice. Planner's example is in `~/code/planner/apps/local-planner/src/settings-assets/`.

## Package and host

- Prefer a standard Dockerfile and an independent Compose stack for each app. Mainframe should need the image and deployment files, without a source checkout or language SDK. Keep configuration, secrets, and persistent data outside the image. Never commit real credentials.
- Use `/opt/stacks/` for Compose deployment files and `/opt/appdata/` for persistent app data as the intended layout. Reserve `/srv/storage/` for bulk data and backups. Identify what needs backup and how it would be restored. Verify the actual mounts and backup coverage before relying on them.
- Prefer SQLite for a simple standalone app when it fits. For apps that need PostgreSQL, follow the shared Mainframe PostgreSQL runbook (`~/code/mainframe-infra/postgres/README.md` on Blackwing): a dedicated database and login per app, attached to a private Docker network with no published database port. Keep local test databases separate.
- For a new LAN web app, default to `https://<app>.local`: publish the name through Avahi on Mainframe and serve HTTPS through Caddy. Keep the backend private (Planner listens on loopback), preserve app authentication, and keep access LAN-only by default. Reuse the existing Caddy CA. When the app is deployed, verify name resolution, client certificate trust, and the app or expected sign-in response separately.

## Deployment policy

- Build and verify on Blackwing. Publishing an image does not authorize a production deployment. Deploy or change production only with Ben's explicit approval.
- **Planner:** After a green push to `main`, GitHub Actions publishes a private image to GHCR. With Ben's explicit approval, use **Deploy Planner** to request a published commit SHA. The workflow pins the image digest, and Mainframe's poller applies and verifies that exact image. Follow the [deployment runbook](https://github.com/bensheeler/mainframe-infra/blob/main/deploy/README.md) (`~/code/mainframe-infra/deploy/README.md` on Blackwing) for release checks, migration compatibility, and recovery.

## Running apps and references

| App | LAN URL | Where to start |
| --- | --- | --- |
| Planner | `https://planner.local/settings` | `~/code/planner/AGENTS.md` on Blackwing for local workflow and checks |

Planner is the working example for LAN HTTPS and the UI. The `server-setup` workspace's `MAINFRAME.md` records the proxy procedure, `BLACKWING.md` records the workstation and shared-artifact setup, and `ROADMAP.md` tracks pending work. Publishing final Archify HTML through the approved drop in the global `AGENTS.md` is a file-sharing workflow separate from deployment.
