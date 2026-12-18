# Csoport: 31
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-352_1M_Rows_Data-Subtotals.html
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html

Feature: Subtotal and Chart Creation in Spreadsheet Application

  Background:
    Given the application is launched

  Scenario Outline: Calculating subtotals for a range of cells
    Given input data into a range of cells from row 1048560 to 1048570  
    And the first row of the range is column labels
    When I select the area in the sheet to calculate subtotals for
    And I click 'Data -) Subtotals'
    Then the 'Subtotals' dialog appears
    When I select <group_by> in the 'Group By' box
    And I select the check boxes for <calculate_subtotals> in the 'Calculate subtotals for' box
    And I select <function> in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the group options

    Examples:
      | group_by | calculate_subtotals | function  |
      | Column A | Column B            | Sum       |

  Scenario: Creating a Normal Column chart
    Given I create a SC document
    And I input some data in several columns and rows
    When I select these data and from menu 'Insert-)Chart' and then click 'Finish' button
    Then a default Normal Column chart is created

  Scenario: Changing chart types and options
    When I double click the chart to make sure it is in edit mode
    Then the chart type is changed
    When I change Chart Type from 'Column Stacked' to 'Percent Stacked'
    Then the chart type is changed

    Examples:
      | shape     | expected_result   |
      | Simple    | Simple Box       |
      | Simple    | Simple Cylinder   |
      | Simple    | Simple Cone       |
      | Simple    | Simple Pyramid    |

    When I check '3D Look' and choose 'Simple' select <shape> for 'Shape' option
    Then the chart type is <expected_result>
