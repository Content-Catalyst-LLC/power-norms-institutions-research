"""
Synthetic Norm Inventory Summary

Educational Python utility for organizing synthetic norm records.
This script does not interpret real institutions. It demonstrates transparent
research organization using synthetic teaching data.
"""

import csv
from collections import Counter
from pathlib import Path


def load_norms(csv_path: Path) -> list[dict]:
    """Load synthetic norm inventory records."""
    with csv_path.open("r", encoding="utf-8") as file:
        return list(csv.DictReader(file))


def summarize_norms(records: list[dict]) -> dict:
    """Summarize formal/informal norms and sanction types."""
    formal_counts = Counter(row["formal_or_informal"] for row in records)
    sanction_counts = Counter(row["sanction_type"] for row in records)
    setting_counts = Counter(row["institutional_setting"] for row in records)

    return {
        "formal_or_informal_counts": dict(formal_counts),
        "sanction_type_counts": dict(sanction_counts),
        "institutional_setting_counts": dict(setting_counts),
        "interpretive_warning": "Counts organize synthetic examples; they do not explain institutions without context."
    }


if __name__ == "__main__":
    input_path = Path("articles/social-norms-informal-regulation-of-behavior/data/synthetic_norm_inventory.csv")
    records = load_norms(input_path)
    summary = summarize_norms(records)
    print(summary)
