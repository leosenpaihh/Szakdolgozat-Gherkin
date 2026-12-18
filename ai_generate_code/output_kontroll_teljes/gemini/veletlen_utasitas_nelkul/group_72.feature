# Csoport: 72
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-726_Chart_ContextMenu_Data_Lable.html
# Teszt: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html

Feature: Chart Context Menu and Spreadsheet Number Formatting

  Scenario: Test context menu can work well when select Legend
    Given a new spreadsheet document is created
    And a chart is created with title, grid, and data series enabled
    When I select a data series and right click
    Then a context menu should pop up
    When I select Create data label
    Then a data label is created successfully
    When I select a data label and right click
    And I select Format Data Labels
    Then the Data Labels dialog should appear
    When I make changes and click OK
    Then the Data Labels for the selected data series should be updated
    When I right click the data label and select Chart Type
    Then the Chart Type dialog should appear
    When I change the chart type and click OK
    Then the chart type should be updated correctly

  Scenario: Verify spreadsheet custom number format codes and colors
    Given a new spreadsheet is created
    When I enter a decimal into a cell and select it
    And I open the Format Cells dialog and activate the Numbers tab
    Then the Category should be General by default and the Format code field disabled
    When I change the category
    Then the category changes and the default format code is displayed
    When I enter a customized format code including color into the Format code field
    Then the preview should update properly
    When I click the Add button
    Then the new format is added to the format list
    When I click OK
    Then the new format is applied to the cell
    When I apply a customized format via the dialog
    Then the specific format should be properly applied
    When I perform multiple undo and redo actions
    Then the undo and redo should perform properly
    And the customized format codes should not be removed
    When I save and close the file
    And I open the file
    Then the file should be saved and restored properly
