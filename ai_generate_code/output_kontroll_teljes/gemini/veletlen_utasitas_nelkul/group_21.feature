# Csoport: 21
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1830_Column_with_shape.html
# Teszt: AOOTest-1967_Footnotes_Endnotes_NumberFormat.html
# Teszt: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders.html
# Teszt: AOOTest-715_Extend_Fill_Direction_Left.html
# Teszt: AOOTest-177_PureText-StrikeThrough.html
# Teszt: AOOTest-633_Chart_Create_Stack_Smooth.html
# Teszt: AOOTest-2025_User_Variable_Input_Field-Selection_of_Input_Fields.html
# Teszt: AOOTest-88_TOC-CustomerFile.html
# Teszt: AOOTest-622_AutoText_-_Edit_autotext_entry_in_an_embedded_window.html

Feature: AOOTest-1830_Column_with_shape
  Scenario: Check OOXML support with feature Underline style
    Given I have access to the apache.org svn repository
    When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx in MS Word 2007
    And I open the same document in AOO
    Then the display of character styles in AOO should be the same as in MS Word

Feature: AOOTest-1967_Footnotes_Endnotes_NumberFormat
  Scenario: Check OOXML support with feature Footnotes and Endnotes NumberFormat
    Given I have access to the apache.org svn repository
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    And I open the same document in AOO
    Then the bookmark as cross reference in AOO should display the same as in MS Word

Feature: AOOTest-648_Writer_Chart_Title_Format_DLG_Borders
  Scenario: Verify Writer Chart Title Format Dialog Borders
    Given I create a new Text Document
    And I create a chart in the document
    When I choose Insert, Titles from the Main Menu
    Then the Titles dialog should show up
    When I input "This case" in the Title field
    And I press the OK button
    Then the dialog should close
    When I right click on the created title and choose Format Title
    Then the Main Title dialog should show up
    When I switch to the Borders tab
    And I choose 2 dots 1 dash in Style
    And I choose Yellow Green 3 in the color picker
    And I input 0.3 in Width
    And I input 50% in Transparency
    And I press the Reset button
    Then all changes should be discarded
    When I repeat the changes and press OK
    Then the Main Title dialog should close
    When I choose Layout, Format Selection from the Main Menu
    Then the Main Title dialog should show up
    When I press the Cancel button
    Then the dialog should close

Feature: AOOTest-715_Extend_Fill_Direction_Left
  Scenario: Verify automatically fill works for left direction
    Given I create a new spreadsheet
    When I select cells in one column and choose Edit, Fill
    Then the Left menu item should be disabled
    When I input data into a range of cells
    And I choose Edit, Fill, Left
    Then the selected range should be filled with the contents of the far right cells
    When I repeat the steps with different ranges
    Then the contents should be filled properly
    When I perform Undo and Redo operations
    Then the actions should perform properly
    When I save and close the file
    And I re-open the file
    Then the filled contents should be saved properly

Feature: AOOTest-177_PureText-StrikeThrough
  Background:
    Given I open AOO
  Scenario: Test set strikethrough for text
    When I create a new writer document
    And I input text and set strikethrough with style BOLD
    And I set strikethrough with styles DONTKNOW, DOUBLE, NONE, SINGLE, SLASH, and X
    And I save to odt and reopen
    Then the strikethrough settings should be preserved
    When I save to doc and reopen
    Then the strikethrough settings should be preserved
    And I close AOO

Feature: AOOTest-633_Chart_Create_Stack_Smooth
  Scenario: Track create chart in Impress
    Given I create all types of charts in Impress
    Then stack series and smooth lines variables should be covered

Feature: AOOTest-2025_User_Variable_Input_Field-Selection_of_Input_Fields
  Background:
    Given I open AOO
  Scenario: Verify text selection inside an Input Field
    Given I start AOO Writer
    When I create a new field by choosing Create, Field, Others
    Then the reference should be inserted successfully
    When I select the input field
    Then the complete Input Field should be added to the selection

Feature: AOOTest-88_TOC-CustomerFile
  Scenario: Check customer file TOC
    Given I download the sample file locally
    When I open the sample file in AOO
    Then the TOC should match the version in MS Word 2003
    When I save the file as DOC format
    And I reopen it in AOO
    Then the TOC should match the original
    When I reopen the saved DOC file in MS Word 2003
    Then the TOC should display correctly
    When I open the original in AOO Writer and save as ODT
    And I reopen the ODT file in AOO
    Then the TOC should be correct

Feature: AOOTest-622_AutoText_-_Edit_autotext_entry_in_an_embedded_window
  Scenario: Edit autotext entry
    Given I create a Text Document
    When I select Edit, Auto Text or press Ctrl+F3
    Then the Auto Text dialog should pop up
    When I select an Autotext Entry and click Auto Text, Edit
    Then a new document with the Auto text should be created in the main window
