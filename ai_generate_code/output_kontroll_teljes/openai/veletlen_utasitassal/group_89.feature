# Csoport: 89
# Feltetel: veletlen_utasitassal
# AI: OPENAI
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

Feature: OOXML Support and Functionality Testing

  Background:
    Given I need an apache.org account to get sample documents

  Scenario Outline: Check OOXML support with animation effects
    Given I open the sample document "<document_name>" in MS PowerPoint 2007
    When I play it by main menu (or press F5)
    Then I see the animation effect

    Examples:
      | document_name                                               |
      | FFCMS2007FFCSD_Animation_Blinds0020.pptx                  |
      | FFCMS2007FFCSD_Animation_Spin0010.pptx                     |
      | FFCMS2007FFCSD_Animation_75.pptx                           |
      | FFCMS2007FFCSD_Animation_Float0010.pptx                    |
      | FFCMS2007FFCSD_Animation_Spin0070.pptx                     |
      | FFCMS2007FFCSD_Animation_Transparency0020.pptx            |
      | FFCMS2007FFCSD_Animation_Teeter0010.pptx                  |
      | FFCMS2007FFCSD_Animation_Darken0010.pptx                  |
      | FFCMS2007FFCSD_Animation_Grow_55.pptx                     |
      | FFCMS2007FFCSD_Animation_Crawl0040.pptx                   |

  Scenario: Check OOXML(MS Word) support with comments
    Given I open the sample document "FFCMS2007FFCSW_Comment_forchart0000.docx" in MS Word 2007
    When I open it in AOO
    Then it can be opened successfully
    And I check the comments for chart in both applications and it displays same 

  Scenario: Verify horizontal alignment in cell properties
    Given I create a new spreadsheet
    When I input texts into a cell, then select the cell
    And I enter Text and Cell Properties dialog then activate Alignment tab page
    And I select an option from Horizontal list, then click OK button
    Then contents in cell are horizontally aligned

  Scenario: Create a form letter with mail merge
    Given I create a new writer document and choose Tools - Mail Merge Wizard
    When I select the current Writer document as the base for the mail merge document and click Next
    And I select Letter and click Next
    And I check the address list and match the data fields if necessary, then click Next
    And I create a salutation, deselect Insert personalized salutation box
    Then I click Next and Finish to create the mail merge
    And it should create form letter successfully

  Scenario: Check OOXML support with character shading
    Given I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx" in MS Word 2007
    When I open it in AOO
    Then it can be opened successfully
    And I check the character styles in both applications and it displays the same

  Scenario: Check footnotes and endnotes numbering support
    Given I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" in MS Word 2007
    When I open it in AOO
    Then it can be opened successfully
    And I check the bookmark as cross reference in both applications and it displays the same

  Scenario: Check functional properties for thousands separator
    Given I create a new spreadsheet
    When I input numbers into some cells, select the cells
    And I enter Format Cells dialog and activate Numbers tab
    Then it should display as expected

  Scenario: Verify negative numbers red property
    Given I create a new spreadsheet
    When I input numbers into some cells, select the cells
    And I enter Format Cells dialog and activate Numbers tab
    Then it should apply the specified number format with negative numbers displayed in red

  Scenario: Insert and modify AutoText
    Given I create a new text document
    When I select menu Edit - Auto Text
    Then the Auto Text dialog pops up
    And I select an Autotext entry, click Insert button
    And the auto text is inserted into the document

  Scenario: Data subtotals function
    Given I launch application and create a new spreadsheet document
    When I insert some data for subtotals
    And I select cell range for subtotals and click Data - Subtotals
    Then the Subtotal dialog appears

  Scenario: Enter and leave input fields in Writer
    Given I start AOO Writer
    When I create a new input field
    And I enter text in the text area
    Then I should be able to place the cursor inside and edit the input field content

  Scenario: Chart type adjustment
    Given I have created a sc document and input data
    When I select a range from the data and click Insert - Chart
    And I change the chart type to Bar
    Then the chart setting should not be lost after saving and reopening the document

  Scenario: Test TOC compatibility with previous OpenOffice
    Given I start AOO and open a previous sample file with TOC
    When I check the TOC and save as DOC format
    Then TOC should display well in AOO and MS Word 2003

  Scenario: Check high contrast schema in charts
    Given I create a new sc document and input data
    When I select input data and create a chart
    Then the chart should inherit high contrast schema

  Scenario: Test undo and redo for Position and Size in charts
    Given I create a chart in a new document
    When I change position and size properties
    And I use undo and redo
    Then the modifications should perform correctly

  Scenario: Generate and modify pie chart
    Given I create a SC document and input some data
    When I insert a pie chart with custom settings
    And I save and reload the document
    Then all settings and display should remain correct
