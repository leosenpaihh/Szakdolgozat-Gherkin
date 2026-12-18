# Cluster: 92
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Drag and move data from row/column header bar

  Background:
    Given the application is launched
    And a sc document is created
    And data is input into cells

  Scenario: AOOTest-255 Chart updated correctly after dragging and moving rows and columns
    When the data is selected and a chart is created
    Then the chart is created correctly
    When some rows or columns are dragged and moved into the data range
    Then the selected rows or columns are moved to the position correctly
    When some rows or columns in the data range are dragged and moved to another position inside the data range
    Then the selected rows or columns are moved to the position correctly
    When some rows or columns in the data range are dragged and moved to another position outside the data range
    Then the selected rows or columns are moved to the position correctly

  Scenario: AOOTest-257 Conditional formatting not lost after dragging and moving rows and columns
    Given Layout Style List is clicked and some styles are created
    Then all customized styles are created
    When the data is selected and Layout Cell Formatting Conditions is clicked with different styles applied according to different conditions
    Then conditional formatting works correctly
    When several rows or columns with the format are dragged and moved to the position inside the range which is applied the conditional formatting
    Then the selected rows or columns are moved to the position correctly
    When several rows or columns with the format are dragged and moved to the position outside the range which is applied the conditional formatting
    Then the selected rows or columns are moved to the position correctly

  Scenario: AOOTest-260 Pivot table not affected after dragging and moving rows and columns
    Given the data is selected and a Pivot table is created
    Then Pivot table works correctly
    When several rows or columns are dragged and moved to the position inside Pivot table
    Then the selected rows or columns are moved to the position correctly
    When the Pivot table is refreshed
    Then the Pivot table is refreshed and not affected by the rows or columns
    When several rows or columns are dragged and moved to the data
    Then the selected rows or columns are moved to the position correctly
    When the Pivot table is refreshed
    Then the Pivot table is refreshed and is updated with new inserted data