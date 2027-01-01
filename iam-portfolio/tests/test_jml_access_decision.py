import unittest

from labs.python_iam_access_decision.src.jml_access_decision import determine_access, process_records


class DetermineAccessTests(unittest.TestCase):
    def test_active_approved_department_is_eligible(self):
        result = determine_access({"employee_id": "1", "name": "Alex", "department": "IT", "status": "Active"})
        self.assertEqual(result["decision"], "ELIGIBLE")

    def test_active_hr_is_eligible(self):
        result = determine_access({"employee_id": "2", "name": "Sam", "department": "HR", "status": "Active"})
        self.assertEqual(result["decision"], "ELIGIBLE")

    def test_active_finance_is_eligible(self):
        result = determine_access({"employee_id": "3", "name": "Jordan", "department": "Finance", "status": "Active"})
        self.assertEqual(result["decision"], "ELIGIBLE")

    def test_terminated_employee_is_marked_for_disablement(self):
        result = determine_access({"employee_id": "4", "name": "Casey", "department": "IT", "status": "Terminated"})
        self.assertEqual(result["decision"], "DISABLE")

    def test_unapproved_department_requires_review(self):
        result = determine_access({"employee_id": "5", "name": "Riley", "department": "Operations", "status": "Active"})
        self.assertEqual(result["decision"], "MANUAL_REVIEW")

    def test_pending_status_requires_review(self):
        result = determine_access({"employee_id": "6", "name": "Jamie", "department": "IT", "status": "Pending"})
        self.assertEqual(result["decision"], "MANUAL_REVIEW")

    def test_missing_required_field_requires_review(self):
        result = determine_access({"employee_id": "7", "name": "Morgan", "department": "IT", "status": ""})
        self.assertEqual(result["decision"], "MANUAL_REVIEW")
        self.assertIn("Missing required field", result["reason"])

    def test_batch_processing_returns_one_result_per_record(self):
        records = [
            {"employee_id": "1", "name": "Alex", "department": "IT", "status": "Active"},
            {"employee_id": "2", "name": "Casey", "department": "HR", "status": "Terminated"},
        ]
        self.assertEqual(len(process_records(records)), 2)


if __name__ == "__main__":
    unittest.main()
