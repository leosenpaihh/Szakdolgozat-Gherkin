# Csoport: 30
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-168_PureText-Hidden.html
# Teszt: AOOTest-1834_Column_with_WordArt.html
# Teszt: AOOTest-689_Convert_table_to_text.html

Feature: AOO Test Cases

  Background:
    Given I have an account on apache.org

  Scenario: Test PureText Hidden Text Feature
    Given I open AOO
    When I create a new writer document
    Then it should be created successfully
    When I input some text and set hidden effect for the text
    Then it should be set successfully
    When I save to odt
    And I close and reopen to check the hidden effect
    Then it should be the same with the setting in step 2
    When I save to doc
    And I close and reopen to check the hidden effect
    Then it should be the same with the setting in step 2
    When I close AOO
    Then it should close successfully

  Scenario: Check OOXML (MS Word) Support with Underline Style
    Given I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx in MS Word 2007
    Then I should see the attached screenshot FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg
    When I open it in AOO
    Then it should be opened successfully
    When I check the following character styles in step 1 and step 2
    Then the display in step 2 should be the same with the display in step 1

  Scenario: Convert Table to Text
    Given I create a new Text Document
    And I create a table and input some data in it
    When I select menu Table -> Convert -> Table to Text
    Then the Convert Table to Text dialog should pop up
    When I choose an option for separate text
    And I press OK
    Then it should convert Table to Text successfully
    When I perform Undo/Redo
    Then it should be successful
    And the importance should be manual
