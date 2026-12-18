# Csoport: 89
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1938_Animation-Extrance-Blinds_Vertical_Direction_Effect.html
# Teszt: AOOTest-290_Extend_Text__Cell_Properties_Numbers_Thousands_separator.html
# Teszt: AOOTest-2017_Text_Input_Field-Enter_Leaving_Input_Fields.html
# Teszt: AOOTest-1852_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Quarter_Spin_Amount_Effect.html
# Teszt: AOOTest-308_KeyBoardChart_AsianTypography.html
# Teszt: AOOTest-1896_Comments_chart.html
# Teszt: AOOTest-1818_Animation-Emphasis-Basic-Wave_Effect.html
# Teszt: AOOTest-1805_Character_shade.html
# Teszt: AOOTest-2186_Creat_a_Form_Letter_with_a_new_document.html
# Teszt: AOOTest-1968_Footnotes_Endnotes_numbering.html
# Teszt: AOOTest-271_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_and_Cell_Properties_SC.html
# Teszt: AOOTest-718_Extend_Text__Cell_Properties_Alignment_Horizontal.html
# Teszt: AOOTest-1998_Animation-Extrance-Float_Effect.html
# Teszt: AOOTest-1762_Alignment.html
# Teszt: AOOTest-624_AutoText_-_Insert_AutoText_by_button.html
# Teszt: AOOTest-1913_Animation-Emphasis-Basic-50_Amount_Transparency_Effect.html
# Teszt: AOOTest-242_Graphic_Bullet-default.html
# Teszt: AOOTest-104_Table-Insert_Break.html
# Teszt: AOOTest-1879_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Half_Spin_Amount_Effect.html
# Teszt: AOOTest-287_Extend_Text__Cell_Properties_Numbers_Negative_numbers_red.html
# Teszt: AOOTest-739_Adjust_chart_Chart_type_Bar_Normal.html
# Teszt: AOOTest-1910_Animation-Emphasis-Basic-Black_Color_Teeter_Effect.html
# Teszt: AOOTest-1834_Column_with_WordArt.html
# Teszt: AOOTest-1836_Animation-Emphasis-Basic-Darken_Effect.html
# Teszt: AOOTest-653_Writer_Chart_Wall_PositionAndSize_DLG_UNDO_REDO.html
# Teszt: AOOTest-306_UI_wording_Context_Menu_SC_Right_click_a_chart.html
# Teszt: AOOTest-1789_Animation-Emphasis-Basic-Grow_with_Color_Effect.html
# Teszt: AOOTest-182_TOC-Compatibility-OldOpenOffice.html
# Teszt: AOOTest-659_Default_jumping_TOC--Save_and_open_for_TOC.html
# Teszt: AOOTest-299_Chart_Net_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-1569_create_a_pie_chart_with_custom_settings.html
# Teszt: AOOTest-1977_Animation-Extrance-Crawl_From_Top_Direction_Effect.html
# Teszt: AOOTest-2023_User_Variable_Input_Field-Edit_content_input_Fields.html
# Teszt: AOOTest-363_Data-Subtotals_Function_Sum.html

Feature: Animation Effect Support

  Scenario Outline: Verify OOXML animation effects in AOO
    Given I have a sample document "<document>" from the Apache SVN repository
    When I open the document in MS PowerPoint 2007
    And I play the animation
    And I open the document in AOO
    Then it opens successfully
    And playing the animation in AOO displays the same effect as in MS PowerPoint

    Examples:
      | document                                 |
      | FFCMS2007FFCSD_Animation_Blinds0020.pptx |
      | FFCMS2007FFCSD_Animation_Spin0010.pptx   |
      | FFCMS2007FFCSD_Animation_ 75.pptx        |
      | FFCMS2007FFCSD_Animation_Float0010.pptx  |
      | FFCMS2007FFCSD_Animation_Transparency0020.pptx |
      | FFCMS2007FFCSD_Animation_Spin0070.pptx   |
      | FFCMS2007FFCSD_Animation_Teeter0010.pptx |
      | FFCMS2007FFCSD_Animation_Darken0010.pptx |
      | FFCMS2007FFCSD_Animation_ 55.pptx        |
      | FFFCMS2007FFCSD_Animation_Crawl0040.pptx |

Feature: Spreadsheet Cell Properties

  Scenario Outline: Verify thousands separator settings for cell categories
    Given a new spreadsheet document
    When I input numbers into cells and select them
    And I enter the Format Cells dialog and access the Numbers tab
    And I change the category to "<category>"
    Then the Thousands separator check box should be "<status>"
    And checking the box should update the preview properly
    And clicking OK should apply the format with the correct separator

    Examples:
      | category | status   |
      | Number   | enabled  |
      | Percent  | enabled  |
      | Currency | enabled  |
      | General  | disabled |

  Scenario: Verify horizontal alignment in spreadsheet
    Given a new spreadsheet document
    When I input text into a cell
    And I enter Text and Cell Properties and access the Alignment tab
    And I select a horizontal alignment option
    Then the content in the cell is horizontally aligned
    And the change persists after saving and reopening

Feature: Writer Document Field Functionality

  Scenario: Verify Input Field cursor behavior and formatting
    Given I have started AOO Writer
    When I insert an Input field via Fields Others
    Then cursor traveling is possible at the beginning and end of the field
    And entering and leaving the field indicates selection via a bounding rectangle
    And I can edit content, apply formatting, and insert line breaks within the field
    And undo and redo operations work correctly
    And the document saves and loads with fields intact

Feature: Compatibility and Miscellaneous Features

  Scenario: Verify OOXML Comment and Formatting support
    Given I have a sample document "<document>"
    When I open it in the source application and then in AOO
    Then it displays the same between the source application and AOO

    Examples:
      | document                                 |
      | FFCMS2007FFCSW_Comment_forchart0000.docx |
      | FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | MS2007FFCSC_CellStyle_Alignment.xlsx |
      | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx |

  Scenario: Verify Chart creation and modification
    Given a new spreadsheet document with data
    When I create a chart using the data
    And I modify chart settings like position, size, or type
    Then the changes are applied correctly
    And undo and redo operations function as expected
    And settings are preserved after save and reload

  Scenario: Verify Mail Merge Wizard functionality
    Given a new writer document
    When I open the Mail Merge Wizard
    And I select the current document, letter type, and address list
    And I configure salutation and finish the wizard
    Then a form letter is created successfully

  Scenario: Verify TOC compatibility and functionality
    Given a document with a Table of Contents
    When I save and reopen the document in different formats
    Then the TOC remains consistent and functional
    And clicking a TOC item jumps to the correct page

  Scenario: Verify Table break insertion
    Given a new writer document
    When I insert a table and apply various column/page breaks
    Then the breaks are applied successfully
    And the formatting is preserved after saving to ODT and DOC formats
