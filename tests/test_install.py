import importlib.util
from pathlib import Path
import subprocess,sys,tempfile,unittest

SCRIPT=Path(__file__).resolve().parents[1]/'scripts/install.py'
spec=importlib.util.spec_from_file_location('installer',SCRIPT);installer=importlib.util.module_from_spec(spec);spec.loader.exec_module(installer)

class InstallerTests(unittest.TestCase):
    def invoke(self,home,*args):return subprocess.run([sys.executable,str(SCRIPT),'--home',str(home),*args],capture_output=True)

    def test_dry_run_has_no_side_effects(self):
        with tempfile.TemporaryDirectory() as temp:
            home=Path(temp);result=self.invoke(home,'--all','--dry-run')
            self.assertEqual(result.returncode,0);self.assertEqual(list(home.iterdir()),[])

    def test_install_preserves_unrelated_files_and_refuses_repeat(self):
        with tempfile.TemporaryDirectory() as temp:
            home=Path(temp);existing=home/'.claude/skills/custom';existing.mkdir(parents=True);(existing/'note.txt').write_text('keep')
            self.assertEqual(self.invoke(home,'--claude').returncode,0)
            self.assertEqual((existing/'note.txt').read_text(),'keep')
            before={str(p.relative_to(home)):p.read_bytes() for p in home.rglob('*') if p.is_file()}
            self.assertNotEqual(self.invoke(home,'--claude').returncode,0)
            after={str(p.relative_to(home)):p.read_bytes() for p in home.rglob('*') if p.is_file()}
            self.assertEqual(before,after)

    def test_collision_anywhere_prevents_all_copies(self):
        with tempfile.TemporaryDirectory() as temp:
            home=Path(temp);collision=home/'.gemini/skills'/next(installer.SOURCE.iterdir()).name;collision.mkdir(parents=True)
            result=self.invoke(home,'--all');self.assertNotEqual(result.returncode,0)
            self.assertFalse((home/'.agents').exists());self.assertFalse((home/'.claude').exists())

    def test_target_symlink_is_refused(self):
        with tempfile.TemporaryDirectory() as temp, tempfile.TemporaryDirectory() as other:
            home=Path(temp)
            try:(home/'.claude').symlink_to(Path(other),target_is_directory=True)
            except OSError:self.skipTest('Symlink creation unavailable')
            self.assertNotEqual(self.invoke(home,'--claude').returncode,0)
            self.assertEqual(list(Path(other).iterdir()),[]);self.assertFalse((home/'.agents').exists())

if __name__=='__main__':unittest.main()
