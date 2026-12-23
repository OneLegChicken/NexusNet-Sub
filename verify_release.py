"""Run from a trusted checkout as an unprivileged user with Python 3 and Node."""
import hashlib
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent
PAGES = ("pasarguard-nexusnet.html", "xui-nexusnet.html")
FILES = ("install.sh", "nxt-sub", *PAGES)


def require(ok, message):
    if not ok:
        raise SystemExit(message)


def verify():
    for name in (*FILES, "SHA256SUMS"):
        path = ROOT / name
        require(path.is_file() and not path.is_symlink(), f"Expected regular file: {name}")
    expected = "".join(
        f"{hashlib.sha256((ROOT / name).read_bytes()).hexdigest()}  {name}\n"
        for name in FILES
    )
    require((ROOT / "SHA256SUMS").read_bytes() == expected.encode(), "Manifest mismatch")
    subprocess.run(["node", "--check", "src/main.js"], cwd=ROOT, check=True)
    for name in PAGES:
        html = (ROOT / name).read_text(encoding="utf-8")
        for credit in ("Borna Rayaneh", "Fonticons, Inc.", "Kazuhiko Arase", "Permission is hereby granted"):
            require(credit in html, f"{name}: missing credit {credit}")
        for marker in ('name="referrer" content="no-referrer"', "base-uri 'none'",
                       "object-src 'none'", "form-action 'none'", "connect-src 'self'",
                       "script-src-attr 'none'", "img-src 'self' data:", "font-src 'self' data:",
                       "/*NXT_CFG_BEGIN*/", "/*NXT_CFG_END*/", "data:font/ttf;base64,"):
            require(html.count(marker) == 1, f"{name}: expected one {marker}")
    commands = []
    for doc in ("README.md", "README.fa.md"):
        lines = (ROOT / doc).read_text(encoding="utf-8").splitlines()
        commands.append([line for line in lines if line.startswith("sudo -H bash ")])
    require(len(commands[0]) == 1 and commands[0] == commands[1], "Installer examples differ")
    for exe, script in ((sys.executable, "build.py"), ("node", "build.mjs")):
        with tempfile.TemporaryDirectory() as tmp:
            directory = Path(tmp)
            shutil.copytree(ROOT / "src", directory / "src")
            shutil.copyfile(ROOT / script, directory / script)
            subprocess.run([exe, script], cwd=directory, check=True)
            for name in PAGES:
                require((directory / "out" / name).read_bytes() == (ROOT / name).read_bytes(),
                        f"{script} produced different bytes for {name}")
    print("Release verification passed")


if __name__ == "__main__":
    verify()
