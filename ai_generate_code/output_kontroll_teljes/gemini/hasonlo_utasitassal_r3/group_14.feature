# Csoport: 14
# Feltetel: hasonlo_utasitassal_r3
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

Feature: Data Subtotals functionality

  Background:
    Given I launch the spreadsheet application
    And I create a new spreadsheet document
    And I insert data for Subtotals

  Scenario Outline: Calculate subtotals with specific functions
    When I select the cell range for subtotals
    And I click "Data" then "Subtotals"
    Then the "Subtotal" dialog should appear with "1st Group" tab active
    When I select "<group_by_column>" in the "Group by" combo box
    And I select the column labels to subtotal in "Calculate subtotals for"
    And I select the function "<function_name>" in the "Use function" box
    And I click "OK"
    Then the subtotal result is displayed in hierarchy
    And the cell formula should contain "<formula_code>"

    Examples:
      | function_name          | formula_code | group_by_column |
      | StDevP(population)     | SUBTOTAL(8,  | First Column    |
      | Sum                    | SUBTOTAL(9,  | Data Column     |
      | Product                | SUBTOTAL(6,  | Data Column     |
      | Min                    | SUBTOTAL(5,  | Data Column     |
      | Var(sample)            | SUBTOTAL(10, | Data Column     |
      | Max                    | SUBTOTAL(4,  | Data Column     |
      | Count(numbers only)    | SUBTOTAL(2,  | Data Column     |
      | Average                | SUBTOTAL(1,  | Data Column     |

  Scenario: Verify no subtotal result when no column is selected for Group by
    When I select the cell range for subtotals
    And I click "Data" then "Subtotals"
    Then the "Subtotal" dialog should appear
    When I select "-none-" in the "Group by" combo box on each tab
    And I ensure no check boxes are selected for "1st Group", "2nd Group", and "3rd Group"
    And I click "OK"
    Then there is no subtotal result displayed
