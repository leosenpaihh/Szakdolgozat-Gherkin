# Csoport: 14
# Feltetel: hasonlo_utasitas_nelkul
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
    Given I have launched the application
    And I have created a new spreadsheet document
    And I have inserted data for subtotal calculation

  Scenario Outline: Calculate subtotals with different functions
    When I select the cell range for subtotals
    And I click Data followed by Subtotals
    And I group the data by a selected column
    And I select the column to calculate subtotals for
    And I select the "<function>" in the Use function box
    And I click the OK button
    Then the subtotal result is displayed in hierarchy
    And the formula bar shows "<formula>" for the subtotal cell

    Examples:
      | function             | formula           |
      | StDevP(population)   | =SUBTOTAL(8,...)  |
      | Sum                  | =SUBTOTAL(9,...)  |
      | Product              | =SUBTOTAL(6,...)  |
      | Min                  | =SUBTOTAL(5,...)  |
      | Var(sample)          | =SUBTOTAL(10,...) |
      | Max                  | =SUBTOTAL(4,...)  |
      | Count(numbers only)  | =SUBTOTAL(2,...)  |
      | Average              | =SUBTOTAL(1,...)  |

  Scenario: Verify subtotal calculation with no column selected
    When I select the cell range for subtotals
    And I click Data followed by Subtotals
    And I select -none- in the Group by combo box on each tab page
    And I ensure no check box is selected in the Calculate subtotals for box
    And I click the OK button
    Then there is no subtotal result displayed
