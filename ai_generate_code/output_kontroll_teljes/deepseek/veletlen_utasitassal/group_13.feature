# Csoport: 13
# Feltetel: veletlen_utasitassal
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

Feature: Graphic Bullet Export to MS Word 2003

  Scenario: Export multilevel graphic bullets document to MS Word 2003
    Given the sample file AOOTest-251_Graphic_Bullet-Export-Multilevel.html is opened with AOO
    Then all bullets display well
    When I go to page 6 and insert text between two lines with different level graphic bullets
    Then bullets are added automatically beyond the text
    When I select different level graphic bullets and modify them to another graphic bullet format
    Then the modification succeeds
    When I select different level graphic bullets and delete them
    Then the deletion succeeds
    When I undo all previous steps and then redo all previous steps
    Then undo and redo succeed
    When I save the sample file as DOC type and reopen it with AOO
    Then it reopens and all graphic bullets display well
    When I close the sample file and reopen it with MS Word 2003
    Then it reopens and all graphic bullets display well

  Scenario: Export customized graphic bullets document to MS Word 2003
    Given the sample file AOOTest-248_Graphic_Bullet-Export-customized.html is opened in Symphony
    Then all bullets display correctly
    When I go to page 4 and insert text between two lines with customized graphic bullets
    Then bullets are added automatically beyond the text
    When I select a customized graphic bullet and modify it to another graphic bullet format
    Then the modification succeeds
    When I select a customized graphic bullet and delete it
    Then the deletion succeeds
    When I undo all previous steps and then redo all previous steps
    Then undo and redo succeed
    When I save the sample file as DOC type and reopen it with MS Office 2003
    Then it reopens and all graphic bullets display well
    When I close the sample file and reopen it with Symphony
    Then it reopens and all graphic bullets display well


Feature: OOXML Comments Numbering Support

  Scenario: Verify comments numbering display matches between MS Word and AOO Writer
    Given the sample document FFCMS2007FFCSW_Comment_numbering0000.docx is opened in MS Word 2007
    When I open the same document in AOO
    Then it opens successfully
    And the bullet text in comments displays the same between MS Word and AOO Writer


Feature: Data Subtotals Recalculation

  Background:
    Given I launch the application
    And I create a new spreadsheet document
    And I insert data for Subtotals with columns Level, Code, No., Team Name

  Scenario: Subtotals are recalculated when source data changes
    When I select the cell range to calculate subtotals for
    And I click Data - Subtotals
    Then the Subtotal dialog appears with the 1st Group tab current
    And the Group by combo box uses the first column label as default
    When I select a column label in the Group by combo box
    And I select a checkbox of numeric column labels in the Calculate subtotals for box
    And I select a function in the Use function box
    And I click OK
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When I change values in some source data cells
    Then the subtotal results are recalculated and refreshed


Feature: OOXML Animation Emphasis Basic Style Emphasis Effect

  Scenario: Verify Style Emphasis Basic Emphasis animation effect matches between MS PowerPoint and AOO Impress
    Given the sample document FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx is opened in MS PowerPoint 2007
    And the animation effect is played
    When I open the same document in AOO
    Then it opens successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress


Feature: TOC Entries Structures

  Scenario: Modify TOC entries structure
    Given I create a new Text Document
    And I input 3 paragraphs and apply Heading 1-3 styles respectively
    When I select Insert - Indexes and Tables - Indexes and Tables and select Level 1 in Entries tab
    Then the Indexes and Tables dialog pops up
    When I click the T button in Structure and change the Fill character to underscore and click OK
    Then the TOC is inserted and the tab stop becomes underscore
    When I edit the TOC, select Entries tab, apply another style to the structure buttons and click OK
    Then the style is applied successfully


Feature: OOXML Font Name Support

  Scenario: Verify font name character styles match between MS Word and AOO Writer
    Given the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx is opened in MS Word 2007
    When I open the same document in AOO
    Then it opens successfully
    And the character styles display the same between MS Word and AOO Writer


Feature: UI Wording Context Menu in Spreadsheet Chart

  Scenario: Check UI wording when right clicking a chart
    Given I create a new spreadsheet document
    And I insert a chart
    When I right click the selected chart in non-edit mode
    Then the UI wording should be correct


Feature: OOXML Animation Emphasis Grow Shrink Vertical Smaller Amount Effect

  Scenario: Verify Grow/Shrink Vertical Direction Smaller Amount animation effect matches between MS PowerPoint and AOO Impress
    Given the sample document FFCMS2007FFCSD_Animation_GrowShrink0110.pptx is opened in MS PowerPoint 2007
    And the animation effect is played
    When I open the same document in AOO
    Then it opens successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress


Feature: TOC Type Table of Contents

  Scenario: Insert and protect Table of Contents
    Given I create a new Text Document
    And I input 10 paragraphs and apply Heading 1-10 styles respectively
    When I select Insert - Indexes and Tables - Indexes and Tables
    Then the Indexes and Tables dialog pops up
    When I input a title, select Table of Contents from the Type combo box, check off Protected against manual changes and click OK
    Then the TOC is inserted with 10 levels and the TOC text can be modified
    When I reopen the Indexes and Tables dialog by editing the TOC, check on Protected against manual changes, set Evaluate to level to 5 and click OK
    Then the TOC content cannot be modified


Feature: TOC Settings Extra Content

  Scenario: Verify TOC extra content display matches between MS Word and AOO
    Given the sample file is opened in AOO
    Then the sample file opens successfully
    And the TOC on the first page is the same as in MS Word 2003
    When I save it as DOC format
    Then it saves successfully
    When I close the new saved DOC file and repeat opening and TOC comparison in AOO
    Then the same result is obtained
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well and is the same as the original document in MS Word 2003
    When I open the original sample file in AOO Writer
    Then the sample file opens successfully
    When I save it as ODT format, close it and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as in MS Word 2003


Feature: TOC Type Table of Objects

  Scenario: Insert and manage Table of Objects
    Given I create a new spreadsheet document
    And I insert an object, change its name to ob1 and add caption c_ob1
    And I insert other objects with different names and captions
    When I select Insert - Indexes and Tables - Indexes and Tables in the Index/Table tab
    Then the Indexes and Tables dialog pops up
    When I input a title and select Table of Objects from the Type combo box
    Then Create from section changes
    When I check on some object types and click OK
    Then the Table of Objects is inserted
    When I repeat steps 4 and 5 to insert another Index of Tables
    Then the second Table of Objects is inserted


Feature: OOXML Animation Emphasis Basic Font Color Effect

  Scenario: Verify Font Color Basic Emphasis animation effect matches between MS PowerPoint and AOO Impress
    Given the sample document FFCMS2007FFCSD_Animation_15.pptx is opened in MS PowerPoint 2007
    And the animation effect is played
    When I open the same document in AOO
    Then it opens successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress


Feature: OOXML Animation Entrance Shape In Direction Diamond Shape Effect

  Scenario: Verify Shape In Direction Diamond Shape entrance animation effect matches between MS PowerPoint and AOO Impress
    Given the sample document FFCMS2007FFCSD_Animation_Diamond0010.pptx is opened in MS PowerPoint 2007
    And the animation effect is played
    When I open the same document in AOO
    Then it opens successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress


Feature: Function Select Multiple Cell Range

  Scenario: Select cell range in Validity dialog
    Given I launch the application
    And I create a new spreadsheet document
    When I click Data - Validity
    Then the Validity dialog pops up
    When I switch to the Criteria tab, select Cell range from Allow and put mouse focus into the Value edit
    Then the Validity-Reference dialog presents as a modeless dialog
    When I click cell ranges outside the dialog, press the left mouse button and drag over the target cell range
    Then the hover indicator shows as a red solid line
    When I release the left mouse button after completing the selection of the target cell range
    Then the hover indicator shows as a blue solid line
    When I switch back to the Validity dialog and click OK
    Then a message box pops up


Feature: OOXML Animation Emphasis Basic Shimmer Effect

  Scenario: Verify Shimmer Basic Emphasis animation effect matches between MS PowerPoint and AOO Impress
    Given the sample document FFCMS2007FFCSD_Animation_60.pptx is opened in MS PowerPoint 2007
    And the animation effect is played
    When I open the same document in AOO
    Then it opens successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress


Feature: OOXML Animation Emphasis Basic Spin Clockwise Direction Effect

  Scenario: Verify Spin Clockwise Direction Basic Emphasis animation effect matches between MS PowerPoint and AOO Impress
    Given the sample document FFCMS2007FFCSD_Animation_Spin0050.pptx is opened in MS PowerPoint 2007
    And the animation effect is played
    When I open the same document in AOO
    Then it opens successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress


Feature: Writer Chart Legend Position and Size Dialog Undo Redo

  Scenario: Modify legend position and size with undo and redo
    Given I create a new Text Document
    And I create a chart with any type in the document
    When I select the legend inside the chart
    Then the legend can be selected
    When I right click on the legend
    Then the pop up context menu contains the item Position and Size
    When I choose the item Position and Size
    Then the Position and Size dialog is created correctly
    When I change the Position X spin box value to 4
    And I change the Position Y spin box value to 2
    And I press the Reset push button
    Then all changes in the previous two steps return to initial values
    When I change the selected point in Base Point to the middle-center one
    And I repeat changing Position X to 4 and Position Y to 2
    And I press the OK push button
    Then the dialog closes correctly
    When I choose Main Menu Format - Position and Size
    Then the Position and Size dialog is created correctly
    When I press the Cancel push button
    Then the dialog closes correctly
    When I press shortcut key CTRL+Z
    Then the modifications are undone
    When I choose Main Menu Edit - Redo
    Then the modifications undone are redone


Feature: OOXML Character Border Support

  Scenario: Verify character border character styles match between MS Word and AOO Writer
    Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened in MS Word 2007
    When I open the same document in AOO
    Then it opens successfully
    And the character styles display the same between MS Word and AOO Writer


Feature: OOXML Animation Entrance Ease In Effect

  Scenario: Verify Ease In entrance animation effect matches between MS PowerPoint and AOO Impress
    Given the sample document FFCMS2007FFCSD_Animation_EaseIn0010.pptx is opened in MS PowerPoint 2007
    And the animation effect is played
    When I open the same document in AOO
    Then it opens successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress


Feature: Manual Breaks Line Break

  Scenario: Insert and delete line breaks
    Given I start AOO Writer
    Then Writer starts successfully
    When I input text with a line break followed, such as Line1 plus a line break
    Then the input succeeds and the document looks like the expected output
    When I move the cursor to the end of a line and press Delete to delete the line break
    Then the line break is deleted and the text from the next line joins the end of the preceding line
    When I save it as ODT file
    Then the line break can be inserted and deleted successfully
    When I save it as DOC file
    Then the line break can be inserted and deleted successfully


Feature: Create Table in Design View

  Scenario: Create a table in Design View in a database
    Given I launch AOO and click Database
    Then the Database Wizard window pops up
    When I check open an existing database file, select the recently used db file Test from the list box and click Finish
    Then the existing database file Test.odb window opens
    When I click Tables and then click Create Table in Design View in the Tasks panel
    Then the Table Design window opens with Field Name, Field Type, Description and Field Properties in the bottom pane
    When I type BirdName as the first Field Name, select default Field Type Text [VARCHAR] and type a description
    Then Field Properties shows Entry Required no, Length 50, Default Value blank
    When I click the next row, enter BirdLength as Field Name, change Field Type to Number [Numeric] and type a description
    Then Field Properties shows Entry Required No, Length 50, Decimal Places 1
    When I click the next row, enter Dominant Color as Field Name, change Field Type to Text [VARCHAR] and type a description
    Then Field Properties shows Entry Required No, Length 50, Default Value blank
    When I click the Close button
    Then a dialog opens asking whether to save the changes
    When I click Yes to save the table design
    Then the Save As dialog opens
    When I type Bird as the Table Name and click OK
    Then the No primary key dialog opens
    When I click Yes on the No primary key dialog to create a primary key
    Then it returns to the Database window and the table named Bird appears in it
