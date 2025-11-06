*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${LOGIN_URL}          https://your-healthcare-portal.com/login
${PHYSICIAN_USERNAME}    physician_user
${PHYSICIAN_PASSWORD}    physician_pass
${PHARMACIST_USERNAME}   pharmacist_user
${MESSAGE_TEXT}          "Test secure message from physician to pharmacist."
${MESSAGE_CONFIRMATION}  Message delivered successfully
${AUDIT_PAGE_URL}        https://your-healthcare-portal.com/audit

*** Test Cases ***
TC-01 Secure Messaging Between Physician and Pharmacist
    [Documentation]    Verify that a physician can securely send a message to a pharmacist and audit log is created.

    # Login as Physician
    Open Browser    ${LOGIN_URL}    chrome
    Input Text      id=username     ${PHYSICIAN_USERNAME}
    Input Text      id=password     ${PHYSICIAN_PASSWORD}
    Click Button    id=loginBtn
    Wait Until Page Contains Element    id=messagingMenu    timeout=10s

    # Navigate to Messaging
    Click Element   id=messagingMenu
    Wait Until Page Contains Element    id=searchUserBox    timeout=5s

    # Search for Pharmacist and Send Message
    Input Text      id=searchUserBox    ${PHARMACIST_USERNAME}
    Click Button    id=searchBtn
    Wait Until Page Contains Element    id=messageTextArea    timeout=5s
    Input Text      id=messageTextArea    ${MESSAGE_TEXT}
    Click Button    id=sendMessageBtn

    # Verify Message Delivery Confirmation
    Wait Until Page Contains    ${MESSAGE_CONFIRMATION}    timeout=5s

    # Verify Audit Log
    Go To                     ${AUDIT_PAGE_URL}
    Wait Until Page Contains   ${PHARMACIST_USERNAME}    timeout=5s
    Wait Until Page Contains   ${MESSAGE_TEXT}           timeout=5s

    # Cleanup
    Close Browser
