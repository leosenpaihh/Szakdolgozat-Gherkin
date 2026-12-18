# Csoport: 89
# Feltetel: veletlen_utasitas_nelkul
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

Feature: AOO Test Cases

  Scenario: AOOTest-1938 Animation Extrance Blinds Vertical Direction Effect
    Given I have an apache.org account
    When I open the sample document FFCMS2007FFCSD_Animation_Blinds0020.pptx in MS PowerPoint 2007
    And I play it by main menu or press F5 to see the animation effect
    And I open it in AOO
    Then It can be opened successfully
    And I play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-290 Extend Text Cell Properties Numbers Thousands separator
    Given I have a new spreadsheet
    When I input numbers into some cells and select them
    And I enter Format Cells dialog and activate Numbers tab
    Then Category should be General by default and Thousands separator check box disabled
    When I change category to Number, Percent or Currency
    Then Thousands separator check box is enabled
    When I check on Thousands separator check box
    Then Preview in preview field should update properly
    When I click OK button
    Then Specified number format should be applied properly
    When I save and close the file
    And I open the file
    Then File should be saved properly

  Scenario: AOOTest-2017 Text Input Field Enter Leaving Input Fields
    Given I start AOO Writer
    When I create a new field by "Create->Field->Others..."
    And I type the text for help tip and click Insert and OK
    Then The reference was inserted in Frame successfully
    When I enter the text in the text area
    Then Cursor traveling is possible at the beginning of the Input Field
    When the cursor is inside the Input Field
    Then Entering and Leaving an Input Field will be indicated by drawing a bounding rectangle

  Scenario: AOOTest-1852 Animation Emphasis Basic Spin Clockwise Direction Quarter Spin Amount Effect
    Given I have an apache.org account
    When I open the sample document FFCMS2007FFCSD_Animation_Spin0010.pptx in MS PowerPoint 2007
    And I play it by main menu or press F5 to see the animation effect
    And I open it in AOO
    Then It can be opened successfully
    And I play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-308 KeyBoardChart AsianTypography
    Given I have a spreadsheet document with data and a chart with a title
    When I enter edit mode of the chart
    And I select the title and choose format title from context menu
    And I go to Asian Typography page
    And I press tab or press ALt+s
    Then Check box Apply spacing between Asian, Latin and Complex text cells could be selected

  Scenario: AOOTest-1896 Comments chart
    Given I have an apache.org account
    When I open the sample document FFCMS2007FFCSW_Comment_forchart0000.docx in MS Word 2007
    And I open it in AOO
    Then It can be opened successfully
    And The display in AOO Writer is the same with MS Word

  Scenario: AOOTest-1818 Animation Emphasis Basic Wave Effect
    Given I have an apache.org account
    When I open the sample document FFCMS2007FFCSD_Animation_75.pptx in MS PowerPoint 2007
    And I open it in AOO
    Then It can be opened successfully
    And I play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1805 Character shade
    Given I have an apache.org account
    When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx in MS Word 2007
    And I open it in AOO
    Then It can be opened successfully
    And It displays same between MS Word and AOO Writer

  Scenario: AOOTest-2186 Creat a Form Letter with a new document
    Given I open a writer document
    When I choose Tools - Mail Merge Wizard
    And I select the current Writer document and click Next
    And I select Letter and click Next
    And I select the address list and click Next
    And I deselect Insert personalized salutation and select General salutation
    And I click Next and Finish
    Then Create form letter successfully

  Scenario: AOOTest-1968 Footnotes Endnotes numbering
    Given I have an apache.org account
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    And I open it in AOO
    Then It can be opened successfully
    And It displays same between MS Word and AOO Writer

  Scenario: AOOTest-271 MiscUsabilityEnhancements Height of Pull down Lists
    Given I have a new spreadsheet
    When I enable Aisan languages support
    And I open the Format Cells dialog
    Then Pull down lists height should be 7 rows or 4 rows depending on category

  Scenario: AOOTest-718 Extend Text Cell Properties Alignment Horizontal
    Given I have a new spreadsheet
    When I input texts into a cell and activate Alignment tab in Properties
    And I select an option from Horizontal list and click OK
    Then Contents in cell are horizontally aligned
    When I save and close the file
    And I re-open the file
    Then Applied horizontal alignments should be saved properly

  Scenario: AOOTest-1998 Animation Extrance Float Effect
    Given I have an apache.org account
    When I open the sample document FFCMS2007FFCSD_Animation_Float0010.pptx in MS PowerPoint 2007
    And I open it in AOO
    Then It can be opened successfully
    And It displays same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1762 Alignment
    Given I have an apache.org account
    When I open the sample document MS2007FFCSC_CellStyle_Alignment.xlsx in MS Excel 2007
    And I open it in AOO
    Then It can be opened successfully
    And It displays same between MS Excel and AOO Calc

  Scenario: AOOTest-624 AutoText Insert AutoText by button
    Given I have a new Text Document
    When I select menu Edit-Auto Text
    And I select an Autotext entry and click Insert button
    Then The auto text is insert to the document

  Scenario: AOOTest-1913 Animation Emphasis Basic 50 Amount Transparency Effect
    Given I have an apache.org account
    When I open the sample document FFCMS2007FFCSD_Animation_Transparency0020.pptx in MS PowerPoint 2007
    And I open it in AOO
    Then It can be opened successfully
    And It displays same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-242 Graphic Bullet default
    Given I launch AOO and open the sample file
    When I modify default graphic bullet to other format
    And I delete a default graphic bullet
    And I insert text between lines with graphic bullets
    And I undo all previous steps
    And I redo all previous steps
    Then The graphic bullet is shown correctly

  Scenario: AOOTest-104 Table Insert Break
    Given I have a new writer document
    When I insert a table and insert column break
    And I repeat insertion for different break types
    And I save to odt and reopen to check the inserted break
    And I save to doc and reopen to check the inserted break
    Then The break settings should be preserved

  Scenario: AOOTest-1879 Animation Emphasis Basic Spin CounterClockwise Direction Half Spin Amount Effect
    Given I have an apache.org account
    When I open the sample document FFCMS2007FFCSD_Animation_Spin0070.pptx in MS PowerPoint 2007
    And I open it in AOO
    Then It can be opened successfully
    And It displays same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-287 Extend Text Cell Properties Numbers Negative numbers red
    Given I have a new spreadsheet
    When I input numbers and open Format Cells dialog
    And I change category to Number, Percent or Currency
    And I check on Negative numbers red check box
    Then Negative numbers should display in red
    When I save and close the file
    And I open the file
    Then File should be saved properly

  Scenario: AOOTest-739 Adjust chart Chart type Bar Normal
    Given I have a spreadsheet with data and a chart
    When I click Layout-Chart Type
    And I check Bar in left panel and select a type
    And I click OK
    And I save and close document then re-open
    Then The chart setting is not lost

  Scenario: AOOTest-1910 Animation Emphasis Basic Black Color Teeter Effect
    Given I have an apache.org account
    When I open the sample document FFCMS2007FFCSD_Animation_Teeter0010.pptx in MS PowerPoint 2007
    And I open it in AOO
    Then It can be opened successfully
    And It displays same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1834 Column with WordArt
    Given I have an apache.org account
    When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx in MS Word 2007
    And I open it in AOO
    Then It can be opened successfully
    And It displays same between MS Word and AOO Writer

  Scenario: AOOTest-1836 Animation Emphasis Basic Darken Effect
    Given I have an apache.org account
    When I open the sample document FFCMS2007FFCSD_Animation_Darken0010.pptx in MS PowerPoint 2007
    And I open it in AOO
    Then It can be opened successfully
    And It displays same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-653 Writer Chart Wall PositionAndSize DLG UNDO REDO
    Given I have a new text document with a chart
    When I right click on the Wall and choose Position and Size
    And I change values for Position and Width
    And I undo the modification
    And I redo the modification
    Then The changes should be applied and reversed correctly

  Scenario: AOOTest-306 UI wording Context Menu SC Right click a chart
    Given I have a new spreadsheet and a chart
    When I right click the selected chart
    Then The context menu items should be displayed correctly

  Scenario: AOOTest-1789 Animation Emphasis Basic Grow with Color Effect
    Given I have an apache.org account
    When I open the sample document FFCMS2007FFCSD_Animation_55.pptx in MS PowerPoint 2007
    And I open it in AOO
    Then It can be opened successfully
    And It displays same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-182 TOC Compatibility OldOpenOffice
    Given I have sample files from OpenOffice 1.1
    When I open sample file in AOO
    And I save it as DOC and ODT
    Then TOC in AOO is same as in MS Word 2003

  Scenario: AOOTest-659 Default jumping TOC Save and open for TOC
    Given I have a document with two pages and Heading styles
    When I insert an Index and Table
    And I save and reopen the file
    And I press Ctrl and click the third TOC item
    Then It should jump to the paragraph in page 2

  Scenario: AOOTest-300 Chart Net High Contrast schema is inherited
    Given I have a spreadsheet with data
    When I create a Net-Filled chart
    And I have system set to High Contrast
    Then The chart should inherit the high contrast schema

  Scenario: AOOTest-1569 create a pie chart with custom settings
    Given I have a spreadsheet document with data
    When I insert a pie chart with custom settings
    And I save and reload the document
    Then The settings and display should be correct

  Scenario: AOOTest-1977 Animation Extrance Crawl From Top Direction Effect
    Given I have an apache.org account
    When I open the sample document FFFCMS2007FFCSD_Animation_Crawl0040.pptx in MS PowerPoint 2007
    And I open it in AOO
    Then It can be opened successfully
    And It displays same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-2023 User Variable Input Field Edit content input Fields
    Given I start AOO Writer
    When I open Fields dialog and insert User Field Variables
    And I edit the text content inside an Input Field
    And I apply formatting and insert a new paragraph
    And I save and load the document
    Then The input fields should retain the edits

  Scenario: AOOTest-363 Data Subtotals Function Sum
    Given I have a new spreadsheet with data
    When I click Data-Subtotals
    And I select the group, column, and use Sum function
    And I click OK
    Then The subtotal result is displayed in hierarchy with formula SUBTOTAL(9,...)
