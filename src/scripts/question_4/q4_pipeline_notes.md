# Jenkins Pipeline Notes

This folder keeps script-related notes for question 4.

Pipeline file is located at project root:
- `Jenkinsfile`

Main stages:
1. Checkout Code From Git
2. Install Dependencies
 3. Run Q1
 4. Run Q2
 5. Run Q3
 6. Run Q4
 7. Run Q5
 8. Summary
 9. Send Result To Jenkins

Current Jenkinsfile behavior:
- Uses `checkout scm` from the current Jenkins job source.
- Installs Robot dependencies with `python -m pip` and includes `pyyaml`.
- Supports both Linux (`sh`) and Windows (`bat`) agents.
- Runs each question in separate stages and stores outputs under:
	- `Test Resure/question_4_jenkins/question_1`
	- `Test Resure/question_4_jenkins/question_2`
	- `Test Resure/question_4_jenkins/question_3`
	- `Test Resure/question_4_jenkins/question_5_robot`
	- `Test Resure/question_4_jenkins/question_5_python_output.txt`
- Q4 is a markdown note file and is marked as `NOT_RUN`.
- Generates end-of-log summary and saves it at:
	- `Test Resure/question_4_jenkins/summary.txt`
- Archives all artifacts from:
	- `Test Resure/question_4_jenkins/**`
