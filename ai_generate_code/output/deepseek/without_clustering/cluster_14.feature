# Cluster: 14
# AI: DEEPSEEK
# Tesztesetek száma: 9

# Source: AOOTest-362_Data-Subtotals_Function_StDevPpopulation.html
Feature: Data Subtotals Function StDevP Population

Background:
Given the application is launched
And a new spreadsheet document is created
And data for Subtotals is inserted using the reference data

Scenario: Calculate subtotals using StDevP population function
Given the cell range that you want to calculate subtotals for is selected
When 'Data - Subtotals' is clicked
Then the 'Subtotal' dialog appears
And the current tab page is '1st Group'
And the combo box 'Group by' uses the first column label as its default value
When the label of a column which contains numbers or characters is selected in the 'Group by' combo box
And a check box of the column labels that you want to subtotal is selected in the 'Calculate subtotals for' box
And the function 'StDevP(population)' is selected in the 'Use function' box
And the 'OK' button is clicked
Then the subtotal result is displayed in hierarchy according to the 1st group option specified
When the cell that contains the result of subtotal is clicked
Then a formula =SUBTOTAL(8,...) is shown in the formula bar

# Source: AOOTest-367_Data-Subtotals_No_column_selected_for_Group_by.html
Feature: Subtotals with no column selected for Group by

  Scenario: No subtotal result displayed when Group by is set to none and no subtotal columns selected
    Given the application is launched
    And a new spreadsheet document is created
    And data for subtotals is inserted
    When the cell range that you want to calculate subtotals for is selected
    And "Data - Subtotals" is clicked
    Then the "Subtotal" dialog appears
    And the current tab page is "1st Group"
    And the combo box "Group by" uses the first column label as its default value
    When "-none-" is selected in the "Group by" combo box on each tab page
    And no check box is checked in the "Calculate subtotals for" box on "1st Group", "2nd Group", and "3rd Group" tab pages
    And the "OK" button is clicked
    Then there is no subtotal result displayed

# Source: AOOTest-363_Data-Subtotals_Function_Sum.html
Feature: Data Subtotals Function Sum

Scenario: Calculate subtotals using the Sum function
Given the application is launched
And a new spreadsheet document is created
And the following data is inserted for Subtotals:
  | Level Code | No. | Team Name |
  | BS         | 20  | 4 B Elle  |
  | BS         | 20  | 6 C Sweet |
  | BS         | 20  | 2 A Chcomic |
  | CS         | 30  | 5 A Ally  |
  | MS         | 10  | 1 A Joker |
  | MS         | 10  | 3 B Kevin |
When the cell range that you want to calculate subtotals for is selected
And 'Data - Subtotals' is clicked
Then the 'Subtotal' dialog appears
And the current tab page is '1st Group'
And the combo box 'Group by' uses the first column label as its default value
When a column label which will be used to group the data is selected in the 'Group by' combo box
And a check box of the column labels which contains numbers that you want to subtotal is selected in the 'Calculate subtotals for' box
And the function 'Sum' is selected in the 'Use function' box
And the 'OK' button is clicked
Then the subtotal result is displayed in hierarchy according to the 1st group option specified
When the cell that contains the result of subtotal is clicked
Then there is a formula =SUBTOTAL(9,...) shown in formula bar

# Source: AOOTest-361_Data-Subtotals_Function_Product.html
Feature: Data Subtotals Function Product

Scenario: Calculate subtotals using Product function
Given the application is launched
And a new spreadsheet document is created
And the following data is inserted for Subtotals:
| Level Code | No. | Team Name |
| BS         | 20  | B Elle    |
| BS         | 20  | C Sweet   |
| BS         | 20  | A Chcomic |
| CS         | 30  | A Ally    |
| MS         | 10  | A Joker   |
| MS         | 10  | B Kevin   |
When the cell range that you want to calculate subtotals for is selected
And 'Data - Subtotals' is clicked
Then the 'Subtotal' dialog appears
And the current tab page is '1st Group'
And the combo box 'Group by' uses the first column label as its default value
When the label of a column which contains numbers or characters to group the data is selected in the 'Group by' combo box
And a check box of the column labels that you want to subtotal is selected in the 'Calculate subtotals for' box
And the function 'Product' is selected in the 'Use function' box
And the 'OK' button is clicked
Then the subtotal result is displayed in hierarchy according to the 1st group option specified
When the cell that contains the result of subtotal is clicked
Then there is a formula =SUBTOTAL(6,...) shown in formula bar

# Source: AOOTest-360_Data-Subtotals_Function_Min.html
Feature: Data Subtotals Function Min

Scenario: Calculate subtotals using Min function
Given I launch the application
And I create a new spreadsheet document
And I insert the following data for Subtotals:
  | Level Code | No. | Team Name |
  | BS         | 20  | 4 B Elle  |
  | BS         | 20  | 6 C Sweet |
  | BS         | 20  | 2 A Chcomic |
  | CS         | 30  | 5 A Ally  |
  | MS         | 10  | 1 A Joker |
  | MS         | 10  | 3 B Kevin |
When I select the cell range that I want to calculate subtotals for
And I click Data - Subtotals
Then the Subtotal dialog appears
And the current tab page is 1st Group
And the combo box Group by uses the first column label as its default value
When I select the label of a column which contains numbers or characters to group the data in the Group by combo box
And I select a check box of the column labels that I want to subtotal in the Calculate subtotals for box
And I select the function Min in the Use function box
And I click OK button
Then the subtotal result is displayed in hierarchy according to the 1st group option specified
When I click the cell that contains the result of subtotal
Then there is a formula =SUBTOTAL(5,...) shown in formula bar

# Source: AOOTest-364_Data-Subtotals_Function_Varsample.html
Feature: Data Subtotals Function Varsample

Scenario: Calculate subtotals using Var(sample) function
  Given the application is launched
  When I create a new spreadsheet document
  And I insert data for subtotals using the reference data
  And I select the cell range that I want to calculate subtotals for
  And I click 'Data - Subtotals'
  Then the 'Subtotal' dialog appears
  And the current tab page is '1st Group'
  And the combo box 'Group by' uses the first column label as its default value
  When I select the label of a column containing numbers or characters in the 'Group by' combo box to group the data
  And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
  And I select the function 'Var(sample)' in the 'Use function' box
  And I click 'OK' button
  Then the subtotal result is displayed in hierarchy according to the 1st group option specified
  When I click the cell that contains the result of subtotal
  Then there is a formula =SUBTOTAL(10,...) shown in formula bar

# Source: AOOTest-359_Data-Subtotals_Function_Max.html
Feature: Data Subtotals Function Max

Scenario: Calculate subtotals using the Max function
Given the application is launched
And a new spreadsheet document is created
And the following data is inserted for Subtotals
| Level | Code | No. | Team Name |
| BS | 20 | 4 | B Elle |
| BS | 20 | 6 | C Sweet |
| BS | 20 | 2 | A Chcomic |
| CS | 30 | 5 | A Ally |
| MS | 10 | 1 | A Joker |
| MS | 10 | 3 | B Kevin |
When the cell range that you want to calculate subtotals for is selected so that the contents in the first row are regarded as column labels
And Data > Subtotals is clicked
Then the Subtotal dialog appears
And the current tab page is 1st Group
And the Group by combo box uses the first column label as its default value
When the label of a column which contains numbers or characters to group the data is selected in the Group by combo box
And a check box of the column labels that you want to subtotal is selected in the Calculate subtotals for box
And the function Max is selected in the Use function box
And the OK button is clicked
Then the subtotal result is displayed in hierarchy according to the 1st group option specified
When the cell that contains the result of subtotal is clicked
Then there is a formula =SUBTOTAL(4,...) shown in formula bar

# Source: AOOTest-358_Data-Subtotals_Function_Countnumbers_only.html
Feature: Data Subtotals Function Count numbers only

Scenario: Calculate subtotals using Count(numbers only) function
Given I launch the application
And I create a new spreadsheet document
And I insert the following data for Subtotals:
  | Level | Code | No. | Team Name |
  | BS    | 20   | 4   | B Elle    |
  | BS    | 20   | 6   | C Sweet   |
  | BS    | 20   | 2   | A Chcomic |
  | CS    | 30   | 5   | A Ally    |
  | MS    | 10   | 1   | A Joker   |
  | MS    | 10   | 3   | B Kevin   |
When I select the cell range that I want to calculate subtotals for
Then the contents in the first row will be regarded as column labels
When I click 'Data - Subtotals'
Then the 'Subtotal' dialog appears
And the current tab page is '1st Group'
And the combo box 'Group by' uses the first column label as its default value
When I select a column label which contains numbers or characters to group the data in the 'Group by' combo box
And I select a check box of the column labels that I want to subtotal in the 'Calculate subtotals for' box
And I select the function 'Count(numbers only)' in the 'Use function' box
And I click 'OK' button
Then the subtotal result is displayed in hierarchy according to the 1st group option specified
When I click the cell that contains the result of subtotal
Then there is a formula =SUBTOTAL(2,...) shown in formula bar

# Source: AOOTest-357_Data-Subtotals_Function_Average.html
Feature: Data Subtotals Function Average

Scenario: Calculate subtotals using Average function
Given I launch the application
And I create a new spreadsheet document
And I insert the following data for Subtotals:
| Level | Code | No. | Team Name |
| BS    | 20   | 4   | B Elle    |
| BS    | 20   | 6   | C Sweet   |
| BS    | 20   | 2   | A Chcomic |
| CS    | 30   | 5   | A Ally    |
| MS    | 10   | 1   | A Joker   |
| MS    | 10   | 3   | B Kevin   |
When I select the cell range that I want to calculate subtotals for
And I click Data - Subtotals
Then the Subtotal dialog appears
And the current tab page is 1st Group
And the Group by combo box uses the first column label as its default value
When I select the label of a column which contains numbers or characters to group the data in the Group by combo box
And I select the check box of the column labels that I want to subtotal in the Calculate subtotals for box
And I select the function Average in the Use function box
And I click OK button
Then the subtotal result is displayed in hierarchy according to the 1st group option specified
When I click the cell that contains the result of subtotal
Then there is a formula =SUBTOTAL(1,...) shown in formula bar

