# Csoport: 117
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1772_Cell_Merge.html
# Teszt: AOOTest-738_Adjust_chart_Chart_type_Bar_3D_Look.html

Feature: Check OOXML (MS Excel) support with cell merge in Cell Style

  Background:
    Given I have an apache.org account to get a sample document

  Scenario: Verify cell merge attributes between MS Excel and AOO Calc
    When I open the sample document MS2007FFCSC_CellStyle_CellMerge.xlsx from svn in MS Excel 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it displays the same between MS Excel and AOO Calc

Feature: Adjust chart type to Bar 3D Look

  Scenario: Create and adjust a chart in the application
    Given I launch the application and create a spreadsheet document with data
    When I select a range from the data then click Insert -> Chart
    And I click Finish button to create a chart on the selected range
    When I double-click the chart to enter chart edit mode
    Then the Chart Type dialog pops up
    When I check 'Bar' in the left panel
    Then Bar type is displayed in the right panel
    When I select one type in the type list
    Then the chart changes to the selected 3D type
    When I change the 3D Look to Simple or Realistic
    Then the chart changes to the setting
    When I change the 3D Look Shape
    Then the chart changes to the setting
    When I click OK
    And I save and close the document then re-open it
    Then the chart setting is not lost
