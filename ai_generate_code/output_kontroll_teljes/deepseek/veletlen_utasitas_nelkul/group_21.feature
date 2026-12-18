# Csoport: 21
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1830_Column_with_shape.html
# Teszt: AOOTest-1967_Footnotes_Endnotes_NumberFormat.html
# Teszt: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders.html
# Teszt: AOOTest-715_Extend_Fill_Direction_Left.html
# Teszt: AOOTest-177_PureText-StrikeThrough.html
# Teszt: AOOTest-633_Chart_Create_Stack_Smooth.html
# Teszt: AOOTest-2025_User_Variable_Input_Field-Selection_of_Input_Fields.html
# Teszt: AOOTest-88_TOC-CustomerFile.html
# Teszt: AOOTest-622_AutoText_-_Edit_autotext_entry_in_an_embedded_window.html

Feature: Column with shape OOXML support
  Scenario: Check Underline style support from MS Word document in AOO
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn is opened in MS Word 2007
    And it is opened in AOO
    Then it can be opened successfully
    And the character styles display in AOO Writer is the same as in MS Word

Feature: Footnotes Endnotes NumberFormat OOXML support
  Scenario: Check Footnotes and Endnotes NumberFormat support from MS Word document in AOO
    Given an apache.org account is available to get the sample document
    When the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn is opened in MS Word 2007
    And it is opened in AOO
    Then it can be opened successfully
    And the bookmark as cross reference display in AOO Writer is the same as in MS Word

Feature: Writer Chart Title Format Dialog Borders
  Scenario: Verify Borders tab in Format Title dialog for a chart title
    Given a new Text Document is created
    And a chart with any type is created in the new document
    When item via Main Menu Insert Titles is chosen
    Then the dialog 'Titles' shows up correctly
    When 'This case' is input in the input field 'Title'
    And push button 'OK' is pressed
    Then the dialog closes correctly
    When the new created title is picked up and right clicked on it
    Then the context menu shows up correctly
    When item 'Format Title...' is chosen
    Then the dialog 'Main Title' shows up correctly
    When tab page 'Borders' is switched to
    And '2 dots 1 dash' is chosen in list box 'Style'
    And 'Yellow Green 3' is chosen in color picker
    And '0.3' is input in Spin box 'Width'
    And '50%' is input in Spin box 'Transparency'
    And push button 'Reset' is pressed
    Then all the changes given in previous steps should be discarded
    When the reset steps are repeated
    And push button 'OK' is pressed
    Then the dialog 'Main Title' closes correctly
    When item via Main Menu Layout Format Selection is chosen
    Then the Dialog 'Main Title' shows up correctly
    When push button 'Cancel' is pressed
    Then the dialog 'Main Title' closes correctly

Feature: Extend Fill Direction Left
  Scenario: Verify automatically fill works properly with fill direction left
    Given a new spreadsheet is created
    When some cells in one column are selected and 'Edit -) Fill' is chosen
    Then Left menu item should be disabled
    When data and texts are input into some cells in one column or several columns and a range covering these cells is selected
    Then contents are input properly
    When 'Edit -) Fill -) Left' is chosen
    Then selected range is properly filled with contents of the far right cells copied into those to the left and original contents overwritten
    When the fill steps are repeated several times with different contents and different cell ranges
    Then the same result occurs
    When undo is performed several times and redo several times
    Then undo and redo should perform properly
    When the file is saved and closed
    And the file is reopened
    Then filled contents should be saved properly

Feature: PureText StrikeThrough
  Scenario: Test strikethrough for text and verify after save and reopen
    Given AOO is open
    When a new writer document is created
    Then it is created successfully
    When some text is input and strikethrough is set with line style BOLD
    Then setting is successful
    When the strikethrough setting step is repeated 6 times with line style DONTKNOW, DOUBLE, NONE, SINGLE, SLASH, X
    Then setting is successful
    When the document is saved to odt, closed and reopened to check the strikethrough setting
    Then it is the same as the setting in step 2 and 3
    When the document is saved to doc, closed and reopened to check the strikethrough setting
    Then it is the same as the setting in step 2 and 3
    When AOO is closed
    Then it is closed successfully

Feature: Chart Create Stack Smooth
  Scenario: Track create chart in Impress with stack series and smooth lines variable covered
    Given all Type chart is created in Impress with stack series and smooth lines variable covered
    Then the chart is created successfully

Feature: User Variable Input Field Selection of Input Fields
  Scenario: Verify any text selection inside an Input Fields is possible
    Given AOO is open
    When AOO Writer is started
    Then it is started successfully
    When a new field is created by "Create->Field->Others..."
    Then the reference is inserted in Frame successfully
    When the input field text selection is selected
    Then the complete Input Field can be added to the text selection

Feature: TOC Customer File
  Scenario: Verify TOC of customer sample files
    Given the sample files come from customers and TOC is double checked
    And the sample file is downloaded locally
    When AOO is started and the sample file is opened
    Then the sample file is opened successfully
    When the TOC in first page is checked and compared with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When it is saved as DOC format
    Then it is saved as successfully
    When the new saved DOC file is closed and step 1 and 2 are repeated for the new saved DOC file in AOO
    Then the same result as corresponding steps
    When the new saved DOC file is reopened in MS Word 2003
    Then TOC displays well and is same as original doc file in MS Word 2003
    When the original sample file is opened in AOO writer
    Then the sample file is opened successfully
    When it is saved as ODT format and the new saved ODT file is closed and reopened in AOO
    Then TOC in AOO is same as that in MS Word 2003
    When the above steps are repeated for other attached sample files
    Then the same result occurs

Feature: AutoText Edit autotext entry in an embedded window
  Scenario: Verify editing an AutoText entry in an embedded window
    Given a Text Document is created
    When menu Edit-)Auto Text... is selected or Ctrl+F3 is pressed
    Then Auto Text dialog pops up
    When an Autotext Entry is selected and "Auto Text-)Edit" is clicked
    Then a new document with Auto text will be created in main window
