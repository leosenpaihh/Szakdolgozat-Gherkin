# Csoport: 117
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1772_Cell_Merge.html
# Teszt: AOOTest-738_Adjust_chart_Chart_type_Bar_3D_Look.html

Feature: OOXML cell merge support and 3D bar chart settings

  Scenario: Check OOXML cell merge support in AOO
    Given a sample document MS2007FFCSC_CellStyle_CellMerge.xlsx from svn
    When the sample document is opened in MS Excel 2007
    And the sample document is opened in AOO
    Then it can be opened successfully
    And the cell merge attributes display the same between MS Excel and AOO Calc

  Scenario: Adjust chart type to Bar 3D and 3D Look settings
    Given the application is launched and a sc document is created
    And data is input into the document
    When a range is selected from the data and Insert Chart is clicked
    And the Finish button is clicked
    And the chart is double-clicked to enter chart edit mode
    And Layout Chart Type is clicked
    Then the Chart Type dialog pops up
    When Bar is checked in the left panel
    Then the Bar type is displayed in the right panel
    When one type is selected in the type list
    Then the chart changes to the selected 3D type
    When the 3D Look is changed to Simple or Realistic
    Then the chart changes to the setting
    When the 3D Look Shape is changed
    Then the chart changes to the setting
    When OK is clicked
    And the document is saved and closed then re-opened
    Then the chart setting is not lost
