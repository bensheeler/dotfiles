# Home setup

- `blackwing` (`blackwing.local`) is my on-demand Bazzite DX development and gaming PC. Keep local checkouts and test services here.
- `mainframe` is my always-on Debian 13 server. It hosts the NAS and is the target for deployed personal apps.
- My MacBook is the client: Ghostty connects to Blackwing over SSH, tmux keeps terminal sessions running there, and VS Code Remote - SSH opens the same checkout for diff review.
- Treat deployment to Mainframe and changes to another machine as separate from local development. Check with me before making those changes.

## Personal app hosting

- Prefer simple, portable, low-maintenance deployments. Standardize packaging and deployment: build and test on Blackwing, package apps with standard Dockerfiles, and run images in independent Docker Compose stacks on Mainframe. Mainframe should not need source checkouts, Mise, or language SDKs.
- Choose languages and frameworks per project. C# / ASP.NET Core is familiar from work, not a requirement for personal apps. Reuse an existing stack when it fits.
- Use SQLite for simple standalone apps. When PostgreSQL is warranted, the intended setup is a shared instance with a separate database and credentials per app. Keep database access on private networks.
- Keep configuration and persistent data outside application images. The intended layout is `/opt/stacks/` for Compose files, `/opt/appdata/` for persistent app data, and `/srv/storage/` for bulk storage and backups.
- Keep personal apps private by default; avoid public port forwarding. Keep single-user deployments simple while leaving room for conventional authentication, multiple users, or cloud hosting later.
- Confirm what's installed before relying on it. Docker and Compose are the deployment direction; Dockge, Caddy, AdGuard Home, `home.arpa`, Tailscale, and Restic are optional proposals. Get an app running before adding infrastructure it doesn't yet need.

## Artifact drops

- On Blackwing, generate and validate Archify output locally. Also publish a final copy of the HTML under `/var/mnt/mainframe-shared/drops/archify` (Finder: `Shared/drops/archify` on Mainframe). This routine copy is approved. Keep linked HTML pages together with their relative paths in a dated, uniquely named subfolder. Keep source candidates and receipts local unless Ben asks for them.
- Before copying, access the drop directory to trigger the automount, then confirm `findmnt -rn -t cifs -o SOURCE --mountpoint /var/mnt/mainframe-shared` returns `//mainframe.local/Shared`. Stage the finished files in a temporary folder on the share, compare them with the local originals, then rename the folder to its final name. Report both the local and share paths; if publishing fails, keep the local output and report the failure.
- The mount should authenticate without an agent prompt. If it needs setup or credentials, ask Ben to handle that in his Blackwing terminal. Never ask for passwords in chat, enter them through agent tools, or read or print the root-only Samba credential file.
