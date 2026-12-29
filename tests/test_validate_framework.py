import re
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
SCRIPT = ROOT / "scripts" / "validate_framework.py"


def run(*args):
    return subprocess.run([sys.executable, str(SCRIPT), "--root", str(ROOT), *args], text=True, capture_output=True)


class ValidatorTests(unittest.TestCase):
    def test_template_is_valid(self):
        result = run()
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)

    def test_template_is_not_a_ready_instance(self):
        result = run("--instancia")
        self.assertEqual(result.returncode, 1)
        self.assertTrue("sin llenar" in result.stdout or "unknown" in result.stdout)


    def test_enabled_laboratory_rejects_placeholders(self):
        with tempfile.TemporaryDirectory() as tmp:
            copy = Path(tmp) / "repo"
            shutil.copytree(ROOT, copy, ignore=shutil.ignore_patterns(".git"))
            config = copy / "client.config.yaml"
            command = [sys.executable, str(SCRIPT), "--root", str(copy), "--instancia"]
            before = subprocess.run(command, text=True, capture_output=True)
            self.assertNotIn("laboratorio.approver", before.stdout)
            text = config.read_text(encoding="utf-8")
            self.assertEqual(text.count("laboratorio:\n  enabled: false"), 1)
            config.write_text(text.replace("laboratorio:\n  enabled: false", "laboratorio:\n  enabled: true"), encoding="utf-8")
            after = subprocess.run(command, text=True, capture_output=True)
            self.assertIn("laboratorio.approver", after.stdout)

    def test_local_links_exist(self):
        broken = []
        for path in ROOT.rglob("*.md"):
            if ".git" in path.parts:
                continue
            for target in re.findall(r"\]\(([^)\s]+)\)", path.read_text(encoding="utf-8")):
                target = target.split("#", 1)[0]
                if target and "://" not in target and not target.startswith("mailto:") and not (path.parent / target).exists():
                    broken.append(f"{path.relative_to(ROOT)} -> {target}")
        self.assertEqual(broken, [])


if __name__ == "__main__":
    unittest.main()
