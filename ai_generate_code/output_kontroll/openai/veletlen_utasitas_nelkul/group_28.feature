# Csoport: 28
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-346_Sort_Options_Language.html
# Teszt: AOOTest-351_Support_1024ColumnsSort_Options_Multiple_settings.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html
# Teszt: AOOTest-248_Graphic_Bullet-Export-customized.html
# Teszt: AOOTest-1830_Column_with_shape.html

Feature: AOO Test Cases

  Background:
    Given the application is launched

  Scenario: Test Sort Options Language
    When a new sc document is created
    And some data is input, for example, some Chinese character data
    Then the sort dialog pops up
    When an item in 'Sort by' list is selected and 'Ascending' is chosen
    Then verify data is sorted by the selected item ascending and in Pinyin order
    When Undo * Redo for several times
    Then it works correctly
    When the document is saved and closed
    And the document is reopened
    Then verify data sort is not lost

  Scenario: Support 1024 Columns Sort Options Multiple Settings
    When a new sc document is created
    And some data is input and Data->Sort is clicked in the main menu
    Then the sort dialog pops up
    When an item in 'Sort by' list is selected and 'Ascending' is chosen
    Then verify data is sorted by the selected item ascending
    When Undo * Redo for several times
    Then it works correctly
    When the document is saved and closed
    And the document is reopened
    Then sort is not lost

  Scenario: Data Subtotals Options Sort Do Not Sort
    When a new spreadsheet document is created
    And some data is inserted for subtotals
    Then select the cell range that you want to calculate subtotals for
    When 'Data->Subtotals' is clicked
    Then the 'Subtotal' dialog appears with the current tab page as '1st Group'
    When a column label is selected in the 'Group by' combo box
    And a check box of the column labels which contains numbers is selected in 'Calculate subtotals for'
    And the function 'Sum' is selected in 'Use function' box
    And the tab page 'Options' is shifted to
    Then the tab page 'Options' appears
    When the check box 'pre-sort area according to groups' is unchecked
    Then all items below label 'Sort' are disabled
    When the 'OK' button is clicked
    Then the subtotal result is displayed correctly and the data is grouped, not sorted

  Scenario: Graphic Bullet Export Customized
    When the sample file is opened in Symphony and all bullets are checked
    Then it can be opened and all bullets display correctly
    When text is inserted between two lines of text which have customized graphic bullets on page 4
    Then the bullet will be added automatically beyond this text
    When some customized graphic bullet is selected and modified to another format graphic bullet
    Then it can be modified successfully
    When some customized graphic bullet is selected and deleted
    Then it can be deleted successfully
    When all previous steps are undone and then redone
    Then undo/redo is successful
    When the sample file is saved in *.doc type and then reopened with MS Office 2003
    Then it can be reopened and all graphic bullets display well
    When the sample file is closed and then reopened with Symphony
    Then it can be reopened and all graphic bullets display well

  Scenario: Column with Shape
    When the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened from SVN in MS Word 2007
    Then it is opened successfully
    When it is opened in AOO
    Then it is opened successfully
    When the following character styles are checked to see if the display is the same
    Then it displays the same between MS Word and AOO Writer
