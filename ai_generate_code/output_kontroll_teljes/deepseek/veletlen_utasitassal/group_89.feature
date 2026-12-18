# Csoport: 89
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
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

Feature: OpenOffice.org OOXML and general feature test cases

  Scenario Outline: Check OOXML MS PowerPoint animation effect support
    Given the sample document "<document>" is opened in MS PowerPoint 2007
    When the animation is played by main menu or F5 in MS PowerPoint 2007
    And the sample document is opened in AOO
    Then it can be opened successfully
    And the animation displays the same between MS PowerPoint and AOO Impress
    Examples:
      | document |
      | FFCMS2007FFCSD_Animation_Blinds0020.pptx |
      | FFCMS2007FFCSD_Animation_Spin0010.pptx |
      | FFCMS2007FFCSD_Animation_75.pptx |
      | FFCMS2007FFCSD_Animation_Float0010.pptx |
      | FFCMS2007FFCSD_Animation_Transparency0020.pptx |
      | FFCMS2007FFCSD_Animation_Spin0070.pptx |
      | FFCMS2007FFCSD_Animation_Teeter0010.pptx |
      | FFCMS2007FFCSD_Animation_Darken0010.pptx |
      | FFCMS2007FFCSD_Animation_55.pptx |
      | FFFCMS2007FFCSD_Animation_Crawl0040.pptx |

  Scenario Outline: Check OOXML MS Word feature support
    Given the sample document "<document>" is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the display in AOO Writer is the same as in MS Word 2007
    Examples:
      | document |
      | FFCMS2007FFCSW_Comment_forchart0000.docx |
      | FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx |

  Scenario: Check OOXML MS Excel Cell Style Alignment support
    Given the sample document MS2007FFCSC_CellStyle_Alignment.xlsx is opened in MS Excel 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the alignment attributes display the same between MS Excel and AOO Calc

  Scenario: Text and Cell Properties Numbers Thousands separator
    Given a new spreadsheet is created
    When numbers are input into some cells and the cells are selected
    And the Format Cells dialog is opened and the Numbers tab is active
    Then Category should be General by default and Thousands separator check box should be disabled
    When category is changed several times
    Then Thousands separator check box is enabled only when category is Number, Percent or Currency
    When category is changed to Number, Percent or Currency
    Then default format in format list is selected and Thousands separator check box is enabled
    When Thousands separator check box is checked
    Then preview in preview field should update properly
    When OK button is clicked
    Then specified number format should be applied properly with proper separator inserted between thousands
    When some cells are selected and Thousands separator check box is checked off in dialog
    Then separators should not be removed
    When undo is performed several times then redo several times
    Then undo and redo should perform properly
    When the file is saved and closed and reopened
    Then file should be saved properly

  Scenario: Text and Cell Properties Numbers Negative numbers red
    Given a new spreadsheet is created
    When numbers including positive negative whole and decimal are input into some cells and the cells are selected
    And the Format Cells dialog is opened and the Numbers tab is active
    Then Category should be General by default and Negative numbers red check box should be disabled
    When category is changed several times
    Then Negative numbers red check box is enabled only when category is Number, Percent or Currency
    When category is changed to Number, Percent or Currency
    Then default format in format list is selected and Negative numbers red check box is enabled
    When Negative numbers red check box is checked
    Then preview in preview field should update properly
    When OK button is clicked
    Then specified number format should be applied properly and negative should display in red
    When some cells are selected and Negative numbers red check box is checked off in dialog
    Then selected negative should display in default color
    When undo is performed several times then redo several times
    Then undo and redo should perform properly
    When the file is saved and closed and reopened
    Then file should be saved properly

  Scenario: Text Input Field Enter and Leaving Input Fields
    Given AOO Writer is started
    When a new field is created by Create Field Others switch to Functions tab select Input field type enter help tip text click Insert and OK
    Then the reference was inserted in Frame successfully
    When text is entered in the text area
    Then cursor traveling is possible at the beginning of the Input Field
    And the cursor can be placed right behind an Input Field and text can be inserted behind it
    And when the cursor is inside the Input Field entering and leaving is indicated by drawing a bounding rectangle around the Input Field

  Scenario: KeyBoard Chart Asian Typography
    Given a new sc document is created and some data is input
    When a chart is created using the data and a title is inserted
    And the chart is double clicked to enter edit mode
    And the title is selected and Format Title is selected from context menu
    And the Asian Typography page is opened
    When Tab or Alt+s is pressed
    Then check box Apply spacing between Asian Latin and Complex text cells could be selected
    And JAWS can announce the new UI properly

  Scenario: Create a Form Letter with a new document
    Given a new writer document is created
    When Tools Mail Merge Wizard is chosen
    Then the Mail Merge Wizard dialog is seen
    When the current Writer document is selected as the base and Next is clicked
    And Letter is selected and Next is clicked
    And the Select Address List button is clicked and an address block type is selected and Next is clicked
    And the Insert personalized salutation box is deselected and a general salutation is selected
    When Next and finally Finish are clicked
    Then the form letter is created successfully

  Scenario: Height of Pull down Lists Text and Cell Properties SC
    Given a new SC is created
    When Asian languages support is enabled from Tools Options Show UI elements for East Asian writings
    And the Format Cells dialog is opened
    When the Font tab page is opened and the 2 Font pull down lists are checked
    Then the height of the 2 pull down lists is 7 row
    When the 2 Size pull down lists are checked
    Then the height of the 2 pull down lists is 7 row
    When the 2 Language pull down lists are checked
    Then the first language height of the pull down lists is 7 row
    When the Font Effects tab page is opened and Underlining pull down list is checked
    Then the height of the pull down list is 7 row
    When the Alignment tab page is opened and Vertical pull down list is checked
    Then the height of the pull down list is 4 row
    When steps 4 to 8 are repeated with the Text properties sidebar
    Then all pull down lists height and scroll bar are right

  Scenario: Text and Cell Properties Alignment Horizontal
    Given a new spreadsheet is created
    When texts are input into a cell and the cell is selected
    And the Text and Cell Properties dialog is entered and the Alignment tab page is active
    When an option is selected from Horizontal list and OK is clicked
    Then contents in cell are horizontally aligned
    When steps 3 and 4 are repeated several times with different horizontal options
    Then contents in cell are horizontally aligned
    When a cell range which covers the cell is selected
    Then cells are selected
    And horizontal alignment is blank if there are more than one horizontal alignments in selected range
    When an option is selected from Horizontal list and OK is clicked
    Then contents in all cells in selected range are horizontally aligned
    When undo is performed several times then redo several times
    Then undo and redo should perform properly
    When the file is saved and closed and reopened
    Then applied horizontal alignments should be saved properly

  Scenario: AutoText Insert AutoText by button
    Given a new Text Document is created
    When Edit Auto Text is selected
    Then the Auto Text dialog pops up
    When an Autotext entry is selected and Insert is clicked
    Then the auto text is inserted to the document

  Scenario: Graphic Bullet default
    Given AOO is launched and the sample file is opened
    Then the sample file can be opened
    When page 2 is checked for the default graphic bullet
    Then it should be the same with MS 2003 office
    When some default graphic bullet is selected and modified to another format graphic bullet
    Then bullet will be modified correctly
    When one default graphic bullet is selected and deleted
    Then it can be deleted successfully
    When some text is inserted between two line text which have default graphic bullets
    Then bullet will be added automatically beyond this text
    When some default graphic bullets are selected and indent is increased many times then decreased many times
    Then indent can be increased and decreased correctly
    When all previous steps are undone then redone
    Then redo and undo work correctly
    When the sample file is saved as odt and reopened with AOO
    Then it can be opened and all graphic bullet is shown correctly
    When the sample file is saved as doc and reopened with MS office
    Then it can be opened and all graphic bullet is shown correctly

  Scenario: Table Insert Break
    Given AOO is opened
    When a new writer document is created
    Then new successfully
    When a table is inserted and a column break is inserted after table
    Then setting successfully
    When step 2 is repeated for 12 times and break is inserted as column_before page_before page_after page_before & split_keep together page_endnote_before page_envelop_before page_firstpage_before page_footnote_before
    Then setting successfully
    When the document is saved to odt closed and reopened to check the inserted break for table
    Then it is the same with step 2 and 3
    When the document is saved to doc closed and reopened to check the inserted break for table
    Then it is the same with step 2 and 3
    When AOO is closed
    Then close successfully

  Scenario: Adjust chart Chart type Bar Normal
    Given a sc document is created and data is input
    When a range from the data is selected and Insert Chart is clicked
    And Finish is clicked and a chart is created on the selected range
    And the chart is double clicked to chart edit mode
    When Layout Chart Type is clicked
    Then Chart Type dialog pops up
    When Bar is checked in left panel
    Then Bar type is displayed in right panel
    When one type is selected in type list
    Then the chart changes to the selected normal type
    When OK is clicked and the document is saved closed and reopened
    Then the chart setting is not lost

  Scenario: Writer Chart Wall Position and Size DLG UNDO REDO
    Given a new Text Document is created
    When a chart is created with any type in the document
    And the Wall inside the chart is selected
    And the Wall is right clicked
    Then the item Position and Size is inside the pop up context menu
    When the item Position and Size is chosen
    Then the Position and Size dialog is created correctly
    When Position X is changed to 4 and Position Y is changed to 2 and Width is changed to 4
    Then the Height should be changed to 2.28
    When Reset is pressed
    Then all changes in step 6 to 8 return to initial values
    When the selected point in Base Point is changed to the middle-center one and step 6 to 8 is repeated
    And OK is pressed
    Then the dialog is closed correctly
    When the item is chosen by Main Menu Format Position and Size
    Then the Position and Size dialog is created correctly
    When Cancel is pressed
    Then the dialog is closed correctly
    When CTRL+Z is pressed
    Then the modifications in step 10 to 11 should be undone
    When Edit Redo is chosen by Main Menu
    Then the modifications undone in 15 should be redone

  Scenario: UI wording Context Menu SC Right click a chart
    Given a new SC is created
    When a chart is input and the selected chart is right clicked not in edit mode
    Then the UI wording should be correct

  Scenario: TOC Compatibility Old OpenOffice
    Given the sample files were created via OpenOffice 1.1 and downloaded locally
    When AOO is started and the sample file is opened
    Then the sample file was opened successfully
    And the TOC in first page is the same as that in MS Word 2003
    When the file is saved as DOC format
    Then save as successfully
    When the new saved DOC file is closed and step 1 and 2 are repeated in AOO
    Then same result as corresponding steps
    When the new saved DOC file is reopened in MS Word 2003
    Then TOC display well same as original doc file in MS Word 2003
    When the original sample file is opened in AOO writer
    Then the sample file was opened successfully
    When the file is saved as ODT format and closed and the new saved ODT file is reopened in AOO
    Then TOC in AOO is the same as that in MS Word 2003

  Scenario: Default jumping TOC Save and open for TOC
    Given a new Text Document with two pages is created
    When two paragraphs are input in page 1 and then two paragraphs in page 2
    And the first paragraph is assigned Heading 1 style and the second Heading 2 style for page 1 and page 2
    Then assign correctly
    When Insert Indexes and Tables Indexes and Tables is clicked
    Then Insert Index/Table dialog pops up
    When OK is clicked
    Then a default Index and Table was inserted correctly
    When the document is saved and reopened
    Then open correctly
    When the mouse is moved on the third TOC item and Ctrl is pressed then any part of the third item is clicked
    Then it will jump to the first paragraph of page 2

  Scenario: Chart Net High Contrast schema is inherited
    Given the high contrast scheme High Contrast White is selected in Accessibility Options
    When a new sc document is created and some data is input
    And the input data is selected and Create chart is clicked and Net - Filled is selected on chart type page
    Then Net chart icon inherits high contrast scheme High Contrast White
    When OK is clicked
    Then Net Filled chart is created and bubble inherits high contrast scheme High Contrast White
    When steps 2 to 3 are repeated
    Then the high contrast scheme High Contrast Black Extra Large is inherited
    When steps 2 to 3 are repeated again
    Then the system color scheme with Extra Large Font size can be inherited

  Scenario: Create a pie chart with custom settings
    Given a new SC document is created and some data is input
    Then document is created successfully
    When a pie chart is inserted with custom settings
    Then insert successfully
    When the settings and chart display are checked
    Then all correct
    When the document is saved and reloaded and the settings and chart display are checked again
    Then save and reload document successfully and all settings and display correct

  Scenario: User Variable Input Field Edit content input Fields
    Given AOO Writer is started
    When the Fields dialog is opened by Menu Insert Fields Others on pane Functions
    Then open successfully
    When Variables Tab is switched to and User Field Variables is selected in Type list area
    Then the reference was inserted successfully
    When the cursor is inside an Input Field inside the document text area and edit operation is performed
    Then only text content shall be inserted into Input Fields
    When formatting is applied while the cursor is inside an Input Field
    Then formatting is applied to text content
    When a New Paragraph character or ENTER key is input inside an Input Field
    Then it shall result into an insertion of a line break
    When undo and redo are performed several times inside input field
    Then undo and redo successfully
    When documents containing Input Fields are saved and loaded
    Then save and load of documents containing Input Fields successfully

  Scenario: Data Subtotals Function Sum
    Given a new spreadsheet document is created and some data for Subtotals is inserted
    When the cell range to calculate subtotals for is selected
    And Data Subtotals is clicked
    Then the Subtotal dialog appears with the 1st Group tab page and the Group by combo box uses the first column label as default
    When a column label is selected in the Group by combo box
    And a check box of the column labels which contains numbers is selected in the Calculate subtotals for box
    And the function Sum is selected in the Use function box
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When the cell that contains the result of subtotal is clicked
    Then there is a formula =SUBTOTAL(9,...) shown in formula bar
