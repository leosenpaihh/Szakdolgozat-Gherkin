# Csoport: 21
# Feltetel: veletlen_utasitassal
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

Feature: OpenOffice Test Suite

  Scenario Outline: Validate OOXML compatibility for document features
    Given I have a valid apache.org account
    When I open the sample document "<document>" from the repository
    And I open the document in AOO
    Then AOO should open the document successfully
    And the display in AOO should match the display in MS Word 2007

    Examples:
      | document                                       |
      | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx   |

  Scenario: Chart Title Format Borders Reset Functionality
    Given I have a new Text Document
    When I create a chart
    And I navigate to Insert -> Titles and set the title to "This case"
    And I access the Format Title dialog and switch to the Borders tab
    And I set the style to "2 dots 1 dash", color to "Yellow Green 3", width to "0.3", and transparency to "50%"
    And I press the Reset button
    Then all changes should be discarded
    When I press OK and then access Format Selection
    Then the dialog should show correctly
    And I press Cancel to close the dialog

  Scenario Outline: Verify automatic fill direction in spreadsheet
    Given I have a new spreadsheet
    When I select cells in one column and choose Edit -> Fill
    Then the Left menu item should be disabled
    When I input data into a range and choose Edit -> Fill -> Left
    Then the selected range should be filled with contents of the far right cells
    When I perform undo and redo operations
    And I save and close the file
    And I reopen the file
    Then the filled contents should be preserved

  Scenario: Strikethrough text styling in Writer
    Given I have a new writer document
    When I input text and apply strikethrough with style "BOLD"
    And I apply strikethrough with styles "DONTKNOW", "DOUBLE", "NONE", "SINGLE", "SLASH", and "X"
    And I save to ODT and reopen to check formatting
    Then the strikethrough styles should persist correctly
    And I save to DOC and reopen to check formatting
    Then the strikethrough styles should persist correctly
    And I close AOO

  Scenario: Create stack series and smooth lines chart in Impress
    Given I have an Impress presentation
    When I create a chart with stack series and smooth lines
    Then the chart should be created successfully

  Scenario: Selection of Input Fields
    Given I start AOO Writer
    When I create a new field via Create -> Field -> Others
    Then the reference should be inserted successfully
    And I should be able to select the complete Input Field

  Scenario: Validate TOC with customer files
    Given I download the sample file locally
    When I open the sample file in AOO
    Then the TOC should match the TOC in MS Word 2003
    When I save the file as DOC
    And I reopen the saved DOC file in AOO
    Then the TOC should match the original
    And I reopen the saved DOC file in MS Word 2003
    Then the TOC should display correctly
    When I open the original file and save as ODT in AOO
    Then the ODT TOC should match the MS Word 2003 TOC

  Scenario: Edit Autotext entry
    Given I have a Text Document
    When I open the Auto Text dialog via Edit -> Auto Text
    And I select an Autotext Entry and choose Auto Text -> Edit
    Then a new document with the Auto text should be created in the main window
