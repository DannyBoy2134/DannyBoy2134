"""Rule-based IAM access decision learning exercise.

Reads fictional employee records and produces a decision report.
It never provisions, disables or modifies directory identities.
"""
from __future__ import annotations

import argparse
import csv
from pathlib import Path
from typing import Dict, Iterable, List

APPROVED_DEPARTMENTS = {"IT", "HR", "Finance"}
REQUIRED_FIELDS = {"employee_id", "name", "department", "status"}


def determine_access(employee: Dict[str, str]) -> Dict[str, str]:
    """Return a conservative IAM decision for one employee record."""
    missing = [field for field in REQUIRED_FIELDS if not str(employee.get(field, "")).strip()]
    if missing:
        return {
            "employee_id": employee.get("employee_id", ""),
            "name": employee.get("name", ""),
            "decision": "MANUAL_REVIEW",
            "reason": f"Missing required field(s): {', '.join(sorted(missing))}",
        }

    status = employee["status"].strip().casefold()
    department = employee["department"].strip()

    if status == "terminated":
        decision, reason = "DISABLE", "Employee status is Terminated."
    elif status == "active" and department in APPROVED_DEPARTMENTS:
        decision, reason = "ELIGIBLE", "Active employee in an approved department."
    else:
        decision, reason = "MANUAL_REVIEW", "Status or department is outside the approved rules."

    return {
        "employee_id": employee["employee_id"],
        "name": employee["name"],
        "decision": decision,
        "reason": reason,
    }


def process_records(records: Iterable[Dict[str, str]]) -> List[Dict[str, str]]:
    """Evaluate an iterable of input records."""
    return [determine_access(record) for record in records]


def read_csv(path: Path) -> List[Dict[str, str]]:
    """Load records from CSV and validate the header."""
    with path.open("r", newline="", encoding="utf-8-sig") as handle:
        reader = csv.DictReader(handle)
        if reader.fieldnames is None or not REQUIRED_FIELDS.issubset(reader.fieldnames):
            raise ValueError("Input CSV must contain columns: " + ", ".join(sorted(REQUIRED_FIELDS)))
        return list(reader)


def write_csv(records: List[Dict[str, str]], path: Path) -> None:
    """Write the decision report, creating its parent folder if needed."""
    path.parent.mkdir(parents=True, exist_ok=True)
    fieldnames = ["employee_id", "name", "decision", "reason"]
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(records)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input", required=True, type=Path, help="Path to fictional employee CSV")
    parser.add_argument("--output", required=True, type=Path, help="Path for the decision CSV")
    args = parser.parse_args()

    if not args.input.is_file():
        parser.error(f"Input file does not exist: {args.input}")

    try:
        results = process_records(read_csv(args.input))
        write_csv(results, args.output)
    except (OSError, UnicodeError, csv.Error, ValueError) as exc:
        parser.exit(2, f"Error: {exc}\n")

    counts: Dict[str, int] = {}
    for result in results:
        counts[result["decision"]] = counts.get(result["decision"], 0) + 1
    print(f"Processed {len(results)} fictional employee record(s).")
    for decision in ("ELIGIBLE", "DISABLE", "MANUAL_REVIEW"):
        print(f"{decision}: {counts.get(decision, 0)}")
    print(f"Report written to: {args.output}")
    print("No directory accounts or permissions were changed.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
