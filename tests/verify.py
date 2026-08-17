import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def check(label, command):
    request = json.dumps({"op": "echo", "value": "hello"}, separators=(",", ":")) + "\n"
    result = subprocess.run(command, input=request, text=True, capture_output=True, timeout=60)
    if result.returncode:
        raise RuntimeError(f"{label}: exit {result.returncode}: {result.stderr}")
    response = json.loads(result.stdout)
    assert response["ok"] is True and response["value"] == "hello", (label, response)
    assert response["engine"] == label, (label, response)


def main():
    checks = [
        ("python", [sys.executable, str(ROOT / "engines/python.py")]),
        ("ruby", ["ruby", str(ROOT / "engines/ruby.rb")]),
        ("javascript", ["node", str(ROOT / "engines/javascript.js")]),
        ("c", ["gcc", str(ROOT / "engines/c.c"), "-o", str(ROOT / "tests/c_engine.exe")]),
        ("go", ["go", "run", str(ROOT / "engines/go.go")]),
        ("rust", ["rustc", str(ROOT / "engines/rust.rs"), "-o", str(ROOT / "tests/rust_engine.exe")]),
        ("haskell", ["runghc", str(ROOT / "engines/haskell.hs")]),
        ("erlang", ["escript", str(ROOT / "engines/erlang.erl")]),
        ("prolog", ["swipl", "-q", "-f", str(ROOT / "engines/prolog.pl")]),
    ]
    for label, command in checks:
        if label in ("c", "rust"):
            subprocess.run(command, check=True, capture_output=True, text=True)
            check(label, [str(ROOT / f"tests/{label}_engine.exe")])
        else:
            check(label, command)
    print(f"{len(checks)} executable engines passed; verilog is simulator-only and checked separately.")


if __name__ == "__main__":
    main()
