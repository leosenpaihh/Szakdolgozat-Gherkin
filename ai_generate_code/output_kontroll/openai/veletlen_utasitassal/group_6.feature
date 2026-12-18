# Csoport: 6
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1811_Font_style.html
# Teszt: AOOTest-1937_Animation-Extrance-Blinds_Horizontal_Direction_Effect.html
# Teszt: AOOTest-1964_Footnotes_Endnotes_EndnotesPosition.html
# Teszt: AOOTest-81_TOCSettings-CustomTOCStyle.html
# Teszt: AOOTest-339_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-1948_Cross_reference_heading.html
# Teszt: AOOTest-1949_Cross_reference_NumberedItem.html
# Teszt: AOOTest-293_Chart_Context_Contrast_schema_is_inherited.html
# Teszt: AOOTest-1961_Footnotes_Endnotes_chart.html
# Teszt: AOOTest-1804_Character_scale.html
# Teszt: AOOTest-1821_Animation-Emphasis-Basic-Complementary_Color_Effect.html
# Teszt: AOOTest-718_Extend_Text__Cell_Properties_Alignment_Horizontal.html
# Teszt: AOOTest-1788_Animation-Emphasis-Basic-Color_Wave_Effect.html
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-1805_Character_shade.html
# Teszt: AOOTest-1785_Animation-Emphasis-Basic-Brush_Color_Effect.html
# Teszt: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-1968_Footnotes_Endnotes_numbering.html
# Teszt: AOOTest-1966_Footnotes_Endnotes_graphic.html
# Teszt: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
# Teszt: AOOTest-310_WindowsChart_AsianTypography_highcontrast_schema_is_inherited.html
# Teszt: AOOTest-1836_Animation-Emphasis-Basic-Darken_Effect.html
# Teszt: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html
# Teszt: AOOTest-1783_Character_border.html
# Teszt: AOOTest-349_Sort_Options_Range_contains_column_labels.html
# Teszt: AOOTest-336_1M_Rows_Sort_Options_Multiple_settings.html
# Teszt: AOOTest-170_PureText-Outline_Effect.html
# Teszt: AOOTest-1977_Animation-Extrance-Crawl_From_Top_Direction_Effect.html

Feature: OOXML Support and Document Handling in AOO

  Background:
    Given the user has an apache.org account to access sample documents

  Scenario Outline: Check OOXML support for various features in AOO
    Given the user opens "<sample_document>" in "<application>"
    When the user plays the document
    Then it displays the same effect as in "<application>"

    Examples:
      | sample_document                                       | application          |
      | FFCMS2007FFCSW_CharacterStyle_FontStyle0000.docx    | MS Word 2007        |
      | FFCMS2007FFCSD_Animation_Blinds0010.pptx             | MS PowerPoint 2007  |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx        | MS Word 2007        |
      | FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx | MS PowerPoint 2007  |
      | FFCMS2007FFCSD_Animation_Darken0010.pptx             | MS PowerPoint 2007  |
      | FFCMS2007FFCSD_Animation_Transparency0040.pptx       | MS PowerPoint 2007  |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx        | MS Word 2007        |
      | FFCMS2007FFCSD_Animation_Crawl0040.pptx              | MS PowerPoint 2007  |
      | FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx | MS Word 2007      |
      | FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx | MS Word 2007      |
      | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx | MS Word 2007      |
      | FFCMS2007FFCSD_Animation_50.pptx                     | MS PowerPoint 2007  |
      
  Scenario: Verify Custom TOC styles have same appearance in AOO and MS Word 2003
    Given the user downloads a sample file locally
    When the user opens the sample file in AOO
    Then the sample file should be opened successfully
    And the TOC on the first page should be the same as that in MS Word 2003
    And the user saves it as DOC format and closes the file
    And the user reopens the new saved DOC file in MS Word 2003
    Then the TOC display should match the original document in MS Word 2003

  Scenario: Verify sorting functionality in spreadsheet application
    Given the user launches the spreadsheet application and creates a new sc document
    When the user inputs some data and clicks on Data -> Sort
    Then the sort dialog pops up
    And the user selects an item in 'Sort by' list and chooses 'Ascending'
    And verifies that the data is sorted by the selected item ascending

  Scenario: Verify that text and cell properties alignment can be applied in AOO
    Given the user creates a new spreadsheet
    When the user inputs text into a cell and selects the cell
    And the user enters the Text and Cell Properties dialog
    And selects a horizontal alignment option
    Then the contents in the cell should be aligned accordingly

  Scenario: Verify the behavior of undo and redo in spreadsheet sorting
    Given the user performs several undo and redo actions
    Then the actions should work correctly

  Scenario: Ensure saved document retains sorting
    Given the user saves and closes the document
    When the user reopens the document
    Then the sort should not be lost

  Scenario: Validate high contrast scheme inherits for chart in AOO
    Given the user goes to Control Panel -> Accessibility Options and selects 'Use High Contrast'
    When the user creates a new sc document, generates data, and creates a chart
    Then the chart and its elements should inherit the high contrast settings

  Scenario: Verify that Character Borders can be displayed correctly
    Given the user opens a document with character borders in AOO
    When the user checks the character styles
    Then it should display the same between MS Word and AOO Writer

  Scenario: Check for proper handling of footnotes and endnotes in AOO
    Given the user opens various documents in AOO
    When the user checks footnotes and endnotes
    Then it displays the same content in AOO as in MS Word

  Scenario: Ensure the correct display of formatting effects after saving and reopening
    Given the user inputs some text and sets outline effects
    When the user saves to ODT and DOC formats, closes and reopens
    Then the text outline effects should match the settings

  Scenario: Verify correct display of High Contrast schemes in AOO for Asian Typography
    Given the user goes to Control Panel -> Accessibility Options and selects 'Use High Contrast'
    When the user opens and edits a chart title in the Asian Typography page
    Then it should inherit the high contrast scheme correctly

  Scenario: Validate sorting options and behaviors for multiple settings in AOO
    Given the user creates a sc document
    When the user inputs data and performs sorting multiple times
    Then the sorting should be retained across sessions without loss

  Scenario: Validate animated effects in OOXML presentations converted to AOO
    Given the user opens a presentation document in AOO
    When the user plays the animation
    Then it should display the same effect compared to MS PowerPoint

  Scenario: Verify proper behavior of subtotal calculations in AOO
    Given the user selects an area in the spreadsheet for subtotals
    When the user sets the subtotal options
    Then the subtotal results should display correctly with the specified group options

  Scenario: Ensure functionality for Character Scale effects is retained after saving in AOO
    Given the user opens a character scaling document in AOO
    When the user checks the character styles
    Then it displays the same between MS Word and AOO Writer

  Scenario: Check for consistent behavior in high contrast schemes throughout various components
    Given the user tests various chart components under the High Contrast scheme
    When the user performs modifications
    Then it should maintain and reflect the high contrast settings consistently across the UI components
