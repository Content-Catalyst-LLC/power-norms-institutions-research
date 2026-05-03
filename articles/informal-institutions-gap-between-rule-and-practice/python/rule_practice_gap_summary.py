"""
Synthetic Rule-Practice Gap Summary

Educational Python example for organizing formal rules and observed practices.
Use synthetic data in public repositories. Real institutional data requires
careful consent, anonymization, and confidentiality review.
"""

import csv
from collections import Counter
from pathlib import Path


def load_gaps(csv_path: Path) -> list[dict]:
    """Load synthetic rule-practice gap records."""
    with csv_path.open("r", encoding="utf-8") as file:
        return list(csv.DictReader(file))


def summarize_gaps(records: list[dict]) -> dict:
    """Summarize gap types and sensitivity flags."""
    gap_type_counts = Counter(row["gap_type"] for row in records)
    sensitivity_counts = Counter(row["ethical_sensitivity"] for row in records)

    return {
        "gap_type_counts": dict(gap_type_counts),
        "ethical_sensitivity_counts": dict(sensitivity_counts),
        "interpretive_warning": "Rule-practice gaps require contextual interpretation and ethical caution."
    }


if __name__ == "__main__":
    input_path = Path("articles/informal-institutions-gap-between-rule-and-practice/data/synthetic_rule_practice_gaps.csv")
    records = load_gaps(input_path)
    print(summarize_gaps(records))
