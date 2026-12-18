# Csoport: 21
# Feltetel: veletlen_utasitas_nelkul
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

Feature: OOXML Compatibility Testing

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Test Change Font Size Basic Emphasis Animation Effect
    Given I open the sample document "FFCMS2007FFCSD_Animation_20.pptx" in MS PowerPoint 2007
    When I play the presentation by main menu or press F5
    Then I see the animation effect as shown in "FFCMS2007FFCSD_Animation_20.jpg"
    Given I open the same document in AOO
    Then it can be opened successfully
    When I play the presentation by main menu or press F5
    Then it displays the same animation effect as in MS PowerPoint

  Scenario: Test Validity Criteria for Decimal
    Given I create a new spreadsheet document
    When I select a cell range and click menu 'Data -> Validity', and select Criteria tab
    Then I select 'Decimal' from 'Allow'
    When I check 'Show error message when invalid values are entered' under 'Error Alert', input messages, and click OK
    Then the validity dialog is closed
    When I input "0.33333333" in the range and press 'Enter'
    Then there is no message dialog
    When I input "'=1/3'" in the range and press 'Enter'
    Then there is no message dialog
    When I input "0.3" in the range and press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the number I input is not accepted
    When I input "0.333333333" in the range and press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the number I input is not accepted
    When I input letters in the range and press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the letters I input is not accepted

  Scenario: Test Footnotes & Endnotes shape
    Given I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" in MS Word 2007
    When I check the bookmark as a cross reference in steps 1 and 2
    Then the display in step 2 is the same as in step 1
    Given I open the same document in AOO
    Then it can be opened successfully
    When I verify the display of bookmarks
    Then it displays the same between MS Word and AOO Writer

  Scenario: Test Blinds Vertical Direction Effect Entrance Animation Effect
    Given I open the sample document "FFCMS2007FFCSD_Animation_Blinds0020.pptx" in MS PowerPoint 2007
    When I play the presentation by main menu or press F5
    Then I see the animation effect as shown in "FFCMS2007FFCSD_Animation_Blinds0020.avi"
    Given I open the same document in AOO
    Then it can be opened successfully
    When I play the presentation by main menu or press F5
    Then it displays the same animation effect as in MS PowerPoint

  Scenario: Test context menu functionality for Drawing Object
    Given I create a new spreadsheet document, input data and create a chart
    When I add chart titles, grid, and data series
    And I create a drawing object and copy it to the chart in edit mode
    Then the chart is pasted correctly
    When I select the inserted drawing object and right-click
    Then a context menu pops up
    When I select "Text Object Properties"
    Then the text object properties dialog pops up
    When I make changes and click OK
    Then changes are applied to the shape correctly
    When I repeat the previous steps for "Position and Size"
    Then the position and size dialog pops up
    When I make changes and click OK
    Then changes are applied to the shape correctly

  Scenario: Test Data Subtotals with Min Function
    Given I launch the application and create a new spreadsheet document
    And I insert data for subtotals
    When I select the cell range for calculating subtotals
    Then the "Subtotal" dialog appears
    When I select a column to group by and check the required options
    And I select the function "Min"
    Then I click OK
    Then the subtotal result is displayed with the hierarchy specified
    When I click the cell containing the subtotal
    Then there is a formula "=SUBTOTAL(5,...)" shown in the formula bar

  Scenario: Test Outline-Level Formatting in TOC
    Given I start AOO and open the sample file
    Then the sample file is opened successfully
    When I check the TOC on the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then it is saved successfully
    When I close the newly saved DOC file and repeat the check
    Then the same result appears for the new saved DOC file in AOO
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well and matches the original document

  Scenario: Test Case-Sensitive Sort Options
    Given I launch the application and create a new spreadsheet document
    When I input some words with mixed-case letters in one column
    Then the sort dialog pops up
    When I select an item in 'Sort by' list and choose 'Ascending'
    Then the data is sorted ascending and case-sensitively
    When I perform undo and redo several times
    Then it works correctly
    When I save and close the document
    And I reopen the document
    Then the data sort is not lost

  Scenario: Test Underline Style feature in OOXML
    Given I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx" in MS Word 2007
    Then the document opens successfully
    Given I open the same document in AOO
    Then it can be opened successfully
    When I check character styles in both versions
    Then they display the same between MS Word and AOO Writer
