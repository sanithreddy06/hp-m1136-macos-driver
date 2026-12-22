"""Exercise a temporary copy with local stubs. Never invoke sudo or real CUPS administration."""
from pathlib import Path
import tempfile, shutil, subprocess, os
root = Path(__file__).resolve().parents[1]
with tempfile.TemporaryDirectory() as tmp:
    d = Path(tmp)
    for folder in ['driver', 'scripts', 'ppd']:
        shutil.copytree(root/folder, d/folder)
    for folder in ['bin','Library/Printers','etc/cups/ppd']:
        (d/folder).mkdir(parents=True,exist_ok=True)
    def stub(name, text):
        path = d/'bin'/name
        path.write_text('#!/bin/sh\nset -eu\n'+text+'\n')
        path.chmod(0o755)
    stub('sudo','[ "$1" = -v ] && exit 0\nexec "$@"')
    stub('chown',':')
    stub('stat','/usr/bin/stat "$@" | sed "s/^$(id -un):$(id -gn):/root:wheel:/;s/^$(id -un)$/root/"')
    stub('lpinfo','echo "direct usb://Hewlett-Packard/HP%20LaserJet%20Professional%20M1136%20MFP?serial=EXAMPLE"')
    stub('lpstat','''case "$1" in
    -r) echo "scheduler is running" ;;
    -p) test -f queue ;;
    -a) echo "HP_M1136 accepting requests" ;;
    -o) if test -f jobs; then echo "pending"; fi ;;
    *) exit 1 ;;
    esac''')
    stub('lpadmin','''test "$2" = HP_M1136
    if test "$1" = -x; then rm queue etc/cups/ppd/HP_M1136.ppd
    else cp ppd/m1136.ppd etc/cups/ppd/HP_M1136.ppd; echo example >queue; fi''')
    stub('ipptool','echo "printer-uuid (uri) = urn:uuid:$(cat queue)"')
    stub('lpoptions','echo M1136Quality')
    stub('cupstestppd',':')
    for f in (d/'scripts').glob('*.sh'):
        s = f.read_text().replace('/Library/Printers',tmp+'/Library/Printers').replace('/etc/cups',tmp+'/etc/cups')
        s = s.replace('PATH=/usr/bin:', 'PATH='+tmp+'/bin:/usr/bin:')
        s = s.replace('sudo ',tmp+'/bin/sudo ').replace(' lpadmin -',' '+tmp+'/bin/lpadmin -').replace('\nlpadmin -','\n'+tmp+'/bin/lpadmin -')
        f.write_text(s)
    def run(action,success,reply='REMOVE'):
        p = subprocess.run(['sh','scripts/'+action+'.sh'],cwd=d,text=True,input=reply+'\n',capture_output=True)
        if (p.returncode==0)!=success:
            raise RuntimeError(p.stdout+p.stderr)
    unrelated=d/'etc/cups/ppd/other.ppd'
    unrelated.write_text('keep')
    run('install',True)
    run('install',False)
    run('uninstall',False,'cancel')
    (d/'jobs').touch()
    run('uninstall',False)
    (d/'jobs').unlink()
    (d/'queue').write_text('replacement')
    run('uninstall',False)
    (d/'queue').write_text('example')
    run('uninstall',True)
    assert not (d/'queue').exists() and not (d/'Library/Printers/M1136').exists()
    assert unrelated.read_text()=='keep'
    print('Simulated setup, collisions, cancellation, jobs, UUID change and removal passed')
