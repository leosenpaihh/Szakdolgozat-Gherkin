# Csoport: 5
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1814_Text_direction.html
# Teszt: AOOTest-690_Convert_text_to_table.html
# Teszt: AOOTest-1770_Border.html
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html

Feature: OOXML Support and Document Manipulation in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Check OOXML (MS Word) support with feature Text direction
    Given I open the sample document "text_direction" from SVN in MS Word 2007
    When I open it in AOO
    Then it can be opened successfully
    And I check the character styles in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer

  Scenario: Convert Text to Table
    Given I create a new Text Document and input some data separated by blank or tab
    When I select these data
    And I choose the menu Table -> Convert -> Text to Table
    Then the Convert Text to Table dialog pops up
    When I choose an option to separate text according to my input and click OK
    Then the Text is converted to Table successfully
    And I perform Undo/Redo
    Then it works successfully

  Scenario: Check OOXML (MS Excel) support with feature border in Cell Style
    Given I open the sample document "MS2007FFCSC_CellStyle_Border.xlsx" from SVN in MS Excel 2007
    When I open it in AOO
    Then it can be opened successfully
    And I check the border attributes in step 1 and step 2
    Then it displays the same between MS Excel and AOO Calc

  Scenario: Sort criteria to sort first by
    Given I launch the application and create a spreadsheet document
    When I input some data and click Data -> Sort in the main menu
    Then the Sort dialog pops up
    When I select an item in the 'Sort by' list and choose 'Ascending' then click OK
    Then I verify data is sorted by the selected item ascending
    When I perform Undo/Redo several times
    Then it works correctly
    When I save and close the document
    And I re-open the document and select the data and click Data -> Sort again
    When I change another item in the 'Sort by' list to 'Descending' and click OK
    Then I verify data is sorted by the selected item descending
