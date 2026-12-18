# Csoport: 78
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-349_Sort_Options_Range_contains_column_labels.html
# Teszt: AOOTest-631_Chart_Create_3D.html

Feature: Sort Options Range Contains Column Labels

  Scenario: Sort options range contains column labels
    Given Launch application then create a sc document.
    When Input some data then click Data->Sort in main menu.
    Then Sort dialog pops up.
    When Select an item in 'Sort by' list and choose 'Ascending'.
    Then Verify data is sorted by the selected item ascending.
    When Undo and Redo for several times.
    Then Work correctly.
    When Copy the same data into another sheet.
    And Select the same item in 'Sort by' list with step3 and choose 'Ascending'.
    Then Verify data is sorted by the selected item ascending.
    When Undo and Redo for several times.
    Then Work correctly.
    When Save and close document.
    And Reopen document.
    Then Sort is not lost.

Feature: Chart Create 3D

  Scenario: Create all 3D type chart in Writer
    Given Start Writer document
    When Create all 3D Type chart in Writer. Variable using default.
    And Save the document and open it again
    Then Charts should show up with no change
