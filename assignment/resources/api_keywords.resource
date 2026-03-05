*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE_URL}    https://reqres.in
# NOTE: Get your free API key from https://app.reqres.in
# You can override this via command line: --variable API_KEY:your_key_here
${API_KEY}     reqres-free-v1

*** Keywords ***
The Reqres API Base URL Is Set
    ${headers}=    Create Dictionary    x-api-key=${API_KEY}
    Create Session    reqres    ${BASE_URL}    headers=${headers}    verify=${True}

I Send A GET Request To Single User With Id "${user_id}"
    ${response}=    GET On Session    reqres    /api/users/${user_id}
    Set Test Variable    ${RESPONSE}    ${response}

I Send A POST Request To Create User With Name "${name}" And Job "${job}"
    ${body}=    Create Dictionary    name=${name}    job=${job}
    ${response}=    POST On Session    reqres    /api/users    json=${body}
    Set Test Variable    ${RESPONSE}    ${response}

The Response Status Code Should Be "${status_code}"
    Should Be Equal As Strings    ${RESPONSE.status_code}    ${status_code}

The Response Should Contain User Data
    ${json}=    Set Variable    ${RESPONSE.json()}
    Dictionary Should Contain Key    ${json}[data]    id
    Dictionary Should Contain Key    ${json}[data]    email
    Dictionary Should Contain Key    ${json}[data]    first_name
    Dictionary Should Contain Key    ${json}[data]    last_name

The Response Should Contain User Id "${expected_id}"
    ${json}=    Set Variable    ${RESPONSE.json()}
    ${id}=    Convert To String    ${json}[data][id]
    Should Be Equal    ${id}    ${expected_id}

The Response Should Contain Email "${expected_email}"
    ${json}=    Set Variable    ${RESPONSE.json()}
    Should Be Equal    ${json}[data][email]    ${expected_email}

The Response Should Contain First Name "${expected_first_name}"
    ${json}=    Set Variable    ${RESPONSE.json()}
    Should Be Equal    ${json}[data][first_name]    ${expected_first_name}

The Response Should Contain Last Name "${expected_last_name}"
    ${json}=    Set Variable    ${RESPONSE.json()}
    Should Be Equal    ${json}[data][last_name]    ${expected_last_name}

The Response Should Contain Created User With Name "${expected_name}"
    ${json}=    Set Variable    ${RESPONSE.json()}
    Should Be Equal    ${json}[name]    ${expected_name}

The Response Should Contain Created User With Job "${expected_job}"
    ${json}=    Set Variable    ${RESPONSE.json()}
    Should Be Equal    ${json}[job]    ${expected_job}

The Response Should Contain Id
    ${json}=    Set Variable    ${RESPONSE.json()}
    Dictionary Should Contain Key    ${json}    id

The Response Should Contain Created At Timestamp
    ${json}=    Set Variable    ${RESPONSE.json()}
    Dictionary Should Contain Key    ${json}    createdAt
