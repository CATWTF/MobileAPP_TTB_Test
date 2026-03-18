*** Settings ***
Library           Collections
Library           OperatingSystem
Library           String
Library           RequestsLibrary
Library           SeleniumLibrary

Resource          src/resources/keywords/api.common.resource
Resource          src/resources/keywords/db.common.resource
Resource          src/resources/keywords/validation.resource
Resource          src/resources/keywords/Step_Test_Cases.resource

Variables         src/resources/variables/api/api_common.yaml
Variables         src/resources/variables/db/db_common.yaml

*** Variables ***
${ENV_CONFIG_FILE}    ${CURDIR}${/}env.config.yaml
