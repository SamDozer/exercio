"""Stops a release whose files can't update each other.

    python tool/check_apks.py <folder> --above 4002

Android refuses an update whose version code is not higher, and Flutter adds
1000, 2000 or 4000 to APKs built with --split-per-abi. So every file must carry
the same code, and it must be higher than the last release's highest.

Also checks that each APK holds only the processor types its name promises.
"""

import argparse
import os
import re
import subprocess
import sys
import zipfile
from pathlib import Path

ABIS = ("arm64-v8a", "armeabi-v7a", "x86_64")


def aapt2() -> str:
    roots = [os.environ.get("ANDROID_HOME"), os.environ.get("ANDROID_SDK_ROOT")]
    properties = Path("apps/guitar_practice_app/android/local.properties")
    if properties.exists():
        found = re.search(r"^sdk\.dir=(.+)$", properties.read_text(), re.M)
        if found:
            roots.append(re.sub(r"\\(.)", r"\1", found[1].strip()))
    for root in filter(None, roots):
        tools = sorted(Path(root, "build-tools").glob("*/aapt2*"))
        if tools:
            return str(tools[-1])
    sys.exit("aapt2 not found. Set ANDROID_HOME.")


def version_code(file: Path) -> int:
    if file.suffix == ".aab":
        # A bundle's manifest is a protobuf: the name, then its value's length.
        manifest = zipfile.ZipFile(file).read("base/manifest/AndroidManifest.xml")
        found = re.search(rb"versionCode\x1a.(\d+)", manifest, re.S)
    else:
        text = subprocess.run(
            [aapt2(), "dump", "badging", str(file)],
            capture_output=True, check=True,
        ).stdout
        found = re.search(rb"versionCode='(\d+)'", text)
    if not found:
        sys.exit(f"No version code in {file.name}")
    return int(found[1])


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("folder", type=Path)
    parser.add_argument("--above", type=int, required=True)
    args = parser.parse_args()

    files = sorted([*args.folder.glob("*.apk"), *args.folder.glob("*.aab")])
    if not files:
        sys.exit(f"No APK or AAB in {args.folder}")

    problems = []
    codes = {}
    for file in files:
        codes[file.name] = version_code(file)
        names = zipfile.ZipFile(file).namelist()
        held = {abi for abi in ABIS if any(f"lib/{abi}/" in n for n in names)}
        named = {abi for abi in ABIS if abi in file.name}
        if held != (named or set(ABIS)):
            problems.append(f"{file.name} holds {', '.join(sorted(held))}")
        print(f"{codes[file.name]:>6}  {file.name}  {' '.join(sorted(held))}")

    if len(set(codes.values())) > 1:
        problems.append("the version codes differ")
    if min(codes.values()) <= args.above:
        problems.append(f"every version code must be above {args.above}")

    for problem in problems:
        print(f"FAIL: {problem}")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
