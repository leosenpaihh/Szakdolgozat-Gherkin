# Csoport: 197
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-357_Data-Subtotals_Function_Average.html
# Teszt: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html
# Teszt: AOOTest-1813_Text_background_color.html

Feature: Data Subtotals Function Average

  Background:
    Given Launch application
    And Create a new spreadsheet document
    And Insert data for Subtotals with the following reference:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |

  Scenario: Calculate Subtotals using Average function
    Given Select the cell range that you want to calculate subtotals for
    When Click 'Data -> Subtotals'
    Then The 'Subtotal' dialog appears
    And The current tab page is '1st Group'
    And The combo box 'Group by' uses the first column label as its default value
    When In the 'Group by' combo box select label of a column which contains numbers or characters to group the data
    When In the 'Calculate subtotals for' box, select a check box of the column labels that you want to subtotal
    When In the 'Use function' box, select the function 'Average'
    When Click 'OK' button
    Then The subtotal result is displayed in hierarchy according to the 1st group option specified
    When Click the cell that contains the result of subtotal
    Then There is a formula =SUBTOTAL(1,...) shown in formula bar

Feature: Sort Options Multiple sort no data overlap

  Background:
    Given Launch application then create a spreadsheet document
    And Input some data into document

  Scenario: Sort data without overlapping
    Given Set focus in this data range and click 'Data -> Sort'
    Then Sort dialog pops up
    When Select an item in 'Sort by' list then choose Ascending
    Then Verify data is sorted according to the setting
    When Undo * Redo for several times
    Then Work correctly
    Given Input another data into same sheet
    Given Set focus in data2 and click 'Data -> Sort'
    Then Sort dialog pops up
    When Select an item in 'Sort by' list then choose Ascending
    Then Verify data is sorted according to the setting
    When Undo * Redo for several times
    Then Work correctly
    When Open Sort dialog and check its setting
    Then Verify the latter created sort parameter overwrites the prior sort parameter
    When Save * close document
    When Reopen document
    Then Sort result and parameter are not lost

Feature: Text Background Color

  Background:
    Given Open the sample document FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx from svn
    And Open it in AOO

  Scenario: Check background color support
    Then It can be opened successfully
    When Check the following character styles in step 1 and step 2
    Then It displays same between MS Word and AOO Writer
