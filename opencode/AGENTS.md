# Home setup

- `blackwing` (`blackwing.local`) is my on-demand Bazzite DX development and gaming PC. Keep local checkouts and test services here.
- `mainframe` is my always-on Debian 13 server. It hosts the NAS and is the target for deployed personal apps.
- My MacBook is the client: Ghostty connects to Blackwing over SSH, tmux keeps terminal sessions running there, and VS Code Remote - SSH opens the same checkout for diff review.
- Build and verify personal apps on Blackwing. Treat Mainframe as production and deploy only when I explicitly ask. Check with me before making changes to another machine.

- Before starting or updating a personal app, read `~/code/dotfiles/opencode/personal-apps.md` for shared conventions and the app's own `AGENTS.md` for repo-specific commands.
- On macOS, read `~/.config/opencode/mac-guidance.md` if it exists.

## Artifact drops

- On Blackwing, generate and validate Archify output locally. Also publish a final copy of the HTML under `/var/mnt/mainframe-shared/drops/archify` (Finder: `Shared/drops/archify` on Mainframe). This routine copy is approved. Keep linked HTML pages together with their relative paths in a dated, uniquely named subfolder. Keep source candidates and receipts local unless Ben asks for them.
- Before copying, access the drop directory to trigger the automount, then confirm `findmnt -rn -t cifs -o SOURCE --mountpoint /var/mnt/mainframe-shared` returns `//mainframe.local/Shared`. Stage the finished files in a temporary folder on the share, compare them with the local originals, then rename the folder to its final name. Report both the local and share paths; if publishing fails, keep the local output and report the failure.
- The mount should authenticate without an agent prompt. If it needs setup or credentials, ask Ben to handle that in his Blackwing terminal. Never ask for passwords in chat, enter them through agent tools, or read or print the root-only Samba credential file.
