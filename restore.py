"""Fetch, verify and restore the complete Lean project. Python 3.9+, no packages."""
import argparse
import hashlib
from pathlib import Path
import subprocess
import zipfile

ROOT = Path(__file__).resolve().parent
BASE = 'https://github.com/ChengZhuoCZ/SphericalDesignsLean/releases/download/v1.0.0/'
BLOCK = 4 * 1024**2

def manifest(path):
    return [tuple(line.split('  ', 1)) for line in path.read_text().splitlines() if line]

def verify(src, expected, dest=None):
    h = hashlib.sha256()
    with src.open('rb') as f:
        for block in iter(lambda: f.read(BLOCK), b''):
            h.update(block)
            if dest is not None:
                dest.write(block)
    if h.hexdigest() != expected:
        raise SystemExit(f'SHA-256 mismatch: {src}. Remove that file and retry.')

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--dir', type=Path, default=ROOT/'restored')
    parser.add_argument('--offline', action='store_true', help='Use previously downloaded parts')
    args = parser.parse_args()
    folder = args.dir.resolve()
    folder.mkdir(parents=True, exist_ok=True)
    parts = manifest(ROOT/'SHA256SUMS')
    whole, name = parts.pop()
    archive = folder/name
    target = folder/'project'
    if target.exists():
        raise SystemExit(f'Refusing to overwrite {target}. Use a fresh --dir.')
    if not archive.exists():
        for i, (sha, filename) in enumerate(parts, 1):
            f = folder/filename
            print(f'Volume {i}/{len(parts)}', flush=True)
            if not f.exists():
                if args.offline:
                    raise SystemExit(f'Missing {f}')
                tmp = folder/(filename+'.partial')
                subprocess.run(['curl','-fL','--retry','5','-C','-','-o',str(tmp),BASE+filename],check=True)
                verify(tmp, sha)
                tmp.replace(f)
        tmp = folder/(name+'.partial')
        with tmp.open('wb') as dest:
            for sha, filename in parts:
                verify(folder/filename, sha, dest)
        verify(tmp, whole)
        tmp.replace(archive)
    else:
        verify(archive, whole)
    stage = folder/'unpacking'
    stage.mkdir(exist_ok=True)
    with zipfile.ZipFile(archive) as z:
        for member in z.namelist():
            if not member.startswith('project/') or '..' in Path(member).parts:
                raise SystemExit('Unexpected archive path')
        z.extractall(stage)
    project = stage/'project'
    for sha, filename in manifest(ROOT/'project/Docs/LeanSources.sha256'):
        verify(project/filename, sha)
    project.rename(target)
    print('Verified project:', target)

if __name__ == '__main__':
    main()
