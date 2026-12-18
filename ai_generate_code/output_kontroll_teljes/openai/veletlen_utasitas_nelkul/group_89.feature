# Csoport: 89
# Feltetel: veletlen_utasitas_nelkul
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

Feature: OOXML Functionality and Features in AOO

  Background:
    Given the user has an Apache.org account to access sample documents

  Scenario: Check OOXML support with Blinds Vertical Direction Effect Extrance Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Blinds0020.pptx is opened in MS PowerPoint 2007
    When the user plays the animation effect
    Then the animation effect is displayed
    When the document is opened in AOO
    Then it can be opened successfully
    When the user plays the animation in AOO
    Then it displays the same animation as in MS PowerPoint

  Scenario: Verify text cell properties for numbers thousands separator
    Given a new spreadsheet is created
    When numbers are input into some cells
    And the cells are selected
    And the Format Cells dialog is opened and Numbers tab is active
    Then the category should be General by default
    And the Thousands separator checkbox should be disabled
    When the category is changed to Number, Percent, or Currency
    Then the Thousands separator checkbox should be enabled
    When the checkbox is checked
    Then the preview should update properly
    When the OK button is clicked
    Then the specified number format should be applied properly

  Scenario: Enable and leave an Input Field with cursor traveling
    Given AOO is opened
    When a new Input Field is created
    And text is entered in the text area
    Then the cursor can travel inside the Input Field

  Scenario: Check OOXML support with Spin Clockwise Direction Quarter Spin Amount Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0010.pptx is opened in MS PowerPoint 2007
    When the user plays the animation effect
    Then the animation effect is displayed
    When the document is opened in AOO
    Then it can be opened successfully
    When the user plays the animation in AOO
    Then it displays the same animation as in MS PowerPoint

  Scenario: Create a chart and insert title in a spreadsheet
    Given a new spreadsheet is created
    When data is entered and a chart is created
    Then the chart is inserted with a title

  Scenario: Check OOXML support with Comments (chart)
    Given the sample document FFCMS2007FFCSW_Comment_forchart0000.docx is opened in MS Word 2007
    When the comments for the chart are checked
    Then it displays the same as in MS Word

  Scenario: Check OOXML support with Wave Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_75.pptx is opened in MS PowerPoint 2007
    When the user plays the animation effect
    Then the animation effect is displayed
    When the document is opened in AOO
    Then it can be opened successfully
    When the user plays the animation in AOO
    Then it displays the same animation as in MS PowerPoint

  Scenario: Check OOXML support with Character Shade feature
    Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx is opened in MS Word 2007
    When the character styles are checked
    Then it displays the same as in MS Word

  Scenario: Create a form letter with mail merge
    Given a new Writer document is created
    When the Mail Merge Wizard is opened
    Then the current Writer document is selected as base
    When the address list is selected
    And the salutation is created
    Then the mail merge is completed successfully

  Scenario: Check OOXML support with Footnotes & Endnotes numbering
    Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
    When the bookmarks as cross references are checked
    Then it displays the same as in MS Word

  Scenario: Verify height of pull-down lists in Text and Cell Properties dialog
    Given a new spreadsheet is created
    When the Format Cells dialog is opened
    Then the heights of the pull-down lists should be correct

  Scenario: Verify horizontal alignment in Text and Cell Properties
    Given a new spreadsheet is created
    When texts are input into a cell
    And the Text and Cell Properties dialog is opened
    And an option from the Horizontal list is selected
    Then contents in the cell are horizontally aligned

  Scenario: Check OOXML support with Float Effect Extrance Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Float0010.pptx is opened in MS PowerPoint 2007
    When the user plays the animation effect
    Then the animation effect is displayed
    When the document is opened in AOO
    Then it can be opened successfully
    When the user plays the animation in AOO
    Then it displays the same animation as in MS PowerPoint

  Scenario: Check OOXML support with Alignment in Cell Style
    Given the sample document MS2007FFCSC_CellStyle_Alignment.xlsx is opened in MS Excel 2007
    When the alignment attributes are checked
    Then it displays the same as in MS Excel

  Scenario: Insert AutoText by button
    Given a new Text Document is created
    When the Auto Text dialog is opened
    And an AutoText entry is inserted
    Then the auto text is included in the document

  Scenario: Check OOXML support with 50% Amount Transparency Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Transparency0020.pptx is opened in MS PowerPoint 2007
    When the user plays the animation effect
    Then the animation effect is displayed
    When the document is opened in AOO
    Then it can be opened successfully
    When the user plays the animation in AOO
    Then it displays the same animation as in MS PowerPoint

  Scenario: Verify import of graphic bullets from MS Word 2003
    Given the sample file is opened in AOO
    When the default graphic bullet is checked
    Then it should be the same as MS Word 2003

  Scenario: Test insert break for table
    Given a new Writer document is created
    When a table is inserted and breaks are added
    Then the breaks are checked in the saved document

  Scenario: Check OOXML support with Spin CounterClockwise Direction Half Spin Amount Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0070.pptx is opened in MS PowerPoint 2007
    When the user plays the animation effect
    Then the animation effect is displayed
    When the document is opened in AOO
    Then it can be opened successfully
    When the user plays the animation in AOO
    Then it displays the same animation as in MS PowerPoint

  Scenario: Verify Negative Numbers Red in Numbers Formatting
    Given a new spreadsheet is created
    When numbers are input into some cells
    And the Format Cells dialog is opened
    Then the Negative numbers red checkbox should be enabled when the category is Number, Percent, or Currency

  Scenario: Create a bar normal chart in a spreadsheet
    Given a new spreadsheet is created
    When data is input and a chart is created
    Then a bar chart is created on the selected range

  Scenario: Check OOXML support with Black Color Teeter Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Teeter0010.pptx is opened in MS PowerPoint 2007
    When the user plays the animation effect
    Then the animation effect is displayed
    When the document is opened in AOO
    Then it can be opened successfully
    When the user plays the animation in AOO
    Then it displays the same animation as in MS PowerPoint

  Scenario: Check OOXML support with Underline style in Word
    Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened in MS Word 2007
    When the character styles are checked
    Then it displays the same as in MS Word

  Scenario: Check OOXML support with Darken Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Darken0010.pptx is opened in MS PowerPoint 2007
    When the user plays the animation effect
    Then the animation effect is displayed
    When the document is opened in AOO
    Then it can be opened successfully
    When the user plays the animation in AOO
    Then it displays the same animation as in MS PowerPoint

  Scenario: Check Writer Chart Wall Position and Size settings with undo/redo
    Given a new Text Document is created
    When a chart is created and the wall is selected
    Then the Position and Size dialog is displayed
    When values are changed in the dialog
    Then the changes can be undone and redone correctly

  Scenario: Check context menu wording when right-clicking a chart
    Given a new spreadsheet is created
    When a chart is input and right-clicked
    Then the UI wording is checked

  Scenario: Check OOXML support with Grow with Color Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_55.pptx is opened in MS PowerPoint 2007
    When the user plays the animation effect
    Then the animation effect is displayed
    When the document is opened in AOO
    Then it can be opened successfully
    When the user plays the animation in AOO
    Then it displays the same animation as in MS PowerPoint

  Scenario: Test TOC's compatibility with previous OpenOffice
    Given the sample file is opened successfully in AOO
    When the TOC is checked
    Then it should match the corresponding MS Word 2003 document

  Scenario: Check jumping TOC after saving and reopening
    Given a new Text Document with sections is created
    When a TOC is inserted
    Then moving to the TOC items should navigate correctly

  Scenario: Bubble chart inherits high contrast schema
    Given a new spreadsheet is created with data
    When a bubble chart is created with high contrast settings
    Then the chart should inherit the high contrast schema correctly

  Scenario: Create a pie chart with custom settings
    Given a new spreadsheet is created and data is inputted
    When a pie chart is inserted with custom settings
    Then the settings and display should be correct
    When the document is saved and reloaded
    Then the settings and display should remain correct

  Scenario: Check OOXML support with Crawl From Top Direction Effect Extrance Animation Effect
    Given the sample document FFFCMS2007FFCSD_Animation_Crawl0040.pptx is opened in MS PowerPoint 2007
    When the user plays the animation effect
    Then the animation effect is displayed
    When the document is opened in AOO
    Then it can be opened successfully
    When the user plays the animation in AOO
    Then it displays the same animation as in MS PowerPoint

  Scenario: Modify content of an Input Field 
    Given AOO is opened
    When the Fields dialog is accessed and User Field Variables are selected
    And edits are made inside an Input Field
    Then the edits should apply successfully

  Scenario: Create subtotals in a spreadsheet
    Given a new spreadsheet document is created
    When data for subtotals is entered
    And the subtotal function is used
    Then the subtotal results should be correctly displayed in the hierarchy
