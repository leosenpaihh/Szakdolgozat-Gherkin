# Csoport: 117
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1772_Cell_Merge.html
# Teszt: AOOTest-738_Adjust_chart_Chart_type_Bar_3D_Look.html

Feature: Apache OpenOffice Feature Compatibility and Chart Manipulation

  @AOOTest-1772
  Scenario: Check OOXML(MS Excel) support for cell merge
    Given I have an apache.org account
    And I have downloaded the sample document MS2007FFCSC_CellStyle_CellMerge.xlsx
    When I open the document in MS Excel 2007
    And I open the same document in AOO Calc
    Then the cell merge attributes should display the same in AOO Calc as they do in MS Excel 2007

  @AOOTest-738
  Scenario Outline: Adjust chart type and 3D look
    Given I launch the application and create a spreadsheet document
    And I input data including Items, Units, Counts, and Totals
    And I insert a chart based on the selected range
    When I enter chart edit mode
    And I navigate to Layout then Chart Type
    And I select Bar in the left panel
    And I select <Type> from the type list
    And I change the 3D Look to <Look>
    And I change the 3D Look Shape to <Shape>
    And I click OK
    And I save and close the document
    And I re-open the document
    Then the chart settings should be preserved

    Examples:
      | Type | Look | Shape |
      | Bar  | Simple | Cylinder |
      | Bar  | Realistic | Cone |
