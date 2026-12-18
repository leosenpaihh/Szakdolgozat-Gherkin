# Csoport: 13
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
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

Feature: Graphic Bullet Export Multilevel
  Scenario: Export document containing graphic bullets to MS Word 2003
    Given I have a symphony document containing graphic bullets
    When I open the sample file with AOO
    Then it can be opened and all bullets display well
    When I go to page 6 and insert text between two lines with different level graphic bullets
    Then the bullet is added automatically
    When I select different level graphic bullets and modify their format
    Then the bullets are modified successfully
    When I select and delete different level graphic bullets
    Then the bullets are deleted successfully
    When I undo and redo all previous steps
    Then the undo and redo actions are successful
    When I save the file as a .doc and reopen it with AOO
    Then the graphic bullets display correctly
    When I close the file and reopen it with MS Word 2003
    Then the graphic bullets display correctly

Feature: Comments Numbering
  Scenario: Check OOXML(MS Word) support for comments numbering
    Given I have a sample document FFCMS2007FFCSW_Comment_numbering0000.docx
    When I open the document in MS Word 2007
    And I open the document in AOO
    Then the document opens successfully
    And the bullet text in comments displays the same in AOO as in MS Word

Feature: Data Subtotals
  Scenario: Recalculate subtotals when source data changes
    Given a new spreadsheet document with data for subtotals
    When I select the cell range for subtotals
    And I click Data, Subtotals
    Then the Subtotal dialog appears
    When I select a column to group by
    And I select a column to calculate subtotals for
    And I select a function and click OK
    Then the subtotal result is displayed in hierarchy
    When I change values in source data cells
    Then the subtotal results are recalculated and refreshed

Feature: Animation Emphasis Basic Style
  Scenario: Check OOXML(MS PowerPoint) support for Style Emphasis Basic Animation
    Given I have a sample document FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx
    When I open it in MS PowerPoint 2007 and play the animation
    And I open it in AOO
    Then it opens successfully
    When I play the animation in AOO
    Then the display is the same as in MS PowerPoint

Feature: TOC Entries Structures
  Scenario: Modify TOC entries and structure
    Given a new Text Document
    When I input 3 paragraphs and apply Heading 1-3 styles
    And I select Insert, Indexes and Tables, Indexes and Tables
    And I select the Entries tab and Level 1
    And I click T button in Structure and change Fill character to _ and click OK
    Then the TOC is inserted with _ as the tab stop
    When I edit the TOC and apply other styles to structures
    Then the update is successful

Feature: Font Name
  Scenario: Check OOXML(MS Word) support for Font name
    Given I have a sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx
    When I open it in MS Word 2007
    And I open it in AOO
    Then it opens successfully
    And the character styles display the same in AOO as in MS Word

Feature: UI Wording Context Menu
  Scenario: Check UI wording when right clicking a chart
    Given a new Text Document
    When I input a chart and right click it
    Then the UI wording should be verified

Feature: Animation Emphasis Grow Shrink
  Scenario: Check OOXML(MS PowerPoint) support for Grow Shrink Animation
    Given I have a sample document FFCMS2007FFCSD_Animation_GrowShrink0110.pptx
    When I open it in MS PowerPoint 2007 and play the animation
    And I open it in AOO
    Then it opens successfully
    When I play the animation in AOO
    Then the display is the same as in MS PowerPoint

Feature: TOC Table of Contents
  Scenario: Configure TOC protection and levels
    Given a new Text Document
    When I input 10 paragraphs with Heading 1-10 styles
    And I select Insert, Indexes and Tables
    And I input a title and select Table of Contents with Protected against manual changes checked
    Then the TOC is inserted
    When I edit the TOC and check Protected against manual changes and set Evaluate to level to 5
    Then I cannot modify the TOC content

Feature: Graphic Bullet Export Customized
  Scenario: Export symphony document with customized graphic bullets to MS Word
    Given I have a symphony document with customized bullets
    When I open the file and check all bullets
    And I insert text between lines with customized bullets
    Then bullets are added automatically
    When I modify and delete customized bullets
    Then the changes are successful
    When I save as .doc and open in MS Word 2003
    Then bullets display correctly
    When I reopen in symphony
    Then bullets display correctly

Feature: TOC Settings Extra Content
  Scenario: Update TOC for new headings
    Given I have a sample document
    When I open the file in AOO
    Then the TOC is the same as in MS Word 2003
    When I save as DOC and reopen in AOO
    Then the TOC matches MS Word 2003
    When I reopen the saved DOC in MS Word 2003
    Then the TOC displays correctly
    When I save the original as ODT and reopen in AOO
    Then the TOC matches MS Word 2003

Feature: TOC Table of Objects
  Scenario: Create a Table of Objects
    Given a new text document
    When I insert objects with names and captions
    And I select Insert, Indexes and Tables
    And I select Table of Objects from Type combo box
    And I check object types and click OK
    Then the Table of Objects is inserted

Feature: Animation Emphasis Font Color
  Scenario: Check OOXML(MS PowerPoint) support for Font Color Effect
    Given I have a sample document FFCMS2007FFCSD_Animation_15.pptx
    When I open it in MS PowerPoint 2007 and play the animation
    And I open it in AOO
    Then it opens successfully
    When I play the animation in AOO
    Then the display is the same as in MS PowerPoint

Feature: Animation Entrance Diamond Shape
  Scenario: Check OOXML(MS PowerPoint) support for Diamond Shape Entrance
    Given I have a sample document FFCMS2007FFCSD_Animation_Diamond0010.pptx
    When I open it in MS PowerPoint 2007 and play the animation
    And I open it in AOO
    Then it opens successfully
    When I play the animation in AOO
    Then the display is the same as in MS PowerPoint

Feature: Function Validity Multiple Cell Range
  Scenario: Select multiple cell ranges in Validity dialog
    Given a new spreadsheet document
    When I click Data, Validity
    And I select Cell range from Allow
    And I drag to select a target cell range
    Then the selection is indicated by a blue solid line
    When I switch back to Validity and click OK
    Then a message box appears

Feature: Animation Emphasis Shimmer
  Scenario: Check OOXML(MS PowerPoint) support for Shimmer Effect
    Given I have a sample document FFCMS2007FFCSD_Animation_60.pptx
    When I open it in MS PowerPoint 2007 and play the animation
    And I open it in AOO
    Then it opens successfully
    When I play the animation in AOO
    Then the display is the same as in MS PowerPoint

Feature: Animation Emphasis Spin Clockwise
  Scenario: Check OOXML(MS PowerPoint) support for Spin Clockwise Effect
    Given I have a sample document FFCMS2007FFCSD_Animation_Spin0050.pptx
    When I open it in MS PowerPoint 2007 and play the animation
    And I open it in AOO
    Then it opens successfully
    When I play the animation in AOO
    Then the display is the same as in MS PowerPoint

Feature: Writer Chart Legend Position and Size
  Scenario: Validate Undo and Redo for Chart Legend Position
    Given a new text document with a chart
    When I select the legend and choose Position and Size
    And I change the Position X and Y values
    And I press Reset
    Then the changes return to initial values
    When I apply new Position X and Y values and press OK
    Then the dialog closes
    When I undo and redo the changes
    Then the actions are performed correctly

Feature: Character Border
  Scenario: Check OOXML(MS Word) support for Character border
    Given I have a sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx
    When I open it in MS Word 2007
    And I open it in AOO
    Then it opens successfully
    And the character styles display the same in AOO as in MS Word

Feature: Animation Entrance Ease In
  Scenario: Check OOXML(MS PowerPoint) support for Ease In Effect
    Given I have a sample document FFCMS2007FFCSD_Animation_EaseIn0010.pptx
    When I open it in MS PowerPoint 2007 and play the animation
    And I open it in AOO
    Then it opens successfully
    When I play the animation in AOO
    Then the display is the same as in MS PowerPoint

Feature: Manual Line Breaks
  Scenario: Insert and delete line breaks
    Given AOO Writer is started
    When I input text with line breaks
    And I delete the line break
    Then the strings join correctly
    When I save as ODT and DOC
    Then the operations are successful

Feature: Create Table in Design View
  Scenario: Create a new database table in Design View
    Given the Database Wizard is open
    When I open an existing database file
    And I select Create Table in Design View
    And I add fields BirdName, BirdLength, and Dominant Color
    And I close the design view and save as "Bird"
    And I confirm to create a primary key
    Then the table "Bird" appears in the Database window
