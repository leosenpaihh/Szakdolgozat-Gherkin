# Csoport: 78
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-349_Sort_Options_Range_contains_column_labels.html
# Teszt: AOOTest-631_Chart_Create_3D.html

Feature: Sort Options Range and Chart Creation

  Background:
    Given the application is launched
    And a new document is created

  Scenario: Sorting data by ascending order
    When I input some data
    And I click on Data->Sort in the main menu
    Then the sort dialog should pop up
    When I select an item in the 'Sort by' list and choose 'Ascending'
    Then the data should be sorted by the selected item in ascending order
    When I undo and redo several times
    Then it should work correctly
    When I copy the same data into another sheet
    When I select the same item in the 'Sort by' list and choose 'Ascending' again
    Then the data should be sorted by the selected item in ascending order
    When I undo and redo several times
    Then it should work correctly
    When I save and close the document
    And I reopen the document
    Then the sort should not be lost

  Scenario: Creating a 3D chart in Writer
    When I start a Writer document
    And I create all 3D type charts in Writer using default variables
    When I save the document and open it again
    Then the charts should show up with no changes
