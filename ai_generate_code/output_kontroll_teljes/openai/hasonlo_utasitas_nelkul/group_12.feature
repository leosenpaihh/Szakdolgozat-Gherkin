# Csoport: 12
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-728_Chart_ContextMenu_DataSeries.html

Feature: Chart Context Menu Functionality

  Background: 
    Given a new spreadsheet document is opened
    And some data is input and a chart is created
    And chart title, grid, data series, etc. are added

  Scenario: Test context menu can work well when selecting a chart data point
    Given the chart data point is selected
    When the mouse is right-clicked
    Then the context menu should pop up
    And "Format Data Point" should be selected
    Then the Data Point dialog should pop up
    When settings are made in the Data Point dialog and ok is clicked
    Then the settings should be applied to the selected column correctly
    When the steps of selecting the data point and right-clicking are repeated
    And "Create Single Data Label" is selected
    Then the Data Label should be created for the selected data point
    When the previously selected data point is right-clicked again
    Then the context menu should pop up
    And "Format Single Data Label" should be selected
    Then the dialog should pop up
    When changes are made and ok is clicked
    Then the settings should be applied correctly
    When the previous step is repeated
    And "Delete Single Data Label" is selected
    Then the Data Label should be deleted correctly
    When the previous step is repeated
    And "Reset Data Point" is selected
    Then the data point should be reset correctly

  Scenario: Test context menu can work well when selecting a data series
    Given a data series is selected
    When the mouse is right-clicked
    Then the context menu should pop up
    And "Format Data Series" should be selected
    Then the Data Series dialog should pop up
    When settings are made in the Data Series dialog and ok is clicked
    Then the settings should be applied to the selected Data Series correctly
    When one data series in the Legend area is selected
    When the mouse is right-clicked
    Then the context menu should pop up
    And "Format Data Series" should be selected
    Then the Data Series dialog should pop up
    When settings are made in this dialog
    Then the settings should be applied correctly
    When the steps of selecting the data series and right-clicking are repeated
    And "Create Data Labels" is selected
    Then the Data label should be created for the selected data series
    When the previously selected data series is right-clicked again
    Then the context menu should pop up
    And "Delete Data Labels" should be added to the menu
