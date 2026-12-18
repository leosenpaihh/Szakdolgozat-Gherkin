# Csoport: 17
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html
# Teszt: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html

Feature: Data Validity Criteria Testing

  Background:
    Given a new spreadsheet is opened

  Scenario: Validate text length criteria with different inputs
    When user selects a cell range and clicks menu 'Data - Validity' 
    And selects 'Text length' from 'Allow'
    And selects 'Error Alert' tab, checks 'Show error message when invalid values are entered', inputs some messages in 'Error message' 
    And clicks ok
    Then the validity dialog is closed
    When user inputs 15 letters in the range and presses 'Enter'
    Then there should be no message dialog
    When user inputs 10 letters in the range and presses 'Enter'
    Then there should be no message dialog
    When user inputs 9 letters in the range and presses 'Enter'
    Then a stop message dialog appears
    When user presses 'Enter'
    Then the text input is not accepted
    When user inputs a blank space in the range and presses 'Enter'
    Then a stop message dialog appears
    When user presses 'Enter'
    Then the text input is not accepted

Feature: Verify Built-in TOC Styles

  Background:
    Given a sample file is loaded from http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=8

  Scenario: Compare built-in TOC styles with MS Word 2003
    When user checks the TOC in the first page and compares it with that in MS Word 2003 
    Then the TOC in AOO is same with that in MS Word 2003
    And the jump function works well with Ctrl+Click on TOC entry 
    When user updates the TOC
    Then the TOC after update is the same as before update
