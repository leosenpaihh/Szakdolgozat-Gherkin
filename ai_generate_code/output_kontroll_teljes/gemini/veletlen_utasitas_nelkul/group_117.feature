# Csoport: 117
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1772_Cell_Merge.html
# Teszt: AOOTest-738_Adjust_chart_Chart_type_Bar_3D_Look.html

Feature: AOOTest-1772 Cell Merge
Scenario: Check OOXML MS Excel support with cell merge in Cell Style
Given I have access to the sample document MS2007FFCSC_CellStyle_CellMerge.xlsx from the SVN repository
When I open the document in MS Excel 2007
And I open the same document in AOO
Then the document opens successfully in AOO
And the cell merge attributes display the same in AOO Calc as they do in MS Excel

Feature: AOOTest-738 Adjust chart Chart type Bar 3D Look
Background:
Given I launch the application and create a spreadsheet document
And I input data including Item, Units, Counts, and Total
And I select the data range
And I insert a chart and click Finish to create it

Scenario: Adjust chart type and 3D look
When I double-click the chart to enter edit mode
And I click Layout and select Chart Type
Then the Chart Type dialog pops up
When I check Bar in the left panel
Then Bar type is displayed in the right panel
When I select a type in the type list
Then the chart changes to the selected 3D type
When I change the 3D Look to Simple or Realistic
Then the chart changes to the setting
When I change the 3D Look Shape
Then the chart changes to the setting
When I click OK
And I save and close the document
And I re-open the document
Then the chart setting is not lost
