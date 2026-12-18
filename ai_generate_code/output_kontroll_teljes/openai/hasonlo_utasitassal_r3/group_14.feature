# Csoport: 14
# Feltetel: hasonlo_utasitassal_r3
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
    Given the user has launched the application
    And the user has created a new spreadsheet document
    And the user has inserted some data for Subtotals

  Scenario Outline: Calculate subtotals using different functions
    When the user selects the cell range to calculate subtotals
    And clicks 'Data-) Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' shows the first column label as default
    When the user selects "<group_by>" in the 'Group by' combo box
    And the user selects a checkbox for "<calculate_subtotals_for>"
    And the user selects "<function>" in the 'Use function' box
    And clicks 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And there is a formula "=SUBTOTAL(<expected_formula>,...)" shown in the formula bar

  Examples:
    | group_by     | calculate_subtotals_for | function          | expected_formula |
    | '<column1>'  | '<column2>'             | 'StDevP(population)' | 8               |
    | '-none-'     | ''                      | ''                | ''               |
    | '<column1>'  | '<column2>'             | 'Sum'             | 9               |
    | '<column1>'  | '<column2>'             | 'Product'         | 6               |
    | '<column1>'  | '<column2>'             | 'Min'             | 5               |
    | '<column1>'  | '<column2>'             | 'Var(sample)'     | 10              |
    | '<column1>'  | '<column2>'             | 'Max'             | 4               |
    | '<column1>'  | '<column2>'             | 'Count(numbers only)' | 2           |
    | '<column1>'  | '<column2>'             | 'Average'         | 1               |
