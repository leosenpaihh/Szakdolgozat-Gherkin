# Csoport: 78
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-349_Sort_Options_Range_contains_column_labels.html
# Teszt: AOOTest-631_Chart_Create_3D.html

Feature: Sorting and Chart Creation in Writer

  Background:
    Given the application is launched
    And a new document is created

  Scenario Outline: Verify sorting functionality
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                     | expected_result                               |
      | Input some data then click Data-)Sort in main menu.                                      | Sort dialog pops up.                         |
      | Select an item in 'Sort by' list and choose 'Ascending'.                                  | Verify data is sorted by the selected item ascending. |
      | Undo * Redo for several times.                                                              | Work correctly.                              |
      | Copy the same data into another sheet.                                                    |                                               |
      | Select the same item in 'Sort by' list with step3 and choose 'Ascending'.                 | Verify data is sorted by the selected item ascending. |
      | Undo * Redo for several times.                                                              | Work correctly.                              |
      | Save and close document.                                                                   |                                               |
      | Reopen document.                                                                           | Sort is not lost.                            |

  Scenario: Create all 3D type chart in Writer
    When Start Writer document
    And Create all 3D Type chart in Writer. Variable using default.
    Then Save the document and open it again
    And Charts should show up with no change
