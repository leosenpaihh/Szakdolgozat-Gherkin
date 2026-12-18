# Csoport: 19
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-748_Adjust_chart_Chart_type_XYScatter.html
# Teszt: AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html

Feature: Chart and Table Functionality Testing

  Background:
    Given I launch the application and create a document
    And I input the following data:
      | Item       | Units | Counts | Total    |
      | Binders    | 3.00  | 38     | 114.00   |
      | Desk       | 5.00  | 47     | 235.00   |
      | PEN        | 8.00  | 34     | 272.00   |
      | Pen Sets   | 12.00 | 15     | 180.00   |
      | Pencils    | 1.00  | 55     | 55.00    |

  Scenario Outline: XY Scatter Chart Type Adjustment
    When I select the range from the data and click Insert -> Chart
    And I click the Finish button
    Then a chart is created on the selected range
    When I double-click the chart
    Then I should see the Layout -> Chart Type dialog pop up
    And I check 'XY(Scatter)' in the left panel
    Then XY(Scatter) type is displayed in the right panel
    When I select one type in the type list
    Then the chart changes to the selected XY(Scatter) type
    When I check the option 'Smooth lines' then click button Properties
    Then Smooth Lines dialog pops up
    When I check 'Cubic spline' or 'B-Spline' and adjust Resolution and Data points order then click OK
    Then smooth lines properties are saved
    When I check or uncheck the option 'Sort by X values'
    Then the chart changes to the setting
    When I click OK
    Then I save and close the document and then re-open it
    Then the chart setting is not lost

  Scenario: Spreadsheet Document Creation with Subtotals
    Given I create a spreadsheet document
    When I input data into a range of cells between Column 1000 and Column 1024
    And I select the area in the sheet that I want to calculate subtotals for
    And I click 'Data -> Subtotals'
    Then the 'Subtotals' dialog appears
    When I select the column that I want to add the subtotals to in the 'Group By' box
    And I select the check boxes for the columns containing the values that I want to subtotal
    And I select the function that I want to use to calculate the subtotals
    And I click 'Option' tab page and select 'Page break between groups' check box
    And I click 'OK'
    Then the subtotal result is displayed in hierarchy according to the group options and a blue page break line is inserted after each group of subtotaled data

  Scenario: Table of Contents Background Color Change
    Given I create a new Text Document and input 3 paragraphs with Heading 1-3 style applied
    When I select menu Insert -> Indexes and Tables -> Indexes and Tables -> Background tab
    Then the Indexes and Tables dialog pops up
    When I select a color and click OK
    Then TOC is inserted
    When I edit the TOC and select Background tab, then select another color and click OK
    Then the changes are successfully applied
