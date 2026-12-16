"""D3: assets/knowledge_trees/page_links.json is what the shipped trees say."""
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


def test_page_links_match_the_trees():
    r = subprocess.run([sys.executable, str(ROOT / 'tool/knowledge/build_page_links.py'), '--check'],
                       capture_output=True, text=True)
    assert r.returncode == 0, r.stdout + r.stderr
