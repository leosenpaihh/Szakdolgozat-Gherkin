# Csoport: 13
# Feltetel: veletlen_utasitassal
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

Feature: Apache OpenOffice Testing

  Scenario: Export Graphic Bullets to MS Word 2003
    Given I open a sample document containing graphic bullets with AOO
    When I go to page 6 and insert text between bullets of different levels
    Then bullets should be added automatically
    When I modify a graphic bullet and delete one
    Then the modifications and deletions should be successful
    And I undo and redo all steps successfully
    And I save the file as a .doc, reopen it with AOO, and verify the bullets display correctly
    And I reopen the file with MS Word 2003 and verify the bullets display correctly

  Scenario Outline: Verify OOXML Animation Effects
    Given I have the sample file "<file>"
    When I open the file in MS PowerPoint 2007 and view the animation effect
    And I open the same file in AOO
    Then the animation effect in AOO Impress should match MS PowerPoint
    Examples:
      | file |
      | FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx |
      | FFCMS2007FFCSD_Animation_GrowShrink0110.pptx |
      | FFCMS2007FFCSD_Animation_15.pptx |
      | FFCMS2007FFCSD_Animation_Diamond0010.pptx |
      | FFCMS2007FFCSD_Animation_60.pptx |
      | FFCMS2007FFCSD_Animation_Spin0050.pptx |
      | FFCMS2007FFCSD_Animation_EaseIn0010.pptx |

  Scenario Outline: Verify OOXML Character and Comment Styles
    Given I have the sample document "<file>"
    When I open the file in MS Word 2007
    And I open the same file in AOO
    Then the formatting in AOO Writer should match MS Word
    Examples:
      | file |
      | FFCMS2007FFCSW_Comment_numbering0000.docx |
      | FFCMS2007FFCSW_CharacterStyle_Font0000.docx |
      | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx |

  Scenario: Recalculate Subtotals when Source Data Changes
    Given I create a new spreadsheet and insert data for Subtotals
    When I select the cell range and click Data then Subtotals
    And I configure the group and calculation settings
    Then the subtotal result is displayed in hierarchy
    When I change the values in the source data cells
    Then the subtotal results are recalculated and refreshed

  Scenario: TOC Entries Structure and Type
    Given I create a new text document with 3 paragraphs applied with heading styles
    When I insert a TOC and modify the structure via Entries tab
    Then the TOC should reflect the modified fill characters and styles
    When I edit the TOC and apply different styles to structure buttons
    Then changes should be applied successfully

  Scenario: TOC Protection and Levels
    Given I create a text document with 10 paragraphs applied with Heading 1-10 styles
    When I insert a TOC without protection
    Then I can modify the TOC content
    When I edit the TOC settings to enable protection and limit levels to 5
    Then the TOC content should be protected from manual changes

  Scenario: TOC Settings with Extra Content
    Given I open a sample document with a TOC
    When I compare the TOC with the MS Word 2003 version
    Then the TOC in AOO should match the MS Word version
    When I save the file as DOC and reopen it in AOO
    Then the TOC should display correctly
    And I save as ODT and verify the TOC remains identical

  Scenario: Table of Objects Generation
    Given I create a new text document and insert multiple objects with captions
    When I use the Indexes and Tables dialog to insert a Table of Objects
    Then the table should be generated displaying the objects and their captions

  Scenario: Validity Cell Range Selection
    Given I launch the application and create a spreadsheet
    When I open the Data Validity dialog and switch to the Criteria tab
    And I select the Cell range field
    And I drag to select a range in the spreadsheet
    Then the selection should be indicated correctly and reflected in the dialog

  Scenario: Chart Legend Position and Size Undo Redo
    Given I create a text document and a chart
    When I change the legend position and size
    And I press Reset to revert changes
    And I apply changes and press OK
    And I perform Undo and Redo actions
    Then the changes should be correctly applied, undone, and redone

  Scenario: Line Break Insertion and Deletion
    Given I start AOO Writer
    When I input text and a line break
    And I delete the line break
    Then the lines should be merged
    And I save as ODT and DOC to verify the operation is persisted

  Scenario: Create Database Table in Design View
    Given I launch AOO and open an existing database
    When I click Tables and Create Table in Design View
    And I define fields for BirdName, BirdLength, and Dominant Color
    And I close and save the table as "Bird"
    And I confirm the primary key creation
    Then the table should appear in the Database window
