# Cluster: 79
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 79
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-687_Calculating_the_Sum_of_a_Series_of_Table_Cells.html
Feature: Calculate the Sum of a Series of Table Cells

  Background:
    Given a text document is open

  Scenario: User calculates the sum of values in a column
    When the user chooses Insert - Table and inserts a table with one column and more than one row
    And the user types a number in each cell of the column and leaves the last cell in the column empty
    And the user places the cursor in the last cell of the column
    And the user clicks the Sum icon on the Table Bar
    Then the Formula Bar appears with the entry '=sum'
    When the user clicks in the first cell of the series they want to sum up, drags to the final cell, and releases
    Then SW inserts a formula for calculating the sum of the values in the current column
    When the user presses Enter or clicks Apply in the Formula bar
    Then the sum of the values in the current column is entered in the cell

