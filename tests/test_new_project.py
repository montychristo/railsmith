"""Exercise project space creation with disposable templates."""

import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest


RAILSMITH = Path(__file__).resolve().parents[1]


class NewProjectTests(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.root = Path(directory.name)
        scripts = self.root / "scripts"
        scripts.mkdir()
        self.launcher = shutil.copy2(RAILSMITH / "scripts/new-project", scripts)
        shutil.copytree(
            RAILSMITH / "projects/_template", self.root / "projects/_template"
        )
        self.space = self.root / "projects/notes"

    def create(self, *args, env=None):
        return subprocess.run(
            [self.launcher, "notes", *args], text=True, capture_output=True, env=env
        )

    def test_default_path(self):
        result = self.create()
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("/path/to/notes", (self.space / "AGENTS.md").read_text())

    def test_ampersand_does_not_reinsert_placeholder(self):
        path = "/checkouts/Research & Design"
        result = self.create(path)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn(path, (self.space / "AGENTS.md").read_text())

    def test_substitutes_checkout_path_literally(self):
        path = r"/checkouts/Design & Print | Reader's notes: Draft #1\sample"
        result = self.create(path)
        self.assertEqual(result.returncode, 0, result.stderr)

        for name in ("AGENTS.md", "CLAUDE.md", "GEMINI.md", "cursor.mdc"):
            with self.subTest(template=name):
                content = (self.space / name).read_text()
                self.assertIn(path, content)
                self.assertNotIn("__REPO_PATH__", content)
        config = (self.space / "config.yaml").read_text()
        self.assertIn("repo_path: '" + path.replace("'", "''") + "'\n", config)

    def test_force_preserves_existing_space_when_path_cannot_be_rendered(self):
        env = {**os.environ, "LC_ALL": "C"}
        invalid_characters = (
            "\n", "\r", "\v", "\u0081", "\u0085", "\u2028", "\u2029", "\ufffe", "\uffff",
        )
        for character in invalid_characters:
            with self.subTest(character=character):
                created = self.create("--force")
                self.assertEqual(created.returncode, 0, created.stderr)
                notes = self.space / "local.md"
                notes.write_text("Existing project notes\n")

                result = self.create(f"/checkouts/Design{character}print", "--force", env=env)
                self.assertNotEqual(result.returncode, 0)
                self.assertIn("repository path must fit on one line", result.stderr)
                self.assertEqual(notes.read_text(), "Existing project notes\n")
