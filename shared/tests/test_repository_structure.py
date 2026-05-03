from pathlib import Path


def test_readme_exists():
    assert Path("README.md").exists()


def test_institutional_schema_exists():
    assert Path("shared/schemas/institutional_research_schema.sql").exists()


def test_ethics_file_exists():
    assert Path("shared/ethics/institutional-research-confidentiality.md").exists()


def test_norm_inventory_script_exists():
    assert Path("articles/social-norms-informal-regulation-of-behavior/python/norm_inventory_summary.py").exists()
