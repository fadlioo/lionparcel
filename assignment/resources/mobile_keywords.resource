*** Settings ***
Library    AppiumLibrary

*** Variables ***
${APPIUM_SERVER}    http://127.0.0.1:4723
${PLATFORM_NAME}    Android
${DEVICE_NAME}      emulator-5556
${APP_PACKAGE}      com.lionparcel.services.consumer
${APP_ACTIVITY}     com.lionparcel.services.consumer.view.splash.BrandingActivity
${AUTOMATION_NAME}  UiAutomator2

# Elements - Homepage
${ONBOARDING_SKIP_BTN}      xpath=//*[contains(@text, 'Tanpa Akun')]
${HOME_CEK_ONGKIR_BTN}      xpath=//*[@clickable='true' and .//*[@text='Cek Ongkir']]
# Fallback coordinates for 1080x2400: Center of [21,1570][229,1767] is [125, 1668]
${HOME_CEK_ONGKIR_X}         125
${HOME_CEK_ONGKIR_Y}         1668
${HOME_BERANDA_TAB}         xpath=//*[contains(@text, 'Beranda')]

# Elements - Cek Ongkir Form
${ORIGIN_INPUT_BTN}         xpath=//*[contains(@resource-id, 'txtOriginTitle')] | //*[contains(@text, 'Asal')]
${DESTINATION_INPUT_BTN}    xpath=//*[contains(@resource-id, 'txtDestinationTitle')] | //*[contains(@text, 'Tujuan')]
${SEARCH_INPUT_FIELD}       id=com.lionparcel.services.consumer:id/edt_search
${WEIGHT_INPUT_FIELD}       id=com.lionparcel.services.consumer:id/edt_weight
${CEK_TARIF_SUBMIT_BTN}     xpath=//*[contains(@text, 'Cek Tarif')] | //*[contains(@resource-id, 'btn_cek_tarif')]

# Elements - Result
${RESULT_CARDS_CONTAINER}   id=com.lionparcel.services.consumer:id/rvTariff
${WEIGHT_ERROR_MSG}         xpath=//*[contains(@text, 'Berat paket harus diisi')]


*** Keywords ***
User Opens Lion Parcel App
    [Documentation]    Opens the Lion Parcel mobile application on the emulator
    Open Application    ${APPIUM_SERVER}
    ...                 platformName=${PLATFORM_NAME}
    ...                 deviceName=${DEVICE_NAME}
    ...                 appPackage=${APP_PACKAGE}
    ...                 appActivity=${APP_ACTIVITY}
    ...                 automationName=${AUTOMATION_NAME}
    ...                 noReset=true
    
    # Handle onboarding screen if present
    Run Keyword And Ignore Error    Wait Until Element Is Visible    ${ONBOARDING_SKIP_BTN}    timeout=5s
    Run Keyword And Ignore Error    Click Element    ${ONBOARDING_SKIP_BTN}
    
    # Also try skip by text as fallback
    Run Keyword And Ignore Error    Click Element    xpath=//*[contains(@text, 'Tanpa Akun')]
    
    Wait Until Element Is Visible    ${HOME_BERANDA_TAB}    timeout=15s

User Goes To Cek Ongkir Menu
    [Documentation]    Taps on the "Cek Tarif" (Cek Ongkir) button from the homepage
    ${status} =    Run Keyword And Return Status    Wait Until Element Is Visible    ${HOME_CEK_ONGKIR_BTN}    timeout=5s
    IF    '${status}' == 'True'
        Click Element    ${HOME_CEK_ONGKIR_BTN}
    ELSE
        Click A Point    ${HOME_CEK_ONGKIR_X}    ${HOME_CEK_ONGKIR_Y}
    END
    Wait Until Element Is Visible    ${ORIGIN_INPUT_BTN}    timeout=10s

User Sets Origin Location To "${location}"
    [Documentation]    Inputs the origin location in the Cek Ongkir form
    Wait Until Element Is Visible    ${ORIGIN_INPUT_BTN}    timeout=10s
    Click Element    ${ORIGIN_INPUT_BTN}
    Wait Until Element Is Visible    ${SEARCH_INPUT_FIELD}    timeout=10s
    Input Text    ${SEARCH_INPUT_FIELD}    ${location}
    Sleep    5s
    # Select first result that matches location text
    ${result_locator} =    Set Variable    xpath=//*[contains(@resource-id, 'txt_area_name') or contains(@resource-id, 'txt_location_name')]
    Wait Until Element Is Visible    ${result_locator}    timeout=15s
    Click Element    ${result_locator}

User Sets Destination Location To "${location}"
    [Documentation]    Inputs the destination location in the Cek Ongkir form
    Wait Until Element Is Visible    ${DESTINATION_INPUT_BTN}    timeout=10s
    Click Element    ${DESTINATION_INPUT_BTN}
    Wait Until Element Is Visible    ${SEARCH_INPUT_FIELD}    timeout=10s
    Input Text    ${SEARCH_INPUT_FIELD}    ${location}
    Sleep    5s
    # Select first result that matches location text
    ${result_locator} =    Set Variable    xpath=//*[contains(@resource-id, 'txt_area_name') or contains(@resource-id, 'txt_location_name')]
    Wait Until Element Is Visible    ${result_locator}    timeout=15s
    Click Element    ${result_locator}

Shipping Rates Options Displayed Should Include "${opt1}", "${opt2}", "${opt3}", "${opt4}", "${opt5}"
    [Documentation]    Verifies that all specified package services are displayed
    Wait Until Element Is Visible    ${RESULT_CARDS_CONTAINER}    timeout=20s
    Page Should Contain Text    ${opt1}
    Page Should Contain Text    ${opt2}
    Page Should Contain Text    ${opt3}
    Page Should Contain Text    ${opt4}
    Page Should Contain Text    ${opt5}

User Closes Lion Parcel App
    [Documentation]    Closes the current application session
    Close Application

