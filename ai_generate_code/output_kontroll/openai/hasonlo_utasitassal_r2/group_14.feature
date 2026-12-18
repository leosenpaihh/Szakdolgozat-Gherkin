# Csoport: 14
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-362_Data-Subtotals_Function_StDevPpopulation.html
# Teszt: AOOTest-367_Data-Subtotals_No_column_selected_for_Group_by.html
# Teszt: AOOTest-363_Data-Subtotals_Function_Sum.html
# Teszt: AOOTest-361_Data-Subtotals_Function_Product.html
# Teszt: AOOTest-360_Data-Subtotals_Function_Min.html
# Teszt: AOOTest-364_Data-Subtotals_Function_Varsample.html
# Teszt: AOOTest-359_Data-Subtotals_Function_Max.html
# Teszt: AOOTest-358_Data-Subtotals_Function_Countnumbers_only.html
# Teszt: AOOTest-357_Data-Subtotals_Function_Average.html

Feature: Data Subtotals Functionality

  Background:
    Given I launch the application
    And I create a new spreadsheet document
    And I insert some data for Subtotals

  Scenario Outline: Calculate subtotals with different functions
    When I select the cell range to calculate subtotals
    And I click 'Data- Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    And I select "<group_by>" in the 'Group by' combo box
    And I select a check box of "<subtotal_column>" in the 'Calculate subtotals for' box
    And I select the function "<function>" in the 'Use function' box
    And I click the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And the cell that contains the result of subtotal shows the formula "=SUBTOTAL(<formula_code>,...)"

    Examples:
      | group_by       | subtotal_column    | function               | formula_code |
      | ColumnLabel    | ColumnLabel        | StDevP(population)     | 8            |
      | -none-         | no checkbox checked | None                   |              |
      | ColumnLabel    | ColumnLabel        | Sum                    | 9            |
      | ColumnLabel    | ColumnLabel        | Product                | 6            |
      | ColumnLabel    | ColumnLabel        | Min                    | 5            |
      | ColumnLabel    | ColumnLabel        | Var(sample)            | 10           |
      | ColumnLabel    | ColumnLabel        | Max                    | 4            |
      | ColumnLabel    | ColumnLabel        | Count(numbers only)    | 2            |
      | ColumnLabel    | ColumnLabel        | Average                | 1            |
