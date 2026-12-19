# Optional HTTPS file relay

Runs on a trusted computer or server, **not on the iPhone**. It forwards the file from an active iPhone session to a browser, without writing files to server storage. Traffic passes through the relay operator; do not share sensitive data. Only a selected file is served, not device directories or an arbitrary local port.

- Python 3.11+; install `requirements.txt` in a virtual environment.
- Configure `PUBLIC_ORIGIN` with your HTTPS domain and `RELAY_KEY` with a long random secret (24 characters minimum). Keep the key private.
- Run `python server.py` behind a trusted HTTPS reverse proxy with WebSocket support on port 8787. Bind locally; never expose unencrypted HTTP. A Cloudflare Tunnel on the relay computer is another option.
- In SideInstaller Multi → Tools → File transfer, choose a file and enter the same HTTPS origin and access key. Select Create public link. Share the generated link only with intended recipients.
- One browser downloads at a time. Links expire after an hour, stop when the iPhone leaves the sharing screen or goes offline, and are not stored. iOS may suspend background apps. There is no fixed file cap; storage, networking, relay provider and timeout limits still apply.
- Public links are download-only. Stop public sharing to revoke access. If the recipient disconnects mid-transfer, create a new session.
- Disable request-path logging at your reverse proxy to avoid retaining private link tokens.
