# Csoport: 88
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-643_Writer_Chart_Legend_PositionAndSize_AutoFit.html
# Teszt: AOOTest-748_Adjust_chart_Chart_type_XYScatter.html

Feature: Writer Chart Legend Position and Size AutoFit

  Scenario: Adjust legend position and size using Position and Size dialog
    Given a new Text Document is created
    And a chart of any type is created in the document
    When the legend inside the chart is selected
    And the legend is right-clicked
    Then the context menu item 'Position and Size...' is available
    When the 'Position and Size...' item is chosen
    Then the 'Position and Size' dialog is created correctly
    When the selected point in 'Base Point' is changed to the bottom-left one
    And the value inside spin box 'Position Y' is changed to '0' and focus is left from the spin box
    Then the value inside spin box 'Position Y' is changed to 0.62
    When the value inside spin box 'Position X' is changed to '0' and focus is left from the spin box
    Then the value inside spin box 'Position X' is changed to 0.81
    When the selected point in 'Base Point' is changed to the middle-center one
    Then the value inside spin box 'Position Y' is changed to 0.31
    When the value inside spin box 'Position Y' is changed to '100' and focus is left from the spin box
    Then the value inside spin box 'Position Y' is changed to 3.23
    When the value inside spin box 'Position X' is changed to '100' and focus is left from the spin box
    Then the value inside spin box 'Position X' is changed to 5.90
    When the 'Cancel' push button is pressed
    Then the dialog is closed correctly

  Scenario: Adjust chart type to XY Scatter with smooth lines
    Given the application is launched and a spreadsheet document is created with data
    And a range from the data is selected and Insert Chart is clicked
    And the Finish button is clicked so a chart is created on the selected range
    And the chart is double-clicked to enter chart edit mode
    When Layout Chart Type is clicked
    Then the Chart Type dialog pops up
    When 'XY(Scatter)' is checked in the left panel
    Then the XY(Scatter) type is displayed in the right panel
    When one type is selected in the type list
    Then the chart changes to the selected XY(Scatter) type
    When the option 'Smooth lines' is checked and the Properties button is clicked
    Then the Smooth Lines dialog pops up
    When 'Cubic spline' or 'B-Spline' is checked and Resolution and Data points order are adjusted and OK is clicked
    Then the smooth lines properties are saved
    When the option 'Sort by X values' is checked or unchecked
    Then the chart changes to the setting
    When OK is clicked
    And the document is saved and closed then re-opened
    Then the chart setting is not lost
