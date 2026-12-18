# Cluster: 79
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 79
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-687_Calculating_the_Sum_of_a_Series_of_Table_Cells.html
Feature: Calculating the Sum of a Series of Table Cells

  Scenario: Calculate the sum of a column of numbers in a table
    Given a new text document is open
    When I insert a table with one column and more than one row
    And I type a number in each cell of the column, leaving the last cell empty
    And I place the cursor in the last cell of the column
    And I click the Sum icon on the Table Bar
    Then the Formula Bar appears with the entry "=sum"
    When I click in the first cell of the series and drag to the final cell
    Then the software inserts a formula for calculating the sum of the values in the current column
    When I press Enter or click Apply in the Formula bar
    Then the sum of the values in the current column is entered in the cell

