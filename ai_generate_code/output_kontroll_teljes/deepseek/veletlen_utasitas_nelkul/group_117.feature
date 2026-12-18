# Csoport: 117
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1772_Cell_Merge.html
# Teszt: AOOTest-738_Adjust_chart_Chart_type_Bar_3D_Look.html

Feature: Cell merge and chart type settings

Scenario: Check OOXML support with cell merge in Cell Style
Given a sample document MS2007FFCSC_CellStyle_CellMerge.xlsx is opened in MS Excel 2007
When the document is opened in AOO
Then it can be opened successfully
And the cell merge attributes display the same in AOO Calc as in MS Excel

Scenario: Adjust chart Chart type Bar 3D Look
Given the application is launched and a sc document is created with data
And a range is selected and a chart is inserted and finished
When the chart is double-clicked to enter chart edit mode
And Layout > Chart Type is clicked
Then the Chart Type dialog pops up
When Bar is checked in the left panel
Then Bar type is displayed in the right panel
When one type is selected in the type list
Then the chart changes to the selected 3D type
When the 3D Look is changed to Simple or Realistic
Then the chart changes to the setting
When the 3D Look Shape is changed
Then the chart changes to the setting
When OK is clicked and the document is saved, closed, and re-opened
Then the chart setting is not lost
