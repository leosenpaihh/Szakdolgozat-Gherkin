# Cluster: 14
# AI: OPENAI
# Tesztesetek száma: 9

# Source: AOOTest-362_Data-Subtotals_Function_StDevPpopulation.html
Feature: AOOTest-362_Data-Subtotals_Function_StDevPpopulation

Background: 
  Given the application is launched
  And a new spreadsheet document is created

Scenario: Calculate subtotals using StDevP(population)
  Given data is inserted for subtotals
  When the cell range to calculate subtotals is selected
  And 'Data' -> 'Subtotals' is clicked
  Then the 'Subtotal' dialog appears
  And the current tab page is '1st Group'
  And the combo box 'Group by' uses the first column label as its default value
  When the label of a column containing numbers or characters is selected in the 'Group by' combo box
  And the check box of the column labels to subtotal is selected in the 'Calculate subtotals for' box
  And the function 'StDevP(population)' is selected in the 'Use function' box
  When the 'OK' button is clicked
  Then the subtotal result is displayed in hierarchy according to the 1st group option specified
  When the cell containing the result of subtotal is clicked
  Then a formula =SUBTOTAL(8,...) is shown in the formula bar

# Source: AOOTest-367_Data-Subtotals_No_column_selected_for_Group_by.html
Feature: Subtotals Calculation with No Column Selected for Group By

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And data for subtotals is inserted

  Scenario: Verify subtotal result with no column selected for Group By
    When the cell range for subtotals calculation is selected
    And "Data" is clicked to access subtotals
    Then the "Subtotal" dialog appears
    And the current tab page is "1st Group"
    And the "Group by" combo box defaults to the first column label
    When "-none-" is selected in the "Group by" combo box on each tab page
    And no checkboxes are checked in "Calculate subtotals for" on the "1st Group", "2nd Group", and "3rd Group" tab pages
    And the "OK" button is clicked
    Then there is no subtotal result displayed

# Source: AOOTest-363_Data-Subtotals_Function_Sum.html
Feature: Data Subtotals Function - Sum

  Background:
    Given I launch the application
    And I create a new spreadsheet document
    And I insert the following data for Subtotals:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic  |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |

  Scenario: Calculate subtotals using Sum function
    Given I select the cell range that I want to calculate subtotals for
    When I click 'Data' and then 'Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select a column label in the 'Group by' combo box
    And I select a check box of the column labels which contains numbers that I want to subtotal
    And I select the function 'Sum' in the 'Use function' box
    When I click the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When I click the cell that contains the result of subtotal
    Then there is a formula =SUBTOTAL(9,...) shown in the formula bar

# Source: AOOTest-361_Data-Subtotals_Function_Product.html
Feature: Subtotals Functionality in Spreadsheet Application

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted for subtotals:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |

  Scenario: Calculate subtotals using Product function
    Given I select the cell range that I want to calculate subtotals for
    When I click 'Data' then 'Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select label of a column which contains numbers or characters to group the data in the 'Group by' combo box
    And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Product' in the 'Use function' box
    When I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When I click the cell that contains the result of subtotal
    Then there is a formula =SUBTOTAL(6,...) shown in the formula bar

# Source: AOOTest-360_Data-Subtotals_Function_Min.html
Feature: Data Subtotals Functionality

  Background:
    Given I launch the application
    And I create a new spreadsheet document
    And I insert the following data for subtotals:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic  |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |

  Scenario: Calculate subtotals with Min function
    Given I select the cell range that I want to calculate subtotals for
    When I click 'Data' and then 'Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select a label of a column which contains numbers or characters to group the data in the 'Group by' combo box
    And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Min' in the 'Use function' box
    When I click the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When I click the cell that contains the result of subtotal
    Then there is a formula =SUBTOTAL(5,...) shown in the formula bar

# Source: AOOTest-364_Data-Subtotals_Function_Varsample.html
Feature: Subtotals Functionality in Spreadsheet Application

  Background: 
    Given the application is launched
    And a new spreadsheet document is created

  Scenario: Verify Subtotals functionality with Var(sample)
    When data is inserted for subtotals
    And the cell range to calculate subtotals is selected
    Then the contents in the first row are regarded as column labels
    When "Data" menu is clicked and "Subtotals" is selected
    Then the "Subtotal" dialog appears
    And "1st Group" tab is current
    And the "Group by" combo box uses the first column label as its default value
    When the label of a column containing numbers or characters is selected in the "Group by" combo box
    And the check box for the column labels to subtotal is selected in the "Calculate subtotals for" box
    And the "Var(sample)" function is selected in the "Use function" box
    When the "OK" button is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When the cell that contains the result of subtotal is clicked
    Then the formula "=SUBTOTAL(10,...)" is shown in the formula bar

# Source: AOOTest-359_Data-Subtotals_Function_Max.html
Feature: Data Subtotals Function - Max

  Background:
    Given the application is launched 
    And a new spreadsheet document is created 

  Scenario: Calculate maximum subtotals for data
    Given the following data is inserted:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic  |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |
    When the cell range is selected for calculating subtotals
    And "Data" -> "Subtotals" is clicked
    Then the "Subtotal" dialog appears
    And the "Group by" combo box uses the first column label as its default value
    When the label of a column which contains numbers is selected in the "Group by" combo box
    And the checkbox of the column labels to subtotal is checked in the "Calculate subtotals for" box
    And "Max" is selected in the "Use function" box
    When the "OK" button is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When the cell containing the result of subtotal is clicked
    Then a formula "=SUBTOTAL(4,...)" is shown in the formula bar

# Source: AOOTest-358_Data-Subtotals_Function_Countnumbers_only.html
Feature: Count Numbers Only Subtotals Function

  Background: 
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted for subtotals:
      | Level | Code | No | Team Name  |
      | BS    | 20   | 4  | B Elle     |
      | BS    | 20   | 6  | C Sweet    |
      | BS    | 20   | 2  | A Chcomic  |
      | CS    | 30   | 5  | A Ally     |
      | MS    | 10   | 1  | A Joker    |
      | MS    | 10   | 3  | B Kevin    |

  Scenario: Calculate subtotals using Count(numbers only)
    Given the cell range is selected that contains the data
    When I click 'Data' then 'Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select a column label which contains numbers or characters to group the data from the 'Group by' combo box
    And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Count(numbers only)' in the 'Use function' box
    When I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When I click the cell that contains the result of subtotal
    Then there is a formula =SUBTOTAL(2,...) shown in formula bar

# Source: AOOTest-357_Data-Subtotals_Function_Average.html
Feature: Subtotals Function Average in Spreadsheet Application

Background: 
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted for Subtotals:
        | Level | Code | No | Team Name |
        | BS    | 20   | 4  | B Elle    |
        | BS    | 20   | 6  | C Sweet   |
        | BS    | 20   | 2  | A Chcomic  |
        | CS    | 30   | 5  | A Ally    |
        | MS    | 10   | 1  | A Joker   |
        | MS    | 10   | 3  | B Kevin   |

Scenario: Calculate subtotals using Average function
    Given the cell range to calculate subtotals is selected
    When I click 'Data' and then 'Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select a label of a column which contains numbers or characters to group the data in the 'Group by' combo box
    And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Average' in the 'Use function' box
    When I click the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When I click the cell that contains the result of subtotal
    Then there is a formula =SUBTOTAL(1,...) shown in the formula bar

