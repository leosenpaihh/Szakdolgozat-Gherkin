# Csoport: 21
# Feltetel: veletlen_utasitassal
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

Feature: OOXML Support and Writer Features

  Scenario: AOOTest-1830 Check OOXML Underline style support in AOO
    Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the character styles display the same between MS Word and AOO Writer

  Scenario: AOOTest-1967 Check OOXML Footnotes and Endnotes NumberFormat support in AOO
    Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the bookmark as cross reference displays the same between MS Word and AOO Writer

  Scenario Outline: AOOTest-648 Writer Chart Title Format dialog Borders
    Given a new Text Document is created
    And a chart of any type is created in the document
    When the item via Main Menu Insert Titles is chosen
    Then the dialog Titles shows up correctly
    When "This case" is input in the input field Title
    And the push button OK is pressed
    Then the dialog closes correctly
    When the new created title is picked up and right clicked
    Then the context menu shows up correctly
    When the item Format Title is chosen
    Then the dialog Main Title shows up correctly
    When the tab page Borders is switched to
    And "<style>" is chosen in list box Style
    And "<color>" is chosen in color picker
    And "<width>" is input in Spin box Width
    And "<transparency>" is input in Spin box Transparency
    When the push button Reset is pressed
    Then all the changes given in the previous steps should be discarded
    When the change steps are repeated
    And the push button OK is pressed
    Then the dialog Main Title closes correctly
    When the item via Main Menu Layout Format Selection is chosen
    Then the dialog Main Title should show up correctly
    When the push button Cancel is pressed
    Then the dialog Main Title closes correctly
    Examples:
      | style       | color        | width | transparency |
      | 2 dots 1 dash | Yellow Green 3 | 0.3   | 50%          |

  Scenario: AOOTest-715 Extend Fill Direction Left
    Given a new spreadsheet is created
    When some cells in one column are selected and Edit Fill is chosen
    Then the Left menu item should be disabled
    When data and texts are input into some cells and a range covering these cells is selected
    Then contents are input properly
    When Edit Fill Left is chosen
    Then the selected range is properly filled with contents of the far right cells copied into those to the left and original contents overwritten
    When the previous steps are repeated several times with different contents and cell ranges
    Then the same result is observed
    When undo is performed several times and redo is performed several times
    Then undo and redo should perform properly
    When the file is saved and closed
    And the file is re-opened
    Then filled contents should be saved properly

  Scenario: AOOTest-177 PureText StrikeThrough
    Given AOO is open
    When a new writer document is created
    Then it is created successfully
    When some text is input and strikethrough is set with line style BOLD
    Then the setting is applied successfully
    When the previous step is repeated six times and strikethrough is set with line style DONTKNOW, DOUBLE, NONE, SINGLE, SLASH, X
    Then the setting is applied successfully
    When the document is saved to odt, closed and reopened to check the strikethrough setting
    Then it is the same as the setting in the previous steps
    When the document is saved to doc, closed and reopened to check the strikethrough setting
    Then it is the same as the setting in the previous steps
    When AOO is closed
    Then it closes successfully

  Scenario: AOOTest-633 Chart Create Stack Smooth
    Given a new chart is created in Impress
    When all Type charts are created in Impress covering stack series and smooth lines variable
    Then the charts are created successfully

  Scenario: AOOTest-2025 User Variable Input Field Selection of Input Fields
    Given AOO Writer is started
    Then it starts successfully
    When a new field is created by Create Field Others
    Then the reference is inserted in Frame successfully
    When the input field text selection is selected
    Then the complete Input Field can be added to the text selection

  Scenario: AOOTest-88 TOC Customer File
    Given the sample file is downloaded locally
    When AOO is started and the sample file is opened
    Then the sample file is opened successfully
    And the TOC in first page is the same as that in MS Word 2003
    When the file is saved as DOC format
    Then it is saved successfully
    When the new saved DOC file is closed and the previous steps are repeated for the new saved DOC file in AOO
    Then the same result is observed
    When the new saved DOC file is reopened in MS Word 2003
    Then the TOC displays well same as the original doc file in MS Word 2003
    When the original sample file is opened in AOO writer
    Then the sample file is opened successfully
    When the file is saved as ODT format, closed and reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003
    When the above steps are repeated for other attached sample files
    Then the same result is observed

  Scenario: AOOTest-622 AutoText Edit autotext entry in an embedded window
    Given a Text Document is created
    When the menu Edit Auto Text is selected or Ctrl+F3 is pressed
    Then the Auto Text dialog pops up
    When an Autotext Entry is selected and Auto Text Edit is clicked
    Then a new document with Auto text is created in the main window
