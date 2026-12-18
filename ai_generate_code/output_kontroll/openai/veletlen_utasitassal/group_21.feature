# Csoport: 21
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1771_Animation-Emphasis-Basic-Change_Font_Size_Effect.html
# Teszt: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
# Teszt: AOOTest-1971_Footnotes_Endnotes_shape.html
# Teszt: AOOTest-1938_Animation-Extrance-Blinds_Vertical_Direction_Effect.html
# Teszt: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html
# Teszt: AOOTest-360_Data-Subtotals_Function_Min.html
# Teszt: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
# Teszt: AOOTest-340_Sort_Options_Case_sensitive.html
# Teszt: AOOTest-1828_Column_maxValue.html

Feature: Test OOXML features and functionality in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML support with <feature>
    Given I open the sample document <document> in <application>
    When I play it by main menu (or press F5)
    Then I see the animation effect as shown in <screenshot>
    And I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between <application> and AOO Impress

    Examples:
      | feature                                  | document                                                    | application               | screenshot                                                |
      | Change Font Size Basic Emphasis Animation Effect | FFCMS2007FFCSD_Animation_20.pptx                          | MS PowerPoint 2007       | FFCMS2007FFCSD_Animation_20.jpg                          |
      | Blinds Vertical Direction Effect Extrance Animation Effect | FFCMS2007FFCSD_Animation_Blinds0020.pptx                | MS PowerPoint 2007       | FFCMS2007FFCSD_Animation_Blinds0020.avi                  |
      | Footnotes & Endnotes (shape)            | MS2007FFCSW_CrossReference_Bookmark0000.docx             | MS Word 2007             | MS2007FFCSW_CrossReference_Bookmark0000.jpg              |
      | Underline style                          | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx   | MS Word 2007             | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg    |

  Scenario: Check Data Validity Decimal equal 00061
    Given I create a spreadsheet document
    When I select a cell range and click menu 'Data - Validity', select Criteria tab
    And I select 'Decimal' from 'Allow'
    And I select 'Error Alert' tab, check 'Show error message when invalid values are entered', input some messages in 'Error message' and click OK
    Then the validity dialog is closed
    When I input 0.33333333 in the range and press 'Enter'
    Then no message dialog appears
    When I input '=1/3' in the range and press 'Enter'
    Then no message dialog appears
    When I input 0.3 in the range and press 'Enter'
    Then a stop message dialog appears
    And I press 'Enter'
    Then the number I input is not accepted
    When I input 0.333333333 in the range and press 'Enter'
    Then a stop message dialog appears
    And I press 'Enter'
    Then the number I input is not accepted
    When I input letters in the range and press 'Enter'
    Then a stop message dialog appears
    And I press 'Enter'
    Then the letters I input are not accepted

  Scenario: Check Chart Context Menu Drawing Object
    Given I create a document and input some data to create a chart
    And I add chart title, grid, data series etc
    And I create a drawing object, copy this drawing object to chart in chart edit mode
    Then the chart is pasted correctly
    When I select the inserted drawing object and right-click
    Then a context menu pops up
    When I select Text Object Properties
    Then the text object properties pop up
    When I make some changes and click OK
    Then changes are applied to the shape correctly
    When I repeat the step to select Position and Size
    Then position and size dialog pops up
    When I make some changes and click OK
    Then changes are applied to the shape correctly

  Scenario: Check Data Subtotals Function Min
    Given I launch the application and create a new spreadsheet document
    And I insert some data for Subtotals
    When I select the cell range that I want to calculate subtotals for
    And I click 'Data - Subtotals'
    Then the 'Subtotal' dialog appears
    When I select the label of a column in 'Group by' combo box
    And I select a checkbox of the column labels to subtotal
    And I select the function 'Min'
    And I click the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When I click the cell that contains the result of subtotal
    Then there is a formula =SUBTOTAL(5,...) shown in the formula bar

  Scenario: Check TOC Mark Text Outline Level Formatting
    Given I start AOO and open the sample file
    Then the sample file was opened successfully
    When I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then I save as successfully
    When I close the new saved DOC file and repeat the process for the new saved DOC file in AOO
    Then the same result is obtained
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well, same as original doc file in MS Word 2003
    When I open the original sample file in AOO Writer
    Then the sample file was opened successfully
    When I save it as ODT format, close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

  Scenario: Check Sort Options Case Sensitive
    Given I launch the application and create an SC document
    When I input some words with upper-case and lower-case first letters
    Then the sort dialog pops up
    When I select an item in 'Sort by' list and choose 'Ascending'
    Then verify data is sorted by the selected item ascending and case sensitively
    When I undo and redo several times
    Then it works correctly
    When I save and close the document
    And I reopen the document
    Then verify data sort is not lost
