# Csoport: 14
# Feltetel: hasonlo_utasitas_nelkul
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
    Given the application is launched
    And a new spreadsheet document is created
    And data for subtotals is inserted

  Scenario: Calculate StDevP(population) for subtotals
    Given the cell range is selected for subtotals
    When I click 'Data) Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select a label of a column which contains numbers or characters to group the data in the 'Group by' combo box
    And I select the check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'StDevP(population)' in the 'Use function' box
    When I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And there is a formula =SUBTOTAL(8,...) shown in the formula bar

  Scenario: No column selected for Group by
    Given the cell range is selected for subtotals
    When I click 'Data) Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select '-none-' in the 'Group by' combo box on each tab page
    And I ensure no check box is checked in the 'Calculate subtotals for' box across all groups
    When I click 'OK' button
    Then there is no subtotal result displayed

  Scenario: Calculate Sum for subtotals
    Given the cell range is selected for subtotals
    When I click 'Data) Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select a column label which will be used to group the data in the 'Group by' combo box
    And I select a check box of the column labels which contains numbers that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Sum' in the 'Use function' box
    When I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And there is a formula =SUBTOTAL(9,...) shown in the formula bar

  Scenario: Calculate Product for subtotals
    Given the cell range is selected for subtotals
    When I click 'Data) Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select label of a column which contains numbers or characters to group the data in the 'Group by' combo box
    And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Product' in the 'Use function' box
    When I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And there is a formula =SUBTOTAL(6,...) shown in the formula bar

  Scenario: Calculate Min for subtotals
    Given the cell range is selected for subtotals
    When I click 'Data) Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select label of a column which contains numbers or characters to group the data in the 'Group by' combo box
    And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Min' in the 'Use function' box
    When I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And there is a formula =SUBTOTAL(5,...) shown in the formula bar

  Scenario: Calculate Var(sample) for subtotals
    Given the cell range is selected for subtotals
    When I click 'Data) Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select label of a column which contains numbers or characters to group the data in the 'Group by' combo box
    And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Var(sample)' in the 'Use function' box
    When I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And there is a formula =SUBTOTAL(10,...) shown in the formula bar

  Scenario: Calculate Max for subtotals
    Given the cell range is selected for subtotals
    When I click 'Data) Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select label of a column which contains numbers or characters to group the data in the 'Group by' combo box
    And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Max' in the 'Use function' box
    When I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And there is a formula =SUBTOTAL(4,...) shown in the formula bar

  Scenario: Calculate Count(numbers only) for subtotals
    Given the cell range is selected for subtotals
    When I click 'Data) Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select a column label which contains numbers or characters to group the data in the 'Group by' combo box
    And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Count(numbers only)' in the 'Use function' box
    When I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And there is a formula =SUBTOTAL(2,...) shown in the formula bar

  Scenario: Calculate Average for subtotals
    Given the cell range is selected for subtotals
    When I click 'Data) Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select label of a column which contains numbers or characters to group the data in the 'Group by' combo box
    And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Average' in the 'Use function' box
    When I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And there is a formula =SUBTOTAL(1,...) shown in the formula bar
