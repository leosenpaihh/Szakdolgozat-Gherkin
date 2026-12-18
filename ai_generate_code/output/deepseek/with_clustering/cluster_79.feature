# Cluster: 79
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 79
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-687_Calculating_the_Sum_of_a_Series_of_Table_Cells.html
Feature: Calculating the Sum of a Series of Table Cells

  Scenario: Calculate the sum of values in a table column
    Given a new Text Document is created
    When the user chooses Insert - Table and inserts a table with one column and more than one row into the text document
    And the user types a number in each cell of the column, but leaves the last cell in the column empty
    And the user places the cursor in the last cell of the column
    And the user clicks the Sum icon on the Table Bar
    Then the Formula Bar appears with the entry '=sum'
    When the user clicks in the first cell of the series to sum up, drags to the final cell, and releases
    Then SW inserts a formula for calculating the sum of the values in the current column
    When the user presses Enter, or clicks Apply in the Formula bar
    Then the sum of the values in the current column is entered in the cell

