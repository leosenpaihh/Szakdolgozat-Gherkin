# Csoport: 19
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-748_Adjust_chart_Chart_type_XYScatter.html
# Teszt: AOOTest-376_Support_1024ColumnsData-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html

Feature: Chart Type Adjustment and Subtotal Creation

  Background:
    Given the application is launched and a spreadsheet document is created
    And the following data is input:
      | Item         | Units | Counts | Total    |
      | Binders      | 3.00  | 38     | 114.00   |
      | Desk         | 5.00  | 47     | 235.00   |
      | PEN          | 8.00  | 34     | 272.00   |
      | Pen Sets     | 12.00 | 15     | 180.00   |
      | Pencils      | 1.00  | 55     | 55.00    |

  Scenario: Adjust chart to XY(Scatter) type
    When a range from the data is selected and Insert-)Chart is clicked
    And the Finish button is clicked
    And the chart is double-clicked to enter edit mode
    Then Layout-)Chart Type is clicked
    And the Chart Type dialog pops up
    And 'XY(Scatter)' is checked in the left panel
    Then XY(Scatter) type is displayed in the right panel
    And one type in the type list is selected
    Then the chart changes to the selected XY(Scatter) type
    And the 'Smooth lines' option is checked and Properties is clicked
    Then Smooth Lines dialog pops up
    And 'Cubic spline' or 'B-Spline' is checked and Resolution and Data points order are adjusted
    And OK is clicked
    Then smooth lines properties are saved
    And 'Sort by X values' option is checked or unchecked
    Then the chart changes to the setting
    And OK is clicked
    And the document is saved and closed
    When the document is reopened
    Then the chart setting is not lost

  Scenario: Create subtotals with page breaks
    Given a range of cells between Column 1000 and Column 1024 is selected
    And the first row of the range contains column labels
    When Data-)Subtotals is clicked
    Then the Subtotals dialog appears
    And the column for grouping is selected in the 'Group By' box
    And check boxes are selected for the columns containing values to subtotal
    And the function to calculate subtotals is selected in the 'Use function' box
    And the Option tab is clicked and 'Page break between groups' is checked
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the group options
    And a blue page break line is inserted after each group of subtotaled data
    And there is no page break between each last subtotaled data of current level and its upper level

  Scenario: Insert and edit Table of Contents (TOC)
    Given a text document is created with 3 paragraphs styled as Heading 1-3
    When Insert-)Indexes and Tables-)Indexes and Tables-)Background tab is selected
    Then Indexes and Tables dialog pops up
    And a color is selected and OK is clicked
    Then TOC is inserted
    When the TOC is edited and Background tab is selected with a different color
    And OK is clicked
    Then the changes are successful
