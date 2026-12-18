# Csoport: 12
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-728_Chart_ContextMenu_DataSeries.html

Feature: Chart Context Menu

Scenario: Context menu works when a chart data point is selected
Given a new spreadsheet document with data and a chart is created
And chart title, grid, and data series are enabled
When the user selects a chart data point
Then the chart point is selected correctly
When the user right clicks the mouse
Then the context menu is displayed
When the user selects Format Data Point
Then the Data Point dialog is displayed
When the user makes settings on the Data Point dialog and clicks OK
Then the settings are applied to the selected column correctly
When the user repeats selecting the data point and right clicking
And selects Create Single Data Label
Then a Data Label is created for the selected data point
When the user selects the same data point again and right clicks
Then the context menu is displayed with the single data label option checked
When the user selects Format Single Data Label
Then the format dialog is displayed
When the user makes changes and clicks OK
Then the settings are applied correctly
When the user repeats right clicking the data point
And selects Delete Single Data Label
Then the Data Label is deleted correctly
When the user repeats right clicking the data point
And selects Reset Data Point
Then the data point is reset correctly

Scenario: Context menu works when a data series is selected
Given a new spreadsheet document with data and a chart is created
And chart title, grid, and data series are enabled
When the user selects a data series
Then the chart area is selected correctly
When the user right clicks the mouse
Then the context menu is displayed
When the user selects Format Data Series
Then the Data Series dialog is displayed
When the user makes settings on the dialog and clicks OK
Then the settings are applied to the selected data series correctly
When the user selects one data series in the Legend area
Then the data series is selected
When the user right clicks the mouse
Then the context menu is displayed
When the user selects Format Data Series
Then the Data Series dialog is displayed
When the user makes settings on the dialog
Then the settings are applied correctly
When the user repeats selecting the data series and right clicking
And selects Create Data Labels
Then Data Labels are created for the selected data series
When the user selects the same data series again and right clicks
Then the context menu displays Delete Data Labels
