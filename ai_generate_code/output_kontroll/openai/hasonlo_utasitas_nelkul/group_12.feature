# Csoport: 12
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-728_Chart_ContextMenu_DataSeries.html

Feature: Chart Context Menu Functionality

  Background:
    Given a new document is created
    And data is inputted to create a chart
    And chart title, grid, and data series are added

  Scenario: Test context menu functionality for a chart data point
    When the chart data point is selected
    Then the chart point should be selected correctly
    When the right mouse button is clicked
    Then a context menu should pop up
    And if the chart is not 3D type, the 3D view should not display
    When "Format Data Point" is selected
    Then the Data Point dialog should pop up
    When settings are made in the Data Point dialog and "OK" is clicked
    Then the settings should be applied to the selected column correctly
    When steps 3 and 4 are repeated
    When "Create Single Data Label" is selected
    Then a data label should be created for the selected data point
    When the previously selected data point is selected again and the right mouse button is clicked
    Then the context menu should display the options
    When "Format Single Data Label" is selected
    Then the corresponding dialog should pop up
    When changes are made and "OK" is clicked
    Then the settings should be applied correctly
    When step 9 is repeated
    When "Delete Single Data Label" is selected
    Then the data label should be deleted correctly
    When step 9 is repeated
    When "Reset Data Point" is selected
    Then the data point should be reset correctly

  Scenario: Test context menu functionality for a data series
    When a data series is selected
    Then the chart area should be selected correctly
    When the right mouse button is clicked
    Then a context menu should pop up
    And if the chart is not 3D type, the 3D view should not display
    When "Format Data Series" is selected
    Then the Data Series dialog should pop up
    When settings are made on this dialog and "OK" is clicked
    Then the settings should be applied to the selected Data Series correctly
    When one data series in the Legend area is selected
    Then it should be selected as shown in the picture
    When the right mouse button is clicked
    Then the context menu should pop up
    When "Format Data Series" is selected
    Then the Data Series dialog should pop up
    When settings are made on this dialog
    Then the settings should be applied correctly
    When steps 3 and 4 are repeated
    When "Create Data Labels" is selected
    Then a data label should be created for the selected data series
    When the previously selected data series is selected again and the right mouse button is clicked
    Then the menu should pop up with "Delete Data Labels" included
