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

  Scenario Outline: Calculate subtotals using different functions
    When I select the cell range to calculate subtotals
    And I click 'Data' > 'Subtotals'
    And I select '<group_by>' in the 'Group by' combo box
    And I select '<subtotal_column>' in the 'Calculate subtotals for' box
    And I select the function '<function>' in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And I click the cell that contains the result of subtotal
    Then there is a formula '=SUBTOTAL(<formula_number>,...)' shown in the formula bar

  Examples:
    | group_by          | subtotal_column | function             | formula_number |
    | first column label| column label    | StDevP(population)   | 8              |
    | -none-            | none            | none                 | none           |
    | column label      | column label    | Sum                  | 9              |
    | column label      | column label    | Product              | 6              |
    | column label      | column label    | Min                  | 5              |
    | column label      | column label    | Var(sample)          | 10             |
    | column label      | column label    | Max                  | 4              |
    | column label      | column label    | Count(numbers only)  | 2              |
    | column label      | column label    | Average              | 1              |
