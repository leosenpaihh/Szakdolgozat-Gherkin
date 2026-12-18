# Cluster: 169
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-684_AutoFit_-_Row.html
Feature: AutoFit Row Height

  Scenario: Optimal Row Height and Distribute Rows Equally
    Given a new Text Document is created
    When a table is created and some data is input in cells with different string lengths
    And the row height is changed
    And the menu Table->AutoFit->Optimal Row Height is selected
    Then the row height is adjusted to match the contents of the cell
    When Undo/Redo is performed
    Then it is successfully done
    When some rows height is changed and then they are selected
    And the menu Table->AutoFit->Distribute Rows Equally is selected
    Then the height of the selected rows is adjusted to match the height of the tallest row in the selection

# Source: AOOTest-682_AutoFit_-_Column.html
Feature: AutoFit Column Width

Scenario: AutoFit Optimal Column Width and Distribute Columns Evenly
  Given New a Text Document
  And Create a table, input some data in cells, make sure the string length is different
  When Change column width, select menu Table->AutoFit->Optimal Column Width
  Then The column width is adjusted to match the contents of the cell
  When Undo/Redo
  Then Successfully
  When Change some column width and then select them
  And Select menu Table->AutoFit->Distribute Columns Evenly
  Then Adjusts the width of the selected columns to match the width of the widest column in the selection. The total width of the table can not exceed the width of the page
  And Manual
  And Importance:

