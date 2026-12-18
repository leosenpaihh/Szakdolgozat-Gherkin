# Csoport: 13
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-251_Graphic_Bullet-Export-Multilevel.html
# Teszt: AOOTest-1895_Comments_numbering.html
# Teszt: AOOTest-371_Data-Subtotals_Recalculates_subtotals_when_source_data_changed.html
# Teszt: AOOTest-1909_Animation-Emphasis-Basic-Style_Emphasis_Effect.html
# Teszt: AOOTest-665_TOC_-_Entries_Structures.html
# Teszt: AOOTest-1809_Font_name.html
# Teszt: AOOTest-798_UI_wording_Context_Menu_SW_Right_click_a_chart.html
# Teszt: AOOTest-1845_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Smaller_Amount_Effect.html
# Teszt: AOOTest-669_TOC_-_Type_-_Table_of_Contents.html
# Teszt: AOOTest-248_Graphic_Bullet-Export-customized.html
# Teszt: AOOTest-78_TOCSettings-ExtraContent.html
# Teszt: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html
# Teszt: AOOTest-1777_Animation-Emphasis-Basic-Font_Color_Effect.html
# Teszt: AOOTest-1981_Animation-Extrance-Shape_In_Direction_Diamond_Shape_Effect.html
# Teszt: AOOTest-403_FunctionSelect_multiple_cell_range_00090.html
# Teszt: AOOTest-1790_Animation-Emphasis-Basic-Shimmer_Effect.html
# Teszt: AOOTest-1877_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Effect.html
# Teszt: AOOTest-644_Writer_Chart_Legend_PositionAndSize_DLG_UNDO_REDO.html
# Teszt: AOOTest-1783_Character_border.html
# Teszt: AOOTest-1991_20131205_Animation-Extrance-Ease_in_Effect.html
# Teszt: AOOTest-51_Manual_Breaks_-_Line_break.html
# Teszt: AOOTest-1765_Create_Table_in_Design_View.html

Feature: AOOTest-251 Graphic Bullet Export Multilevel
  Scenario: Export symphony document with graphic bullets to MS Word 2003
    Given the sample file with graphic bullets is opened in AOO
    Then all bullets display well
    When text is inserted between two lines with different level graphic bullets on page 6
    Then a bullet is automatically added beyond this text
    When different level graphic bullets are selected and modified to another format
    Then they are modified successfully
    When different level graphic bullets are selected and deleted
    Then they are deleted successfully
    When all previous steps are undone and then redone
    Then undo and redo work correctly
    When the sample file is saved as doc type and reopened in AOO
    Then the file reopens and all graphic bullets display well
    When the sample file is closed and reopened in MS Word 2003
    Then the file reopens and all graphic bullets display well

Feature: AOOTest-1895 Comments Numbering
  Scenario: Check OOXML support for comments with numbering
    Given the sample document FFCMS2007FFCSW_Comment_numbering0000.docx is opened in MS Word 2007
    When the document is opened in AOO
    Then it is opened successfully
    When the bullet text in comments is checked in both applications
    Then it displays the same between MS Word and AOO Writer

Feature: AOOTest-371 Data Subtotals Recalculates When Source Data Changed
  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And data for subtotals is inserted

  Scenario: Recalculate subtotals when source data changes
    When the cell range for subtotals is selected with the first row as column labels
    And Data Subtotals is clicked
    Then the Subtotal dialog appears with the 1st Group tab and the first column label as default Group by
    When a column label is selected in the Group by combo box
    And a numeric column label is checked in Calculate subtotals for
    And a function is selected in Use function
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the first group option
    When values in some source data cells are changed
    Then the subtotal results are recalculated and refreshed

Feature: AOOTest-1909 Animation Emphasis Basic Style Emphasis Effect
  Scenario: Check OOXML support for Style Emphasis Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx is opened in MS PowerPoint 2007 and played
    When the document is opened in AOO
    Then it is opened successfully
    When it is played by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: AOOTest-665 TOC Entries Structures
  Scenario: Modify TOC entries structures
    Given a new text document is created
    When 3 paragraphs are input and Heading 1-3 styles are applied to each paragraph
    And Insert Indexes and Tables is selected and Level 1 is selected in the Entries tab
    Then the Indexes and Tables dialog pops up
    When the T button in Structure is clicked and the Fill character is changed to underscore and OK is clicked
    Then the TOC is inserted and the tab stop becomes underscore
    When the TOC is edited, another style is applied to the structure buttons, and OK is clicked
    Then the style is applied successfully

Feature: AOOTest-1809 Font Name
  Scenario: Check OOXML support for font name
    Given the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx is opened in MS Word 2007
    When the document is opened in AOO
    Then it is opened successfully
    When the character styles are checked in both applications
    Then it displays the same between MS Word and AOO Writer

Feature: AOOTest-798 UI Wording Context Menu SW Right Click a Chart
  Scenario: Check context menu wording when right clicking a chart
    Given a new spreadsheet document is created
    When a chart is inserted and the selected chart is right clicked in non-edit mode
    Then the UI wording should be correct

Feature: AOOTest-1845 Animation Emphasis Basic Grow Shrink Vertical Direction Smaller Amount Effect
  Scenario: Check OOXML support for Grow Shrink Vertical Direction Smaller Amount Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_GrowShrink0110.pptx is opened in MS PowerPoint 2007 and played
    When the document is opened in AOO
    Then it is opened successfully
    When it is played by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: AOOTest-669 TOC Type Table of Contents
  Scenario: Insert a Table of Contents
    Given a new text document is created
    When 10 paragraphs are input and Heading 1-10 styles are applied to each paragraph
    And Insert Indexes and Tables is selected
    Then the Indexes and Tables dialog pops up
    When a title is input, Table of Contents is selected from Type, and Protected against manual changes is unchecked, and OK is clicked
    Then the TOC is inserted with 10 levels and the TOC text can be modified
    When the Indexes and Tables dialog is reopened by editing the TOC, Protected against manual changes is checked, and Evaluate to level is set to 5, and OK is clicked
    Then the TOC content cannot be modified

Feature: AOOTest-248 Graphic Bullet Export Customized
  Scenario: Export document with customized graphic bullets to MS Word 2003
    Given the sample file is opened in symphony and all bullets are checked
    Then it opens and all bullets display correctly
    When text is inserted between two lines with customized graphic bullets on page 4
    Then a bullet is automatically added beyond this text
    When a customized graphic bullet is selected and modified to another format
    Then it is modified successfully
    When a customized graphic bullet is selected and deleted
    Then it is deleted successfully
    When all previous steps are undone and then redone
    Then undo and redo work correctly
    When the sample file is saved as doc type and reopened in MS Office 2003
    Then it reopens and all graphic bullets display well
    When the sample file is closed and reopened in symphony
    Then it reopens and all graphic bullets display well

Feature: AOOTest-78 TOCSettings ExtraContent
  Scenario: Check TOC with extra content after heading styles are added
    Given the sample file is opened in AOO
    Then the sample file is opened successfully
    When the TOC in the first page is checked and compared with MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When the file is saved as DOC format
    Then it is saved successfully
    When the new saved DOC file is closed and the first two steps are repeated in AOO
    Then the same result is obtained as the corresponding steps
    When the new saved DOC file is reopened in MS Word 2003
    Then the TOC displays well and is the same as the original doc file in MS Word 2003
    When the original sample file is opened in AOO Writer
    Then the sample file is opened successfully
    When it is saved as ODT format, closed, and reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

Feature: AOOTest-670 TOC Type Table of Objects
  Scenario: Insert a Table of Objects
    Given a new spreadsheet document is created
    When an object is inserted, its name is changed to ob1, and caption c_ob1 is added
    And other objects are inserted with different names and captions
    Then several objects are inserted
    When Insert Indexes and Tables is selected in the Index Table tab
    Then the Indexes and Tables dialog pops up
    When a title is input and Table of Objects is selected from Type
    Then Create from section is changed
    When some object types are checked and OK is clicked
    Then the Table of Objects is inserted
    When steps 4 and 5 are repeated to insert another Index of Tables
    Then another Index of Tables is inserted

Feature: AOOTest-1777 Animation Emphasis Basic Font Color Effect
  Scenario: Check OOXML support for Font Color Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_15.pptx is opened in MS PowerPoint 2007 and played
    When the document is opened in AOO
    Then it is opened successfully
    When it is played by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: AOOTest-1981 Animation Extrance Shape In Direction Diamond Shape Effect
  Scenario: Check OOXML support for Shape In Direction Diamond Shape Extrance Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Diamond0010.pptx is opened in MS PowerPoint 2007 and played
    When the document is opened in AOO
    Then it is opened successfully
    When it is played by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: AOOTest-403 FunctionSelect Multiple Cell Range
  Scenario: Select multiple cell range in Validity dialog
    Given the application is launched
    And a new spreadsheet document is created
    When Data Validity is clicked
    Then the Validity dialog pops up
    When the Criteria tab is selected, Cell range is selected from Allow, and mouse focus is put into the Value edit
    Then the Validity-Reference dialog is presented as a modeless dialog
    When cell ranges outside the dialog are clicked and the mouse is dragged over the target cell range
    Then the hover indicator shows as a red solid line
    When the mouse left button is released after selecting the target cell range
    Then the hover indicator shows as a blue solid line
    When focus returns to the Validity dialog and OK is clicked
    Then a message box pops up

Feature: AOOTest-1790 Animation Emphasis Basic Shimmer Effect
  Scenario: Check OOXML support for Shimmer Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_60.pptx is opened in MS PowerPoint 2007 and played
    When the document is opened in AOO
    Then it is opened successfully
    When it is played by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: AOOTest-1877 Animation Emphasis Basic Spin Clockwise Direction Effect
  Scenario: Check OOXML support for Spin Clockwise Direction Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0050.pptx is opened in MS PowerPoint 2007 and played
    When the document is opened in AOO
    Then it is opened successfully
    When it is played by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: AOOTest-644 Writer Chart Legend PositionAndSize DLG UNDO REDO
  Scenario: Undo and redo legend position and size changes
    Given a new text document is created
    When a chart of any type is created in the new document
    And the legend inside the chart is selected
    Then the legend is selected
    When the legend is right clicked
    Then the Position and Size item is in the pop up context menu
    When Position and Size is chosen
    Then the Position and Size dialog is created correctly
    When the Position X spin box value is changed to 4
    And the Position Y spin box value is changed to 2
    And the Reset push button is pressed
    Then all changes return to initial values
    When the Base Point is changed to middle-center
    And the Position X and Y changes are repeated
    And OK is pressed
    Then the dialog closes correctly
    When Format Position and Size is chosen from the main menu
    Then the Position and Size dialog is created correctly
    When Cancel is pressed
    Then the dialog closes correctly
    When CTRL+Z is pressed
    Then the modifications are undone
    When Edit Redo is chosen from the main menu
    Then the undone modifications are redone

Feature: AOOTest-1783 Character Border
  Scenario: Check OOXML support for character border
    Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened in MS Word 2007
    When the document is opened in AOO
    Then it is opened successfully
    When the character styles are checked in both applications
    Then it displays the same between MS Word and AOO Writer

Feature: AOOTest-1991 Animation Extrance Ease in Effect
  Scenario: Check OOXML support for Ease in Extrance Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_EaseIn0010.pptx is opened in MS PowerPoint 2007 and played
    When the document is opened in AOO
    Then it is opened successfully
    When it is played by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: AOOTest-51 Manual Breaks Line Break
  Scenario: Insert and delete line breaks
    Given AOO Writer is started
    Then it starts successfully
    When text with a line break is input
    Then the input succeeds and the document shows the line break
    When the cursor is moved to the end of a line and Delete is pressed to delete the line break
    Then the line break is deleted and the next line text moves to the end of the previous line
    When the file is saved as ODT
    Then the line break can be inserted and deleted successfully
    When the file is saved as DOC
    Then the line break can be inserted and deleted successfully

Feature: AOOTest-1765 Create Table in Design View
  Scenario: Create a table in Design View
    Given AOO is launched and Database is clicked
    Then the Database Wizard window pops up
    When open an existing database file is checked, the recently used db file Test is selected, and Finish is clicked
    Then the existing database file Test.odb window opens
    When Tables is clicked and Create Table in Design View is clicked in the Tasks panel
    Then the Table Design window opens with Field Name, Field Type, Description, and Field Properties
    When BirdName is typed as the first Field Name and the default Field Type is Text VARCHAR with a description or blank
    Then Field Properties shows Entry Required no, Length 50, and Default Value blank or as desired
    When BirdLength is entered in the next row and Field Type is changed to Number Numeric with a description or blank
    Then Field Properties shows Entry Required No, Length 50, and Decimal Places 1 or as desired
    When Dominant Color is entered in the next row and Field Type is changed to Text Varchar with a description or blank
    Then Field Properties shows Entry Required No, Length 50, and Default Value blank or as required
    When the Close button is clicked
    Then a dialog opens asking whether to save the changes
    When Yes is clicked to save the table design
    Then the Save As dialog opens
    When Bird is typed as the Table Name and OK is clicked
    Then the No primary key dialog opens
    When Yes is clicked on the No primary key dialog to create a primary key
    Then the Database window returns and the table Bird appears in it
