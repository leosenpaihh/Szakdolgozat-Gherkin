# Csoport: 21
# Feltetel: veletlen_utasitas_nelkul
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

Feature: Check OOXML (MS Word) support with various features in AOO

  Background:
    Given Need apache.org account to get sample document

  Scenario: Check Underline style support in OOXML
    Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

  Scenario: Check Footnotes & Endnotes (NumberFormat) support in OOXML
    Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the bookmark as cross reference in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

  Scenario: Format Chart Title in Writer
    Given New a Text Document
    When Create a chart with any type in the new created document
    And Chose item via Main Menu-)Insert-)Titles...
    Then The dialog 'Titles' show up correctly
    And Input 'This case' in the input field 'Title'
    When Press push button 'OK'
    Then The dialog closed correctly
    And Pick up the new created title, and right click on it
    Then The context menu show up correctly
    And Chose item 'Format Title...'
    Then The dialog 'Main Title' show up correctly
    And switch to tab page 'Borders'
    And Chose '2 dots 1 dash' in list box 'Style'
    And Chose 'Yellow Green 3' in color picker
    And Input '0.3' in Spin box 'Width'
    And Input '50%' in Spin box 'Transparency'
    When Press push button 'Reset'
    Then All the changes given in step 5-8 should be discard
    And Repeat step 8-12
    When Press push button 'OK'
    Then The dialog 'Main Title' closed correctly
    And Chose item via Main Menu-)Layout-)Format Selection...
    Then The Dialog 'Main Title' should be show up correctly
    When Press push button 'Cancel'
    Then The dialog 'Main Title' closed correctly

  Scenario: Verify Fill Direction Left in spreadsheet
    Given New a spreadsheet
    Then New spreadsheet is created
    When Select some cells in one column, then choose 'Edit -) Fill'
    Then Left menu item should be disabled
    And Input data, texts into some cells (in one column, or several columns), then select a range that covers these cells
    Then Contents are input properly
    When Choose 'Edit -) Fill -) Left'
    Then Selected range is properly filled - contents of the far right cells are copied into those to the left, original contents in those cells are overwritten
    And Repeat steps 3 and 4 several times, try different contents and different cell ranges
    Then Ditto
    When Undo several times, then redo several times
    Then Undo and redo should perform properly
    When Save and close file
    Then Filled contents should be saved properly
    When Re-open the file
    Then Filled contents should be saved properly

  Scenario: Test Strikethrough for text
    Given Open AOO
    When new a writer document
    Then new successfully
    And input some text, and set strikethrough with line style_BOLD
    Then setting successfully
    And repeat step 2 for 6 times, and set strikethrough with line style_DONTKNOW,DOUBLE,NONE,SINGLE,SLASH,X
    Then setting successfully
    When save to odt, close and reopen to check the strikethrough setting
    Then same with setting in step 2&3
    When save to doc, close and reopen to check the strikethrough setting
    Then same with setting in step 2&3
    When close AOO
    Then close successfully

  Scenario: Create stack chart in Impress
    Given Create all Type chart in Impress
    Then stack series and smooth lines variable are covered

  Scenario: Test Input Field selection
    Given Open AOO
    When Start AOO Writer
    Then Start Successfully
    And Create a new field by "Create->Field->Others..."
    Then The reference was inserted in Frame successfully
    When select the input field text selection
    Then The complete Input Field can be added to the text selection

  Scenario: Verify TOC in Customer Files
    Given Download sample file locally
    When Start AOO and open sample file 
    Then Sample file was opened successfully
    And Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003
    When Repeat above steps for other attached sample files
    Then ditto

  Scenario: Edit autotext entry in an embedded window
    Given Create a Text Document
    When Select menu Edit-)Auto Text... or press Ctrl+F3
    Then Auto Text dialog pops up
    And Select an Autotext Entry and Click “Auto Text-)Edit”
    Then A new document with Auto text will be created in main window
