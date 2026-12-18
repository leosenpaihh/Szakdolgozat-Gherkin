# Csoport: 1
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-1963_Footnotes_Endnotes_CustomMark.html
# Teszt: AOOTest-1943_Cross_referencebookmark.html
# Teszt: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html
# Teszt: AOOTest-1810_Font_size.html
# Teszt: AOOTest-399_Support_1024ColumnsData_-_Validity_-_Criteria_-Date_-_greater_than.html
# Teszt: AOOTest-625_AutoText_-_Insert_AutoText_by_Shortcut.html
# Teszt: AOOTest-1936_Animation-Extrance-Float_in_Float_Up_Direction_Effect.html
# Teszt: AOOTest-1803_Character_position.html
# Teszt: AOOTest-1820_Animation-Emphasis-Basic-Blink_Effect.html
# Teszt: AOOTest-1816_Underline_style.html
# Teszt: AOOTest-651_Writer_Chart_Title_Format_DLG_Transparency.html
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-721_Chart_Bubble_High_Contrast_schema_is_inherited.html
# Teszt: AOOTest-647_Writer_Chart_Title_Format_DLG_Area.html
# Teszt: AOOTest-1831_Column_with_SmartArt.html
# Teszt: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html
# Teszt: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
# Teszt: AOOTest-209_List_Style-Level_10-add_Paragraph_style.html
# Teszt: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
# Teszt: AOOTest-1779_Animation-Emphasis-Basic-Change_Font_Style_Effect.html
# Teszt: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
# Teszt: AOOTest-1974_Animation-Extrance-Crawl_From_Bottom_Direction_Effect.html
# Teszt: AOOTest-343_Sort_Options_Custom_sort_order_Predefined_in_preferences_New_list.html
# Teszt: AOOTest-1790_Animation-Emphasis-Basic-Shimmer_Effect.html
# Teszt: AOOTest-1837_Animation-Emphasis-Basic-Desaturate_Effect.html
# Teszt: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html

Feature: AOO test cases

  Background:
    Given the user has an apache.org account to access sample documents

  Scenario Outline: Open and validate documents in AOO
    Given the user opens the sample document "<document>" in "<application>"
    Then it can be opened successfully
    And it displays the same content between "<application>" and AOO Writer

    Examples:
      | document                                                | application       |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx         | MS Word 2007      |
      | FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx      | MS Word 2007      |
      | FFCMS2007FFCSD_Animation_Ascend0010.pptx              | MS PowerPoint 2007|
      | FFCMS2007FFCSD_Animation_Blink0010.pptx               | MS PowerPoint 2007|
      | FFCMS2007FFCSD_Animation_CharacterPosition0000.docx   | MS Word 2007      |
      | FFCMS2007FFCSD_Animation_Transparency0030.pptx        | MS PowerPoint 2007|
      | FFCMS2007FFCSD_Animation_Crawl0010.pptx               | MS PowerPoint 2007|
      | FFCMS2007FFCSD_Animation_60.pptx                       | MS PowerPoint 2007|
      | FFCMS2007FFCSD_Animation_Desaturate0010.pptx          | MS PowerPoint 2007|
      | FFCMS2007FFCSD_Animation_Blink0010.pptx                | MS PowerPoint 2007|
      | FFCMS2007FFCSD_Animation_25.pptx                       | MS PowerPoint 2007|
      | FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx | MS Word 2007      |
      | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx| MS Word 2007      |
      | FFCMS2007FFCSD_Animation_60.pptx                       | MS PowerPoint 2007|
      | MS2007FFCSW_CrossReference_Bookmark0000.docx         | MS Word 2007      |
      | FFCMS2007FFCSD_Animation_Blink0010.pptx               | MS PowerPoint 2007|
      
  Scenario: Apply Graphic style to paragraphs
    Given a new text document
    When the user inputs some paragraphs
    And the user moves to one paragraph and selects "Format -> Bullets and Numbering -> Graphics"
    Then the graphic style is applied to the paragraph
    When the user reopens the Bullets and Numbering dialog, selects another graphic style, and clicks OK
    Then the new graphic style is applied to the paragraph
    When the user selects multiple paragraphs and applies the graphic style
    Then the graphic style is applied to the paragraphs
    When the user applies a different graphic to other paragraphs
    Then the graphic styles are applied to the paragraphs

  Scenario: Check footnotes and endnotes with custom marks
    Given the user opens the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" in MS Word 2007
    When the user checks the bookmark as cross-reference
    Then it displays the same content in AOO Writer

  Scenario: Use native characters in number format code
    Given new a spreadsheet
    When the user enters a decimal into one cell, then selects the cell
    And enters 'Format Cells' dialog and activates the Numbers tab
    Then the category should be General as default, and the Format code field should be disabled
    When the user changes the category
    Then the default format in the format list is selected, and the related format code displays in the Format code field
    When the user enters a custom format code
    Then the customized format code should be applied correctly

  Scenario: Validate font size in AOO
    Given the user opens the sample document "FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx" in MS Word 2007
    When the user checks character styles
    Then it displays the same styles between MS Word and AOO Writer

  Scenario: Set date validity criteria
    Given the user creates a new spreadsheet and selects a cell range
    When the user goes to 'Data -> Validity' and selects 'Date'
    Then the validity dialog should close without issues
    When the user inputs dates within the criteria
    Then the appropriate dialog messages should appear

  Scenario: Insert AutoText via shortcut
    Given a new text document
    When the user inputs "ELE1" and presses F3
    Then the auto text is inserted into the document
    When the user uses Ctrl+F3 to open the Auto Text dialog
    Then the auto text is inserted from the dialog

  Scenario: Validate animated entrance effects
    Given the user opens the sample document "FFCMS2007FFCSD_Animation_Ascend0010.pptx" in MS PowerPoint 2007
    When the user plays the animation
    Then it displays the same effect in AOO Impress

  Scenario: Validate underline styles in documents
    Given the user opens the sample document "FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx" in MS Word 2007
    When the user checks character styles
    Then it displays the same underline styles in AOO Writer

  Scenario: Format Chart Title using Transparency
    Given a new text document
    When the user creates a chart and chooses to add a title
    Then the dialog for titles should open correctly
    When the user adjusts transparency in the title format dialog
    Then the changes should apply correctly

  Scenario: Validate TOC settings for built-in formats
    Given a new text document
    When the user checks the TOC against MS Word 2003
    Then the TOC should be the same
    When the user updates the TOC
    Then it should remain the same after the update

  Scenario: Verify custom sort order in preferences
    Given the user adds custom sort order in preferences
    When the user sorts data in the document
    Then data should sort according to the custom order
    When the user saves and reopens the document
    Then the sort order should persist

  Scenario: Validate animation effects such as shimmer
    Given the user opens the sample document "FFCMS2007FFCSD_Animation_60.pptx" in MS PowerPoint 2007
    When the user plays the animation
    Then the effect should display the same in AOO Impress

  Scenario: Validate chart context menu with drawing objects
    Given a new spreadsheet and data for chart creation
    When the user inserts a drawing object in the chart area
    Then the context menu should pop up correctly
    When the user modifies the drawing object via context menu
    Then the changes should apply correctly

  Scenario: Validate character position in documents
    Given the user opens the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx" in MS Word 2007
    When the user checks character positions
    Then it displays the same positions in AOO Writer

  Scenario: Validate transparency tab in chart wall
    Given a new text document
    When the user creates a chart and accesses the Chart Wall dialog
    Then the Transparency tab should be available for adjustments 
    When the user makes changes
    Then all changes should apply correctly
