# Csoport: 197
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-357_Data-Subtotals_Function_Average.html
# Teszt: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html
# Teszt: AOOTest-1813_Text_background_color.html

Feature: Subtotals Function Average
  Scenario: Calculate subtotals using Average function
    Given I launch the application
    And I create a new spreadsheet document
    And I insert data for Subtotals with the following values:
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
    And the combo box Group by uses the first column label as its default value
    When I select the label of a column which contains numbers or characters to group the data in the Group by combo box
    And I select a check box of the column labels that I want to subtotal in the Calculate subtotals for box
    And I select the function Average in the Use function box
    And I click OK
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When I click the cell that contains the result of subtotal
    Then there is a formula =SUBTOTAL(1,...) shown in formula bar

Feature: Sort Options Multiple sort no data overlap
  Scenario: Multiple sort operations without data overlap
    Given I launch the application and create a spreadsheet document
    And I input some data into the document
    When I set focus in this data range and click Data - Sort
    Then the Sort dialog pops up
    When I select an item in the Sort by list and choose Ascending
    Then the data is sorted according to the setting
    When I undo and redo for several times
    Then it works correctly
    When I input another data into the same sheet
    And I set focus in data2 and click Data - Sort
    Then the Sort dialog pops up
    When I select an item in the Sort by list and choose Ascending
    Then the data is sorted according to the setting
    When I undo and redo for several times
    Then it works correctly
    When I open the Sort dialog and check its setting
    Then the latter created sort parameter overwrites the prior sort parameter
    When I save and close the document
    And I reopen the document
    Then the sort result and parameter are not lost

@OOXML @MSWord
Feature: Text background color
  Scenario: Check OOXML MS Word support with feature Background color in Text in AOO
    Given I open the sample document FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx from svn in MS Word 2007
    When I open it in AOO
    Then it can be opened successfully
    When I check the character styles from step 1 and step 2
    Then it displays the same between MS Word and AOO Writer
