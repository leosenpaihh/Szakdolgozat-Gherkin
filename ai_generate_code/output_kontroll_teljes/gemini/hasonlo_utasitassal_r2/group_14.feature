# Csoport: 14
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-362_Data-Subtotals_Function_StDevPpopulation.html
# Teszt: AOOTest-367_Data-Subtotals_No_column_selected_for_Group_by.html
# Teszt: AOOTest-363_Data-Subtotals_Function_Sum.html
# Teszt: AOOTest-361_Data-Subtotals_Function_Product.html
# Teszt: AOOTest-360_Data-Subtotals_Function_Min.html
# Teszt: AOOTest-364_Data-Subtotals_Function_Varsample.html
# Teszt: AOOTest-359_Data-Subtotals_Function_Max.html
# Teszt: AOOTest-358_Data-Subtotals_Function_Countnumbers_only.html
# Teszt: AOOTest-357_Data-Subtotals_Function_Average.html

Feature: Spreadsheet Data Subtotals functionality

  Background:
    Given I launch the application
    And I create a new spreadsheet document
    And I insert data for Subtotals

  Scenario Outline: Verify subtotal calculation functions
    When I select the cell range for calculation
    And I click "Data > Subtotals"
    And I select "<column_label>" in the "Group by" combo box
    And I select a check box in the "Calculate subtotals for" box
    And I select the function "<function_name>" in the "Use function" box
    And I click "OK"
    Then the subtotal result is displayed in hierarchy
    And the formula bar displays "<expected_formula>"

    Examples:
      | function_name          | column_label | expected_formula |
      | StDevP(population)     | Col1         | =SUBTOTAL(8,...) |
      | Sum                    | Col1         | =SUBTOTAL(9,...) |
      | Product                | Col1         | =SUBTOTAL(6,...) |
      | Min                    | Col1         | =SUBTOTAL(5,...) |
      | Var(sample)            | Col1         | =SUBTOTAL(10,...) |
      | Max                    | Col1         | =SUBTOTAL(4,...) |
      | Count(numbers only)    | Col1         | =SUBTOTAL(2,...) |
      | Average                | Col1         | =SUBTOTAL(1,...) |

  Scenario: Verify subtotals with no column selected for group by
    When I select the cell range for calculation
    And I click "Data > Subtotals"
    And I select "-none-" in the "Group by" combo box on all tab pages
    And I make sure no check box is selected in "Calculate subtotals for"
    And I click "OK"
    Then there is no subtotal result displayed
