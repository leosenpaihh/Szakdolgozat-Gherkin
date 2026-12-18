# Csoport: 28
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-346_Sort_Options_Language.html
# Teszt: AOOTest-351_Support_1024ColumnsSort_Options_Multiple_settings.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html
# Teszt: AOOTest-248_Graphic_Bullet-Export-customized.html
# Teszt: AOOTest-1830_Column_with_shape.html

Feature: Document Sorting and Exporting Tests

  Background: 
    Given the application is launched
    And a spreadsheet document is created

  Scenario Outline: Sorting data in a document
    When <data_input>
    Then <expected_result>

    Examples:
      | data_input                                                                                                         | expected_result                                                  |
      | Input some data, for example, input some Chinese character data.                                                | Sort dialog pops up.                                           |
      | Select an item in 'Sort by' list and choose 'Ascending'.                                                        | Verify data is sorted by the selected item ascending and in Pinyin order.  |
      | Undo * Redo for several times.                                                                                    | Work correctly.                                               |
      | Save and close document.                                                                                          |                                                                |
      | Reopen document.                                                                                                | Verify data sort is not lost.                                 |

  Scenario Outline: Sorting with multiple settings
    When <data_input>
    Then <expected_result>

    Examples:
      | data_input                                                                                                         | expected_result                                                  |
      | Input some data then click Data-)Sort in main menu.                                                              | Sort dialog pops up.                                           |
      | Select an item in 'Sort by' list and choose 'Ascending'.                                                        | Verify data is sorted by the selected item ascending.          |
      | Undo * Redo for several times.                                                                                    | Work correctly.                                               |
      | Save and close document.                                                                                          |                                                                |
      | Reopen document.                                                                                                | Sort is not lost.                                            |

  Scenario: Subtotals calculation without sorting
    When Select the cell range that you want to calculate subtotals for.
    And Click 'Data-) Subtotals'.
    Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' uses the first column label as its default value.
    And In the 'Group by' combo box select a column label which will be used to group the data.
    And In the 'Calculate subtotals for' box, select a check box of the column labels which contains numbers that you want to subtotal.
    And In the 'Use function' box, select the function 'Sum'.
    And Shift to tab page 'Options'.
    Then The tab page 'Options' appears.
    And Uncheck the check box 'pre-sort area according to groups'.
    Then All items below label 'Sort' are disabled.
    When Click 'OK' button.
    Then The subtotal result is displayed correctly. And the data only be grouped, do not be sorted.

  Scenario: Exporting customized graphic bullets to MS Word 2003
    Given the purpose is the symphony document containing graphic bullets can be exported into MS word 2003 correctly.
    When open the sample file in symphony, and check all bullets
    Then can open it and all bullets display correctly.
    When go to page 4, insert some text between two line text which have customized graphic bullets.
    Then bullet will be added automatically beyond this text
    When select some customized graphic bullet and modify it to other format graphic bullet
    Then can modify it successfully
    When select some customized graphic bullet and delete it
    Then can delete successfully
    When undo all previous steps then redo all previous steps
    Then undo/redo ok
    When save the sample file in *.doc type, then reopen it with MS office 2003
    Then can reopen it and all graphic bullets display well.
    When close the sample file, then reopen it with symphony
    Then can reopen it and all graphic bullets display well.

  Scenario: Checking OOXML support with underline style in AOO
    Given the need for apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn in MS Word 2007
    Then It can be opened successfully
    When Open it in AOO
    Then It can be opened successfully
    When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays the same between MS Word and AOO Writer
