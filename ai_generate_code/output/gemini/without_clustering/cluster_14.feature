# Cluster: 14
# AI: GEMINI
# Tesztesetek száma: 9

# Source: AOOTest-362_Data-Subtotals_Function_StDevPpopulation.html
Feature: Data Subtotals Function StDevP population

  Scenario: Calculate subtotal using StDevP function
    Given I launch the application
    And I create a new spreadsheet document
    And I insert data for Subtotals
    When I select the cell range for subtotals
    And I click Data then Subtotals
    Then the Subtotal dialog appears with the 1st Group tab selected
    And the Group by combo box defaults to the first column label
    When I select a column label in the Group by combo box
    And I select a column label in the Calculate subtotals for box
    And I select the function StDevP population in the Use function box
    And I click the OK button
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When I click the cell that contains the subtotal result
    Then the formula SUBTOTAl(8,...) is shown in the formula bar

# Source: AOOTest-367_Data-Subtotals_No_column_selected_for_Group_by.html
Feature: Data Subtotals with no column selected for Group by

Scenario: Verify no subtotal result is displayed when no group or calculation column is selected
Given the application is launched
And a new spreadsheet document is created
And data for Subtotals is inserted
When the cell range is selected
And the 'Data' menu is opened and 'Subtotals' is selected
Then the 'Subtotal' dialog appears with the '1st Group' tab page active
And the 'Group by' combo box defaults to the first column label
When the 'Group by' combo box is set to '-none-' on all tab pages
And no check boxes are checked in the 'Calculate subtotals for' box on all tab pages
And the 'OK' button is clicked
Then there is no subtotal result displayed

# Source: AOOTest-363_Data-Subtotals_Function_Sum.html
Feature: Data Subtotals Function Sum

Scenario: Calculate subtotals using the Sum function
Given I launch the application
And I create a new spreadsheet document
And I insert the following data for Subtotals:
| Level | Code | No. | Team | Name |
| BS | 20 | 4 | B | Elle |
| BS | 20 | 6 | C | Sweet |
| BS | 20 | 2 | A | Chcomic |
| CS | 30 | 5 | A | Ally |
| MS | 10 | 1 | A | Joker |
| MS | 10 | 3 | B | Kevin |
When I select the cell range to calculate subtotals
And I click Data then Subtotals
Then the Subtotal dialog appears with the 1st Group tab selected
And the Group by combo box defaults to the first column label
When I select a column label in the Group by combo box
And I select the check box for the column labels containing numbers in the Calculate subtotals for box
And I select the function Sum in the Use function box
And I click the OK button
Then the subtotal result is displayed in hierarchy according to the 1st group option
When I click the cell containing the subtotal result
Then the formula bar shows a formula starting with =SUBTOTAL(9,...)

# Source: AOOTest-361_Data-Subtotals_Function_Product.html
Feature: Data Subtotals Function Product

  Background:
    Given I launch the application
    And I create a new spreadsheet document
    And I insert the following data into the spreadsheet:
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B         |
      | BS    | 20   | 6   | C         |
      | BS    | 20   | 2   | A         |
      | CS    | 30   | 5   | A         |
      | MS    | 10   | 1   | A         |
      | MS    | 10   | 3   | B         |

  Scenario: Calculate subtotal using Product function
    Given I select the cell range containing the data
    When I click "Data" then "Subtotals"
    Then the "Subtotal" dialog appears
    And the current tab page is "1st Group"
    And the "Group by" combo box defaults to the first column label
    When I select a column label in the "Group by" combo box
    And I select the check boxes for the columns to subtotal in the "Calculate subtotals for" box
    And I select "Product" in the "Use function" box
    And I click the "OK" button
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When I click the cell that contains the result of the subtotal
    Then the formula bar shows a formula starting with "=SUBTOTAL(6,"

# Source: AOOTest-360_Data-Subtotals_Function_Min.html
Feature: Data Subtotals Function Min

Background:
Given the application is launched
And a new spreadsheet document is created
And the following data is inserted into the spreadsheet:
| Level | Code | No. | Team | Name |
| BS | 20 | 4 | B | Elle |
| BS | 20 | 6 | C | Sweet |
| BS | 20 | 2 | A | Chcomic |
| CS | 30 | 5 | A | Ally |
| MS | 10 | 1 | A | Joker |
| MS | 10 | 3 | B | Kevin |

Scenario: Calculate Subtotals using Min function
Given the cell range containing the data is selected
When the user navigates to Data and selects Subtotals
Then the Subtotal dialog appears
And the current tab page is 1st Group
And the Group by combo box defaults to the first column label
When the user selects a column in the Group by combo box
And the user selects the column labels to subtotal in the Calculate subtotals for box
And the user selects Min in the Use function box
And the user clicks the OK button
Then the subtotal result is displayed in hierarchy according to the 1st group option
When the user clicks on the cell containing the subtotal result
Then the formula =SUBTOTAL(5,...) is shown in the formula bar

# Source: AOOTest-364_Data-Subtotals_Function_Varsample.html
Feature: Data Subtotals - Var(sample) function

Scenario: Verify Subtotal calculation using Var(sample) function
Given I have launched the application
And I have created a new spreadsheet document
And I have inserted data for subtotals
When I select the cell range for subtotals
And I click on Data then Subtotals
Then the Subtotal dialog appears
And the current tab page is 1st Group
And the Group by combo box defaults to the first column label
When I select a column label in the Group by combo box
And I select a check box in the Calculate subtotals for box
And I select Var(sample) in the Use function box
And I click the OK button
Then the subtotal result is displayed in hierarchy according to the 1st group option
When I click the cell that contains the subtotal result
Then the formula bar displays =SUBTOTAL(10,...)

# Source: AOOTest-359_Data-Subtotals_Function_Max.html
Feature: Data Subtotals Function Max

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted into the spreadsheet:
      | Level | Code | No. | Team | Name    |
      | BS    | 20   | 4   | B    | Elle    |
      | BS    | 20   | 6   | C    | Sweet   |
      | BS    | 20   | 2   | A    | Chcomic |
      | CS    | 30   | 5   | A    | Ally    |
      | MS    | 10   | 1   | A    | Joker   |
      | MS    | 10   | 3   | B    | Kevin   |

  Scenario: Calculate subtotal using Max function
    Given I select the cell range to calculate subtotals for
    When I click "Data" then "Subtotals"
    Then the "Subtotal" dialog appears with the "1st Group" tab active
    And the "Group by" combo box defaults to the first column label
    When I select a column label in the "Group by" combo box
    And I select the check box for the column in "Calculate subtotals for"
    And I select "Max" in the "Use function" box
    And I click the "OK" button
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When I click the cell containing the subtotal result
    Then the formula bar shows "=SUBTOTAL(4,...)"

# Source: AOOTest-358_Data-Subtotals_Function_Countnumbers_only.html
Feature: Data Subtotals Count numbers only function

Background:
Given I have launched the application
And I have created a new spreadsheet document
And I have inserted the following data into the spreadsheet:
| Level | Code | No. | Team | Name |
| BS | 20 | 4 | B | Elle |
| BS | 20 | 6 | C | Sweet |
| BS | 20 | 2 | A | Chcomic |
| CS | 30 | 5 | A | Ally |
| MS | 10 | 1 | A | Joker |
| MS | 10 | 3 | B | Kevin |

Scenario: Calculate subtotals using Count numbers only function
Given I select the cell range containing the data
When I click on Data then Subtotals
Then the Subtotal dialog appears
And the current tab page is 1st Group
And the Group by combo box uses the first column label as its default
When I select a column label in the Group by combo box
And I select a check box in the Calculate subtotals for box
And I select the function Count numbers only in the Use function box
And I click the OK button
Then the subtotal result is displayed in hierarchy
When I click the cell that contains the result of the subtotal
Then the formula bar shows a formula starting with =SUBTOTAL(2,...)

# Source: AOOTest-357_Data-Subtotals_Function_Average.html
Feature: Calculate subtotals using Average function

Background:
Given I have launched the application
And I have created a new spreadsheet document
And I have inserted the following data:
| Level | Code | No. | Team Name |
| BS | 20 | 4 | B Elle |
| BS | 20 | 6 | C Sweet |
| BS | 20 | 2 | A Chcomic |
| CS | 30 | 5 | A Ally |
| MS | 10 | 1 | A Joker |
| MS | 10 | 3 | B Kevin |

Scenario: Calculate subtotal average
Given I select the cell range that I want to calculate subtotals for
When I click Data then Subtotals
Then the Subtotal dialog appears
And the current tab page is 1st Group
And the Group by combo box uses the first column label as its default value
When I select a label in the Group by combo box
And I select a check box in the Calculate subtotals for box
And I select the function Average in the Use function box
And I click the OK button
Then the subtotal result is displayed in hierarchy according to the 1st group option
When I click the cell that contains the result of subtotal
Then the formula bar shows =SUBTOTAL(1,...)

