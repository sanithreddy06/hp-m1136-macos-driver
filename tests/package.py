"""Expand a locally built Installer package. Run only a redirected, unprivileged copy."""
import os, subprocess, tempfile, shutil, zipfile, sys
from pathlib import Path
from xml.etree import ElementTree as ET

root = Path(__file__).resolve().parents[1]
pkg = Path(sys.argv[1]).resolve()
if os.getuid()==0 or not __debug__:
    raise SystemExit("Run as a regular user with assertions enabled")
with tempfile.TemporaryDirectory() as tmp:
    d=Path(tmp)
    expanded=d/'expanded'
    subprocess.run(['pkgutil','--expand-full',pkg,expanded],check=True)
    part=expanded/'Printer.pkg'
    scripts=part/'Scripts'
    assert not (part/'Payload').exists()
    assert ET.parse(part/'PackageInfo').find('scripts/postinstall').get('file')=='./postinstall'
    assert ET.parse(expanded/'Distribution').find('options').get('hostArchitectures')=='arm64'
    for local in ['driver/rastertoxqx','ppd/m1136.ppd','scripts/common.sh','installer/postinstall']:
        assert (scripts/Path(local).name).read_bytes()==(root/local).read_bytes()
    assert os.access(scripts/'postinstall',os.X_OK)
    with zipfile.ZipFile(scripts/'Source.zip') as z:
        assert z.testzip() is None
        assert {'filter.c','src/jbig.c','src/foo2xqx.c','src/xqx.h','LICENSE','NOTICE','installer/postinstall','scripts/build.sh'}<=set(z.namelist())
        for f in z.namelist():
            assert not f.startswith('/') and '..' not in Path(f).parts and z.read(f)==(root/f).read_bytes()
    subprocess.run(['codesign','--verify',scripts/'rastertoxqx'],check=True)
    subprocess.run(['sh','-n',scripts/'postinstall'],check=True)
    for folder in ['bin','Library/Printers','etc/cups/ppd']:
        (d/folder).mkdir(parents=True,exist_ok=True)
    def mock(name,body):
        f=d/'bin'/name
        f.write_text('#!/bin/sh\nset -eu\n'+body+'\n')
        f.chmod(0o755)
    mock('id','echo 0')
    mock('sysctl','echo 1')
    mock('sw_vers','echo "$VERSION"')
    mock('lpinfo','''for n in $(seq 1 "$COUNT"); do echo "direct usb://Hewlett-Packard/HP%20LaserJet%20Professional%20M1136%20MFP?serial=TEST$n"; done''')
    mock('lpstat','''case "$1" in
    -r) echo "scheduler is running" ;;
    -p) test -f "$BOX/queue" ;;
    -a) echo "HP_M1136 accepting requests" ;;
    *) exit 1 ;; esac''')
    mock('lpadmin','''test "$2" = HP_M1136
    test "$5" = "usb://Hewlett-Packard/HP%20LaserJet%20Professional%20M1136%20MFP?serial=TEST1"
    test "$FAIL" != register
    cp m1136.ppd "$BOX/etc/cups/ppd/HP_M1136.ppd"
    touch "$BOX/queue"''')
    mock('ipptool','echo "printer-uuid (uri) = urn:uuid:example"')
    mock('lpoptions','echo M1136Quality')
    mock('install','shift 4; /usr/bin/install "$@"')
    mock('stat','echo root:wheel:755')
    mock('cupstestppd','test "$FAIL" != ppd')
    for name in ['common.sh','postinstall']:
        f=scripts/name
        s=f.read_text().replace('/Library/Printers',tmp+'/Library/Printers').replace('/etc/cups',tmp+'/etc/cups')
        s=s.replace('PATH=/usr/bin:', 'PATH='+tmp+'/bin:/usr/bin:')
        s=s.replace('if ! lpadmin -','if ! '+tmp+'/bin/lpadmin -')
        f.write_text(s)
    driver=d/'Library/Printers/M1136'
    def run(ok=False,count=1,fail='',version='27.2.1',volume='/'):
        env=dict(BOX=tmp,VERSION=version,COUNT=str(count),FAIL=fail)
        res=subprocess.run(['/bin/sh',scripts/'postinstall','pkg','/',volume],cwd=d,env=env,capture_output=True,text=True)
        assert (res.returncode==0)==ok, res.stdout+res.stderr
    run(count=0)
    run(count=2)
    run(version='27.1')
    run(version='28.0')
    run(volume='/Volumes/Other')
    (d/'queue').touch()
    run()
    (d/'queue').unlink()
    run(fail='ppd')
    assert not driver.exists()
    run(fail='register')
    assert not driver.exists()
    run(ok=True)
    receipt=(driver/'community-v1').read_text()
    assert 'urn:uuid:example' in receipt
    assert (driver/'rastertoxqx').read_bytes()==(root/'driver/rastertoxqx').read_bytes()
    run()
    assert (driver/'community-v1').read_text()==receipt
    print('Embedded files, simulated setup, refusal and recovery tests passed')
