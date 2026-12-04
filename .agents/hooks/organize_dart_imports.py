#!/usr/bin/env python3

import json
import re
import subprocess
import sys
from pathlib import Path


def main():
    event = json.load(sys.stdin)
    patch = event.get("tool_input", {}).get("command", "")
    cwd = Path(event.get("cwd", ".")).resolve()

    # apply_patch 可能一次新增、修改多個檔案。
    paths = re.findall(
        r"^\*\*\* (?:Add|Update|Move to) File: (.+\.dart)\s*$",
        patch,
        flags=re.MULTILINE,
    )

    failures = []

    for name in dict.fromkeys(paths):
        path = (cwd / name).resolve()

        # 只處理目前工作目錄內、仍然存在的 Dart 檔案。
        if not path.is_relative_to(cwd) or not path.is_file():
            continue

        result = subprocess.run(
            [
                "dart",
                "fix",
                "--apply",
                "--code=directives_ordering,unused_import",
                str(path),
            ],
            cwd=cwd,
            capture_output=True,
            text=True,
        )

        if result.returncode != 0:
            failures.append(f"{name}:\n{result.stderr or result.stdout}")

    if failures:
        print("\n".join(failures), file=sys.stderr)
        return 2

    return 0


if __name__ == "__main__":
    sys.exit(main())
