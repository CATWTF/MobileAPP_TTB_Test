pipeline {
    agent any

    environment {
        OUTPUT_ROOT = 'Test Resure/question_4_jenkins'
        SUMMARY_DIR = 'Test Resure/question_4_jenkins/summary'
    }

    stages {
        stage('Checkout Code From Git') {
            steps {
                checkout scm
            }
        }

        stage('Install Dependencies') {
            steps {
                script {
                    if (isUnix()) {
                        sh 'python -m pip install robotframework robotframework-seleniumlibrary robotframework-requests pyyaml'
                        sh 'mkdir -p "${OUTPUT_ROOT}" "${SUMMARY_DIR}"'
                    } else {
                        bat 'python -m pip install robotframework robotframework-seleniumlibrary robotframework-requests pyyaml'
                        bat 'if not exist "Test Resure\\question_4_jenkins" mkdir "Test Resure\\question_4_jenkins"'
                        bat 'if not exist "Test Resure\\question_4_jenkins\\summary" mkdir "Test Resure\\question_4_jenkins\\summary"'
                    }
                }
            }
        }

        stage('Run Q1') {
            steps {
                script {
                    if (isUnix()) {
                        int code = sh(returnStatus: true, script: 'python -m robot -d "${OUTPUT_ROOT}/question_1" "src/scripts/question_1/q1_duplicate_items.robot"')
                        writeFile file: "${SUMMARY_DIR}/q1.status", text: code == 0 ? 'PASS' : 'FAIL'
                    } else {
                        int code = bat(returnStatus: true, script: 'python -m robot -d "Test Resure\\question_4_jenkins\\question_1" "src\\scripts\\question_1\\q1_duplicate_items.robot"')
                        writeFile file: "${SUMMARY_DIR}/q1.status", text: code == 0 ? 'PASS' : 'FAIL'
                    }
                    if (readFile("${SUMMARY_DIR}/q1.status").trim() == 'FAIL') {
                        unstable('Q1 failed')
                    }
                }
            }
        }

        stage('Run Q2') {
            steps {
                script {
                    if (isUnix()) {
                        int code = sh(returnStatus: true, script: 'python -m robot -d "${OUTPUT_ROOT}/question_2" "src/scripts/question_2/q2_login_web.robot"')
                        writeFile file: "${SUMMARY_DIR}/q2.status", text: code == 0 ? 'PASS' : 'FAIL'
                    } else {
                        int code = bat(returnStatus: true, script: 'python -m robot -d "Test Resure\\question_4_jenkins\\question_2" "src\\scripts\\question_2\\q2_login_web.robot"')
                        writeFile file: "${SUMMARY_DIR}/q2.status", text: code == 0 ? 'PASS' : 'FAIL'
                    }
                    if (readFile("${SUMMARY_DIR}/q2.status").trim() == 'FAIL') {
                        unstable('Q2 failed')
                    }
                }
            }
        }

        stage('Run Q3') {
            steps {
                script {
                    if (isUnix()) {
                        int code = sh(returnStatus: true, script: 'python -m robot -d "${OUTPUT_ROOT}/question_3" "src/scripts/question_3/q3_get_user_profile_api.robot"')
                        writeFile file: "${SUMMARY_DIR}/q3.status", text: code == 0 ? 'PASS' : 'FAIL'
                    } else {
                        int code = bat(returnStatus: true, script: 'python -m robot -d "Test Resure\\question_4_jenkins\\question_3" "src\\scripts\\question_3\\q3_get_user_profile_api.robot"')
                        writeFile file: "${SUMMARY_DIR}/q3.status", text: code == 0 ? 'PASS' : 'FAIL'
                    }
                    if (readFile("${SUMMARY_DIR}/q3.status").trim() == 'FAIL') {
                        unstable('Q3 failed')
                    }
                }
            }
        }

        stage('Run Q4') {
            steps {
                script {
                    writeFile file: "${SUMMARY_DIR}/q4.status", text: 'NOT_RUN (markdown notes)'
                    echo 'Q4 is documentation only: src/scripts/question_4/q4_pipeline_notes.md'
                }
            }
        }

        stage('Run Q5') {
            steps {
                script {
                    if (isUnix()) {
                        int codeRobot = sh(returnStatus: true, script: 'python -m robot -d "${OUTPUT_ROOT}/question_5_robot" "src/scripts/question_5/q5_cipher.robot"')
                        int codePy = sh(returnStatus: true, script: 'python "src/scripts/question_5/q5_simple_cipher.py" | tee "${OUTPUT_ROOT}/question_5_python_output.txt"')
                        writeFile file: "${SUMMARY_DIR}/q5_robot.status", text: codeRobot == 0 ? 'PASS' : 'FAIL'
                        writeFile file: "${SUMMARY_DIR}/q5_python.status", text: codePy == 0 ? 'PASS' : 'FAIL'
                    } else {
                        int codeRobot = bat(returnStatus: true, script: 'python -m robot -d "Test Resure\\question_4_jenkins\\question_5_robot" "src\\scripts\\question_5\\q5_cipher.robot"')
                        int codePy = bat(returnStatus: true, script: 'python "src\\scripts\\question_5\\q5_simple_cipher.py" > "Test Resure\\question_4_jenkins\\question_5_python_output.txt"')
                        writeFile file: "${SUMMARY_DIR}/q5_robot.status", text: codeRobot == 0 ? 'PASS' : 'FAIL'
                        writeFile file: "${SUMMARY_DIR}/q5_python.status", text: codePy == 0 ? 'PASS' : 'FAIL'
                    }
                    if (readFile("${SUMMARY_DIR}/q5_robot.status").trim() == 'FAIL' || readFile("${SUMMARY_DIR}/q5_python.status").trim() == 'FAIL') {
                        unstable('Q5 failed')
                    }
                }
            }
        }

        stage('Summary') {
            steps {
                script {
                    def q1 = fileExists("${SUMMARY_DIR}/q1.status") ? readFile("${SUMMARY_DIR}/q1.status").trim() : 'N/A'
                    def q2 = fileExists("${SUMMARY_DIR}/q2.status") ? readFile("${SUMMARY_DIR}/q2.status").trim() : 'N/A'
                    def q3 = fileExists("${SUMMARY_DIR}/q3.status") ? readFile("${SUMMARY_DIR}/q3.status").trim() : 'N/A'
                    def q4 = fileExists("${SUMMARY_DIR}/q4.status") ? readFile("${SUMMARY_DIR}/q4.status").trim() : 'N/A'
                    def q5r = fileExists("${SUMMARY_DIR}/q5_robot.status") ? readFile("${SUMMARY_DIR}/q5_robot.status").trim() : 'N/A'
                    def q5p = fileExists("${SUMMARY_DIR}/q5_python.status") ? readFile("${SUMMARY_DIR}/q5_python.status").trim() : 'N/A'

                    def summary = """\
===== TEST SUMMARY =====
Q1 (Robot): ${q1}
Q2 (Robot): ${q2}
Q3 (Robot): ${q3}
Q4 (Notes): ${q4}
Q5 (Robot): ${q5r}
Q5 (Python): ${q5p}
========================
"""
                    echo summary
                    writeFile file: "${OUTPUT_ROOT}/summary.txt", text: summary
                }
            }
        }

        stage('Send Result To Jenkins') {
            steps {
                archiveArtifacts artifacts: 'Test Resure/question_4_jenkins/**', allowEmptyArchive: true
            }
        }
    }
}
