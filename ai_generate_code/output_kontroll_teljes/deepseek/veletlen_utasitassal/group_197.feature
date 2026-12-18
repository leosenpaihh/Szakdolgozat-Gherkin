# Csoport: 197
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-357_Data-Subtotals_Function_Average.html
# Teszt: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html
# Teszt: AOOTest-1813_Text_background_color.html

Feature: Spreadsheet Subtotals, Sorting, and Text Background Color

  Scenario: Calculate subtotals using Average function
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted:
      | Level Code | No. | Team Name |
      | BS 20      | 4   | B Elle    |
      | BS 20      | 6   | C Sweet   |
      | BS 20      | 2   | A Chcomic |
      | CS 30      | 5   | A Ally    |
      | MS 10      | 1   | A Joker   |
      | MS 10      | 3   | B Kevin   |
    When the cell range for subtotals is selected
    And "Data -> Subtotals" is clicked
    Then the "Subtotal" dialog appears
    And the current tab page is "1st Group"
    And the "Group by" combo box uses the first column label as its default value
    When a column label containing numbers or characters is selected in the "Group by" combo box
    And a column label is checked in the "Calculate subtotals for" box
    And "Average" is selected in the "Use function" box
    And the "OK" button is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When the cell containing the subtotal result is clicked
    Then a formula =SUBTOTAL(1,...) is shown in the formula bar

  Scenario: Multiple sort without data overlap
    Given the application is launched and a spreadsheet document is created
    And data is input into the document
    When focus is set in the data range and "Data -> Sort" is clicked
    Then the Sort dialog pops up
    When an item is selected in the "Sort by" list and Ascending is chosen
    Then the data is sorted according to the setting
    When Undo and Redo are performed several times
    Then they work correctly
    When another data is input into the same sheet
    And focus is set in data2 and "Data -> Sort" is clicked
    Then the Sort dialog pops up
    When an item is selected in the "Sort by" list and Ascending is chosen
    Then the data is sorted according to the setting
    When Undo and Redo are performed several times
    Then they work correctly
    When the Sort dialog is opened and its setting is checked
    Then the latter created sort parameter overwrites the prior sort parameter
    When the document is saved and closed
    And the document is reopened
    Then the sort result and parameter are not lost

  Scenario: Text background color OOXML support
    Given the sample document FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx is opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    When the character styles from the MS Word display are checked against the AOO Writer display
    Then it displays the same between MS Word and AOO Writer
