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
    Given I launch the application
    And I create a new spreadsheet document
    And I insert some data for subtotals

  Scenario Outline: Calculate subtotals using different functions
    When I select the cell range that I want to calculate subtotals for
    And I click 'Data-) Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select '<group_by>' in the 'Group by' combo box
    And I select '<subtotal_column>' in the 'Calculate subtotals for' box
    And I select the function '<function>' in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And there is a formula '=SUBTOTAL(<function_code>,...)' shown in the formula bar

  Examples:
    | group_by          | subtotal_column         | function  | function_code |
    | column label 1    | Check box for numbers   | StDevP    | 8             |
    | -none-            | No checked boxes        | None      |                |
    | column label 1    | Check box for numbers   | Sum       | 9             |
    | column label 1    | Check box for numbers   | Product   | 6             |
    | column label 1    | Check box for numbers   | Min       | 5             |
    | column label 1    | Check box for numbers   | Var(sample)| 10            |
    | column label 1    | Check box for numbers   | Max       | 4             |
    | column label 1    | Check box for numbers   | Count     | 2             |
    | column label 1    | Check box for numbers   | Average   | 1             |
