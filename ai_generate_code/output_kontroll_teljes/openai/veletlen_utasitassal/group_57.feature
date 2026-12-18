# Csoport: 57
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-73_TOCSettings-TOCCrossPage.html
# Teszt: AOOTest-1811_Font_style.html
# Teszt: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal_00069.html

Feature: TOC and Font Style Validation

  Background:
    Given I have the sample file downloaded locally 

  Scenario: Verify TOC cross page can be loaded and exported
    When I start AOO and open the sample file
    Then the sample file was opened successfully
    When I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then it saves successfully
    When I close the newly saved DOC file and repeat the previous checks for the new saved DOC file
    Then I get the same result as the corresponding steps 
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well and is the same as the original doc file
    When I open the original sample file in AOO Writer
    Then the sample file was opened successfully
    When I save it as ODT format and close it
    When I reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

  Scenario: Check OOXML Font style support in AOO
    Given I have access to an apache.org account
    When I open the sample document from svn in MS Word 2007
    Then I can open it successfully
    When I open it in AOO
    Then it can be opened successfully
    When I check the character styles in both step 1 and step 2
    Then it displays the same between MS Word and AOO Writer

  Scenario Outline: Validate Whole Numbers criteria
    When I create a new spreadsheet and select a cell range and click menu 'Data - Validity', select Criteria tab
    Then I can select 'Whole Numbers' from 'Allow'
    When I select 'Error Alert' tab, check 'Show error message when invalid values are entered', input some messages in 'Error message', click ok
    Then the validity dialog is closed
    When I input <value> in the range and press 'Enter'
    Then <expected_result>

    Examples:
      | value  | expected_result                            |
      | 99     | No message dialog                          |
      | 100    | No message dialog                          |
      | 101    | A stop message dialog appears              |
      | 45.5   | A stop message dialog appears              |
      | letters | A stop message dialog appears             |
