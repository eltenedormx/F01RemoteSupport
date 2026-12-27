"""Build the two-mode Windows package from a verified F01 portable ZIP."""
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

def build(compiler, archive, output):
    script = Path(__file__).with_name("Remote.nsi").resolve()
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        with zipfile.ZipFile(archive) as payload:
            payload.extractall(root)
        exe, = root.rglob("F01RemoteSupport.exe")
        base = exe.parent
        for name in ("NOTICE", "LICENSE", "platforms/qwindows.dll"):
            if not (base / name).is_file():
                raise ValueError(name)
        lines = []
        for path in sorted(base.rglob("*"), reverse=True):
            rel = str(path.relative_to(base)).replace("/", "\\")
            if any(c in rel for c in '$"\r\n'):
                raise ValueError(rel)
            action = "RMDir" if path.is_dir() else "Delete"
            lines.append(f'{action} "$INSTDIR\\{rel}"')
        manifest = root.parent / (root.name + "-remove.nsh") if base == root else root / "remove.nsh"
        try:
            manifest.write_text("\n".join(lines), encoding="utf-8-sig")
            subprocess.run([str(Path(compiler).resolve()), "/V2", f"/DPAYLOAD={base}",
                            f"/DOUTPUT={Path(output).resolve()}", f"/DREMOVE_LIST={manifest}",
                            str(script)], check=True)
        finally:
            manifest.unlink(missing_ok=True)

if __name__ == "__main__":
    build(*sys.argv[1:])
