"""Create the 1.0.0 ZIP from a reviewed Git index without host metadata."""
from pathlib import Path
import hashlib, subprocess, zipfile
import os
os.chdir(Path(__file__).resolve().parents[1])
name = 'hp-m1136-macos-driver-1.0.0-arm64'
target = Path('releases') / (name + '.zip')
target.parent.mkdir(exist_ok=True)
entries = subprocess.check_output(['git','ls-files','--stage','-z']).decode().split('\0')
with zipfile.ZipFile(target,'w') as archive:
    for entry in entries:
        if not entry:
            continue
        meta, path = entry.split('\t',1)
        if path.startswith(('releases/', '.github/')) or path == '.gitignore':
            continue
        mode, obj, stage = meta.split()
        if mode not in ('100644','100755') or stage != '0':
            raise ValueError(path)
        blob = subprocess.check_output(['git','cat-file','blob',obj])
        item = zipfile.ZipInfo(name+'/'+path,(2026,12,22,0,0,0))
        item.create_system = 3
        item.external_attr = int(mode,8)<<16
        archive.writestr(item,blob)
print(hashlib.sha256(target.read_bytes()).hexdigest()+'  '+target.name)
