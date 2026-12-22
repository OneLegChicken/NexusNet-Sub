# Security and deployment

## Installation and updates

The one-line installer, automatic installs and updates trust the current contents of
`OneLegChicken/NexusNet-Sub:main`. Anyone able to change that branch can change
the code installed as root. Restrict write access, require review for changes to
the branch, and protect maintainer accounts with multifactor authentication.
Checksums from the same commit detect corruption and inconsistent builds. They
do not establish who approved a release.

For manual review, check out a specific commit, inspect the scripts and run
`sudo bash ./install.sh` from a trusted directory. Use `--ref` with that full
commit ID for subsequent downloads. Only use `--file` for trusted templates.
The manager does not verify local templates against the remote manifest.

## Server checklist

- Keep manager, config, theme and backup directories under administrator control.
  Check parent directories and any custom paths, including those in PasarGuard's
  environment file. Do not give untrusted users write access.
- Use regular files for themes, backups and the PasarGuard environment file.
  A symlinked theme is skipped during automatic updates. The manager refuses
  symlink destinations during theme installation and restore.
- Use HTTPS. Configure the panel or reverse proxy to send
  `Cache-Control: no-store` on subscription responses. Keep subscription URLs,
  QR codes, rendered pages, access logs and backups private.
- PasarGuard's automatic links request must stay on the page's origin.
  The templates include inline scripts and styles. Test any additional server
  policy against the rendered panel before enforcing it.
- Keep a separate backup before upgrading. An update stages downloads first,
  then replaces files individually. A filesystem failure can interrupt the sequence.

## Release checks

From a trusted checkout, as a regular user with Bash, Node.js and Python 3, run

```sh
bash -n install.sh && bash -n nxt-sub && python3 verify_release.py
```

The check compares the manifest, verifies template markers and installer examples,
checks JavaScript syntax, and rebuilds both templates in temporary directories
with both builders. It does not execute the installer or contact a panel.
Review changes to the bundled QR library, icons and font separately. Before
deployment, test rendered pages, app import links, fonts and backups on each
panel version you support.
