"""Verify historical MATLAB source against the recorded original Git blob hashes."""
from pathlib import Path
import csv, hashlib
root = Path(__file__).resolve().parents[1]
with (root/'tools/source_manifest.csv').open(newline='',encoding='utf-8') as f:
    for row in csv.DictReader(f):
        path = root / row['relative_path']
        data = path.read_bytes()
        digest = hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()
        if digest != row['expected_git_blob_sha1']:
            raise SystemExit(f'Source changed: {path}')
print('All 26 MATLAB analysis files match their recorded original hashes.')
