# Csoport: 21
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1830_Column_with_shape.html
# Teszt: AOOTest-1967_Footnotes_Endnotes_NumberFormat.html
# Teszt: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders.html
# Teszt: AOOTest-715_Extend_Fill_Direction_Left.html
# Teszt: AOOTest-177_PureText-StrikeThrough.html
# Teszt: AOOTest-633_Chart_Create_Stack_Smooth.html
# Teszt: AOOTest-2025_User_Variable_Input_Field-Selection_of_Input_Fields.html
# Teszt: AOOTest-88_TOC-CustomerFile.html
# Teszt: AOOTest-622_AutoText_-_Edit_autotext_entry_in_an_embedded_window.html

Feature: OOXML and Formatting Support in AOO

  Background:
    Given I have an Apache.org account to access sample documents

  Scenario Outline: Check OOXML support in AOO
    When I open the sample document <document_name> in MS Word 2007
    Then it can be opened successfully
    And I open it in AOO
    Then it can be opened successfully
    And I check the <feature> in both applications
    Then it displays the same between MS Word and AOO Writer

    Examples:
      | feature                              | document_name                                                |
      | Underline style                      | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx   |
      | Footnotes&Endnotes (NumberFormat)   | MS2007FFCSW_CrossReference_Bookmark0000.docx              |

  Scenario: Create and verify chart title format
    Given I create a new Text Document
    And I create a chart with any type
    When I choose 'Insert -> Titles...'
    Then the dialog 'Titles' shows up correctly
    When I input 'This case' in the input field 'Title'
    And I press the button 'OK'
    Then the dialog closes correctly
    When I right click on the new created title
    Then the context menu shows up correctly
    When I choose 'Format Title...'
    Then the dialog 'Main Title' shows up correctly
    When I switch to tab page 'Borders'
    And I choose '2 dots 1 dash' in list box 'Style'
    And I choose 'Yellow Green 3' in color picker
    And I input '0.3' in Spin box 'Width'
    And I input '50%' in Spin box 'Transparency'
    And I press the button 'Reset'
    Then all the changes from previous steps should be discarded
    When I repeat the steps 8 to 12
    And I press the button 'OK'
    Then the dialog 'Main Title' closes correctly
    When I choose 'Layout -> Format Selection...'
    Then the dialog 'Main Title' should show up correctly
    When I press the button 'Cancel'
    Then the dialog 'Main Title' closes correctly

  Scenario: Verify automatic fill direction to the left
    Given I create a new spreadsheet
    When I select some cells in one column and choose 'Edit -> Fill'
    Then the left menu item should be disabled
    When I input data into some cells and select a range that covers these cells
    Then the contents are input properly
    When I choose 'Edit -> Fill -> Left'
    Then the selected range is properly filled
    When I repeat the steps for different cell ranges
    Then the results are consistent
    When I undo several times and then redo several times
    Then the undo and redo should perform properly
    When I save and close the file
    And I reopen the file
    Then the filled contents should be saved properly

  Scenario: Test strikethrough for text
    Given I open AOO
    When I create a new writer document
    Then it is created successfully
    When I input some text and set strikethrough with line style BOLD
    Then the setting is successful
    When I repeat step 2 for 6 times with different line styles
    Then the settings are successful
    When I save to odt and close the document
    And I reopen to check the strikethrough setting
    Then it matches the settings from previous steps
    When I save to doc and close the document
    And I reopen to check the strikethrough setting
    Then it matches the settings from previous steps
    When I close AOO
    Then it closes successfully

  Scenario: Create chart with smooth lines in Impress
    Given I create all types of charts in Impress
    Then stacked series and smooth lines variables are covered

  Scenario: User selection of input fields
    Given I open AOO Writer
    When I create a new field by "Create -> Field -> Others..."
    Then the reference is inserted successfully
    When I select the input field text
    Then the complete Input Field is added to the text selection

  Scenario: Check TOC with customer files
    Given I download a sample file locally
    When I start AOO and open the sample file
    Then the sample file is opened successfully
    When I check the TOC on the first page and compare with MS Word 2003
    Then the TOC in AOO is the same as in MS Word 2003
    When I save it as DOC format
    Then it is saved successfully
    When I close the newly saved DOC file and repeat previous steps
    Then I get the same results
    When I reopen the saved DOC file in MS Word 2003
    Then the TOC displays correctly
    When I open the original sample file in AOO Writer
    Then the sample file is opened successfully
    When I save it as ODT format and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as in MS Word 2003
    When I repeat these steps for other attached sample files
    Then I get the same results

  Scenario: Edit autotext entry in an embedded window
    Given I create a Text Document
    When I select menu Edit -> Auto Text... or press Ctrl+F3
    Then the Auto Text dialog pops up
    When I select an Autotext Entry and click “Auto Text -> Edit”
    Then a new document with Auto text will be created in the main window
