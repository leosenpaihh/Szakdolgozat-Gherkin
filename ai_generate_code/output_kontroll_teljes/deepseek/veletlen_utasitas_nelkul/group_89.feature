# Csoport: 89
# Feltetel: veletlen_utasitas_nelkul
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

Feature: OOXML and Document Feature Support in AOO

  Scenario: AOOTest-1938 Animation Entrance Blinds Vertical Direction Effect
    Given the sample document FFCMS2007FFCSD_Animation_Blinds0020.pptx is available from SVN
    When the sample document is opened in MS PowerPoint 2007 and the animation effect is played by main menu or F5
    And the sample document is opened in AOO
    Then it can be opened successfully
    When it is played in AOO by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-290 Extend Text Cell Properties Numbers Thousands Separator
    Given a new spreadsheet is created
    When numbers are input into some cells and the cells are selected
    And the Format Cells dialog is entered and the Numbers tab is activated
    Then Category should be General by default and Thousands separator check box should be disabled
    When category is changed several times
    Then Thousands separator check box is enabled only when category is Number, Percent or Currency
    When category is changed to Number, Percent or Currency
    Then Category is changed, default format in format list is selected, and Thousands separator check box is enabled depending on which format is the default
    When Thousands separator check box is checked
    Then Check box is checked and preview in preview field should update properly
    When OK button is clicked
    Then Specified number format should be applied properly and proper separator is inserted between thousands
    When some cells are selected and Thousands separator check box is checked off in dialog
    Then Separators should not be removed
    When steps 2 to 8 are repeated several times with different categories Number Percent Currency
    Then Ditto
    When Undo is performed several times then Redo several times
    Then Undo and redo should perform properly
    When file is saved and closed
    And the file is opened
    Then File should be saved properly

  Scenario: AOOTest-2017 Text Input Field Enter Leaving Input Fields
    Given AOO is open
    When AOO Writer is started
    Then Start Successfully
    When a new field is created by Create Field Others, Functions Tab, Input field type, help tip text entered, Insert clicked, OK clicked
    Then The reference was inserted in Frame successfully
    When text is entered in the text area
    Then Cursor traveling is possible at the beginning of the Input Field
    When the cursor is placed right behind an Input Field and text is inserted behind the Input Field
    Then Similar cursor traveling is possible at the end of the Input Field
    When the cursor is inside the Input Field
    Then Entering and Leaving an Input Field will be indicated to the user by drawing a bounding rectangle around the Input Field

  Scenario: AOOTest-1852 Animation Emphasis Basic Spin Clockwise Direction Quarter Spin Amount Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0010.pptx is available from SVN
    When the sample document is opened in MS PowerPoint 2007 and the animation effect is played by main menu or F5
    And the sample document is opened in AOO
    Then it can be opened successfully
    When it is played in AOO by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-308 KeyBoardChart AsianTypography
    Given a new spreadsheet document is created and some data is created
    When a chart is created using the data and a title is inserted
    And the chart is double clicked to enter edit mode
    And the title is selected and format title is selected from context menu
    And the Asian Typography page is opened
    When tab is pressed or Alt+s is pressed
    Then Check box Apply spacing between Asian, Latin and Complex text cells could be selected
    When JAWS listens
    Then JAWS can announce the new UI properly

  Scenario: AOOTest-1896 Comments chart
    Given the sample document FFCMS2007FFCSW_Comment_forchart0000.docx is available from SVN
    When the sample document is opened in MS Word 2007
    And the sample document is opened in AOO
    Then it can be opened successfully
    When the comments for chart in step 1 and step 2 are checked
    Then It displays the same between MS Word and AOO Writer

  Scenario: AOOTest-1818 Animation Emphasis Basic Wave Effect
    Given the sample document FFCMS2007FFCSD_Animation_75.pptx is available from SVN
    When the sample document is opened in MS PowerPoint 2007 and the animation effect is played by main menu or F5
    And the sample document is opened in AOO
    Then it can be opened successfully
    When it is played in AOO by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1805 Character shade
    Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx is available from SVN
    When the sample document is opened in MS Word 2007
    And the sample document is opened in AOO
    Then it can be opened successfully
    When the character styles in step 1 and step 2 are checked
    Then It displays the same between MS Word and AOO Writer

  Scenario: AOOTest-2186 Create a Form Letter with a new document
    Given a new writer document is created and Tools Mail Merge Wizard is chosen
    Then You see the Mail Merge Wizard dialog
    When the current Writer document is selected as the base for the mail merge document and Next is clicked
    And Letter is selected and Next is clicked
    When the Select Address List button is clicked to check the correct address list, an address block type is selected, data fields are matched if necessary, and Next is clicked
    When the Create a salutation step follows, the Insert personalized salutation box is deselected, and under General salutation the salutation is selected
    When Next and finally Finish are clicked to create the mail merge
    Then create form letter successfully

  Scenario: AOOTest-1968 Footnotes Endnotes numbering
    Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is available from SVN
    When the sample document is opened in MS Word 2007
    And the sample document is opened in AOO
    Then it can be opened successfully
    When the bookmark as cross reference in step 1 and step 2 is checked
    Then It displays the same between MS Word and AOO Writer

  Scenario: AOOTest-271 MiscUsabilityEnhancements Height of Pull down Lists Text and Cell Properties SC
    Given a new spreadsheet is created
    When Asian languages support is enabled from Tools Option Show UI elements for East Asian writings
    And the Format Cells dialog is opened
    When the Font tab page is switched to and the 2 Font pull down lists are checked
    Then The height of the 2 pull down lists is 7 row
    When the 2 Size pull down lists are checked
    Then The height of the 2 pull down lists is 7 row
    When the 2 Language pull down lists are checked
    Then The first language height of the pull down lists is 7 row
    When the Font Effects tab page is switched to and Underlining pull down list is checked
    Then The height of the pull down list is 7 row
    When the Alignment tab page is switched to and Vertical pull down list is checked
    Then The height of the pull down list is 4 row
    When steps 4 to 8 are repeated with the Text properties sidebar
    Then All pull down lists height and scroll bar are right

  Scenario: AOOTest-718 Extend Text Cell Properties Alignment Horizontal
    Given a new spreadsheet is created
    When texts are input into a cell and the cell is selected
    And the Text and Cell Properties dialog is entered and the Alignment tab page is activated
    When an option is selected from Horizontal list and OK is clicked
    Then Contents in cell are horizontally aligned
    When steps 3 and 4 are repeated several times with different horizontal options
    Then Ditto
    When a cell range covering the cell mentioned in step 2 is selected
    Then Cells are selected
    When horizontal alignment is checked in Text and Cell Properties dialog
    Then Horizontal alignment is blank if there are more than one horizontal alignments in selected range
    When an option is selected from Horizontal list and OK is clicked
    Then Contents in all cells in selected range are horizontally aligned
    When Undo is performed several times then Redo several times
    Then Undo and redo should perform properly
    When file is saved and closed
    And the file is re-opened and checked
    Then Applied horizontal alignments should be saved properly

  Scenario: AOOTest-1998 Animation Entrance Float Effect
    Given the sample document FFCMS2007FFCSD_Animation_Float0010.pptx is available from SVN
    When the sample document is opened in MS PowerPoint 2007 and the animation effect is played by main menu or F5
    And the sample document is opened in AOO
    Then it can be opened successfully
    When it is played in AOO by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1762 Alignment
    Given the sample document MS2007FFCSC_CellStyle_Alignment.xlsx is available from SVN
    When the sample document is opened in MS Excel 2007
    And the sample document is opened in AOO
    Then it can be opened successfully
    When the alignment attributes in step 1 and step 2 are checked
    Then It displays the same between MS Excel and AOO Calc

  Scenario: AOOTest-624 AutoText Insert AutoText by button
    Given a new Text Document is created
    When menu Edit Auto Text is selected
    Then The Auto Text dialog pops up
    When an Autotext entry is selected and Insert button is clicked
    Then The auto text is inserted into the document

  Scenario: AOOTest-1913 Animation Emphasis Basic 50 Amount Transparency Effect
    Given the sample document FFCMS2007FFCSD_Animation_Transparency0020.pptx is available from SVN
    When the sample document is opened in MS PowerPoint 2007 and the animation effect is played by main menu or F5
    And the sample document is opened in AOO
    Then it can be opened successfully
    When it is played in AOO by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-242 Graphic Bullet default
    Given AOO is launched and the sample file is opened
    Then can open the sample file
    When page2 is visited and the default graphic bullet is checked
    Then it should be same with MS 2003 office
    When some default graphic bullet is selected and modified to other format graphic bullet
    Then bullet will be modified correctly
    When one default graphic bullet is selected and deleted
    Then can delete successfully
    When some text is inserted between two line text which have default graphic bullets
    Then bullet will be added automatically beyond this text
    When some default graphic bullets are selected and indent is increased many times then decreased many times
    Then can increase and decrease indent correctly
    When all previous steps are undone then redone
    Then redo and undo correctly
    When the sample file is saved in odt type and reopened with AOO
    Then can open it and all graphic bullet is shown correctly
    When the sample file is saved in doc type and reopened with MS office
    Then can open it and all graphic bullet is shown correctly

  Scenario: AOOTest-104 Table Insert Break
    Given AOO is open
    When a new writer document is created
    Then new successfully
    When a table is inserted and column break is inserted after table
    Then setting successfully
    When step 2 is repeated for 12 times and break is inserted as column_before, page_before, page_after, page_before and split_keep together, page_endnote_before, page_envelop_before, page_firstpage_before, page_footnote_before
    Then setting successfully
    When the file is saved to odt, closed and reopened to check the inserted break for table
    Then same with step2 and 3
    When the file is saved to doc, closed and reopened to check the inserted break for table
    Then same with step2 and 3
    When AOO is closed
    Then close successfully

  Scenario: AOOTest-1879 Animation Emphasis Basic Spin CounterClockwise Direction Half Spin Amount Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0070.pptx is available from SVN
    When the sample document is opened in MS PowerPoint 2007 and the animation effect is played by main menu or F5
    And the sample document is opened in AOO
    Then it can be opened successfully
    When it is played in AOO by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-287 Extend Text Cell Properties Numbers Negative numbers red
    Given a new spreadsheet is created
    When numbers including positive, negative, whole number, decimal are input into some cells and the cells are selected
    And the Format Cells dialog is entered and the Numbers tab is activated
    Then Category should be General by default and Negative numbers red check box should be disabled
    When category is changed several times
    Then Negative numbers red check box is enabled only when category is Number, Percent or Currency
    When category is changed to Number, Percent or Currency
    Then Category is changed, default format in format list is selected, and Negative numbers red check box is enabled
    When Negative numbers red check box is checked
    Then Check box is checked and preview in preview field should update properly
    When OK button is clicked
    Then Specified number format should be applied properly and negative should display in red
    When some cells are selected and Negative numbers red check box is checked off in dialog
    Then Selected negative should display in default color
    When steps 2 to 8 are repeated several times with different categories Number Percent Currency
    Then Ditto
    When Undo is performed several times then Redo several times
    Then Undo and redo should perform properly
    When file is saved and closed
    And the file is opened
    Then File should be saved properly

  Scenario: AOOTest-739 Adjust chart Chart type Bar Normal
    Given the application is launched and a spreadsheet document is created with data such as Item, Units, Counts, Total, Binders, Desk, PEN, Pen Sets, Pencils
    When a range is selected from the data and Insert Chart is clicked
    And Finish button is clicked and a chart is created on the selected range
    And the chart is double-clicked to chart edit mode
    When Layout Chart Type is clicked
    Then Chart Type dialog pops up
    When Bar is checked in left panel
    Then Bar type is displayed in right panel
    When one type is selected in type list
    Then The chart changes to the selected normal type
    When OK is clicked
    And the document is saved and closed then re-opened
    Then The chart setting is not lost

  Scenario: AOOTest-1910 Animation Emphasis Basic Black Color Teeter Effect
    Given the sample document FFCMS2007FFCSD_Animation_Teeter0010.pptx is available from SVN
    When the sample document is opened in MS PowerPoint 2007 and the animation effect is played by main menu or F5
    And the sample document is opened in AOO
    Then it can be opened successfully
    When it is played in AOO by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1834 Column with WordArt
    Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is available from SVN
    When the sample document is opened in MS Word 2007
    And the sample document is opened in AOO
    Then it can be opened successfully
    When the character styles in step 1 and step 2 are checked
    Then It displays the same between MS Word and AOO Writer

  Scenario: AOOTest-1836 Animation Emphasis Basic Darken Effect
    Given the sample document FFCMS2007FFCSD_Animation_Darken0010.pptx is available from SVN
    When the sample document is opened in MS PowerPoint 2007 and the animation effect is played by main menu or F5
    And the sample document is opened in AOO
    Then it can be opened successfully
    When it is played in AOO by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-653 Writer Chart Wall PositionAndSize DLG UNDO REDO
    Given a new Text Document is created
    When a chart is created with any type in the new created document
    And the Wall inside the new created chart is selected
    Then The Wall could be selected
    When the Wall is right clicked
    Then The item Position and Size inside the pop up context menu
    When the item Position and Size is chosen
    Then The Position and Size dialog created correctly
    When value inside spin box Position X is changed to 4
    And value inside spin box Position Y is changed to 2
    And value inside spin box Width is changed to 4
    Then The value inside spin box Height should be changed to 2.28
    When the Reset push button is pressed
    Then All changes in step 6-8 return to initial values
    When the selected point in Base Point is changed to the middle-center one
    And step 6-8 is repeated
    When the OK push button is pressed
    Then The dialog closed correctly
    When item is chosen by Main Menu Format Position and Size
    Then The Position and Size dialog created correctly
    When the Cancel push button is pressed
    Then The dialog closed correctly
    When shortcut key CTRL+Z is pressed
    Then The modifications in step 10-11 should be undone
    When item is chosen by Main Menu Edit Redo
    Then The modifications undone in 15 should be redone

  Scenario: AOOTest-306 UI wording Context Menu SC Right click a chart
    Given a new spreadsheet is created
    When a chart is input and the selected chart is right clicked not in edit mode
    Then Check the UI wording should be as expected

  Scenario: AOOTest-1789 Animation Emphasis Basic Grow with Color Effect
    Given the sample document FFCMS2007FFCSD_Animation_55.pptx is available from SVN
    When the sample document is opened in MS PowerPoint 2007 and the animation effect is played by main menu or F5
    And the sample document is opened in AOO
    Then it can be opened successfully
    When it is played in AOO by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-182 TOC Compatibility OldOpenOffice
    Given the sample files are downloaded locally
    When AOO is started and the sample file is opened
    Then Sample file was opened successfully
    When the TOC in first page is checked and compared with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When it is saved as DOC format
    Then Save as successfully
    When the new saved DOC file is closed and step 1 and 2 are repeated for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When the new saved DOC file is reopened in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    When original sample file is opened in AOO writer
    Then Sample file was opened successfully
    When it is saved as ODT format and the new saved ODT file is closed and reopened in AOO
    Then TOC in AOO is same as that in MS Word 2003

  Scenario: AOOTest-659 Default jumping TOC Save and open for TOC
    Given a new Text Document with two pages is created
    When two paragraphs are input in page 1 and then two paragraphs in page 2
    And the first paragraph is assigned to Heading 1 style and the second Heading 2 style for page 1 and page 2
    Then Assign correctly
    When Insert Indexes and Tables Indexes and Tables is clicked
    Then Insert Index Table dialog pop up
    When OK button is clicked
    Then A default Index and Table was inserted correctly
    When it is saved
    Then Save correctly
    When it is reopened
    Then Open correctly
    When Mouse is moved on the third TOC item
    And Ctrl key is pressed and any part of the third item is clicked
    Then It will jump to the first paragraph of page 2

  Scenario: AOOTest-299 Chart Net High Contrast schema is inherited
    Given High Contrast White scheme is selected in Control Panel Accessibility Options Display tab
    When a new spreadsheet document is created and some data is created
    And the input data is selected and Create chart is clicked and on chart type page Net -Filled is selected
    Then Check Net chart icon inherit high contrast scheme High Contrast White
    When Ok is clicked
    Then Net Filled chart is created and check bubble inherit high contrast scheme High Contrast White
    When step 2-3 is repeated
    Then To check the high contrast scheme High Contrast Black Extra Large is inherited
    When step 2-3 is repeated
    Then To check the system color scheme with Extra Large Font size can be inherited

  Scenario: AOOTest-1569 create a pie chart with custom settings
    Given a new spreadsheet document is created and some data is input
    Then document create successfully
    When a pie chart is inserted with custom settings
    Then insert successfully
    When the settings and chart display are checked
    Then All correct
    When the document is saved and reloaded and the settings and chart display are checked again
    Then save and reload document successfully, all settings and display correct

  Scenario: AOOTest-1977 Animation Entrance Crawl From Top Direction Effect
    Given the sample document FFFCMS2007FFCSD_Animation_Crawl0040.pptx is available from SVN
    When the sample document is opened in MS PowerPoint 2007 and the animation effect is played by main menu or F5
    And the sample document is opened in AOO
    Then it can be opened successfully
    When it is played in AOO by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-2023 User Variable Input Field Edit content input Fields
    Given AOO is open
    When AOO Writer is started
    Then Start Successfully
    When the Fields dialog is opened by Menu Insert Fields Others on pane Functions
    Then Open Successfully
    When Variables Tab is switched to and User Field Variables is selected in the Type list area
    Then The reference was inserted successfully
    When the cursor is inside an Input Field inside the document text area and edit operations such as insert texts and delete texts are performed
    Then Only text content shall be inserted into Input Fields
    When formatting is applied while the cursor is inside an Input Field
    Then Applying formatting to text content
    When a New Paragraph character is inserted or the ENTER key is input inside an Input Field
    Then Shall result into an insertion of a line break
    When Undo and Redo are performed several times inside input field
    Then Undo and Redo successfully
    When documents containing Input Fields are saved and loaded
    Then Save and Load of documents containing Input Fields successfully

  Scenario: AOOTest-363 Data Subtotals Function Sum
    Given the application is launched and a new spreadsheet document is created with data such as Level, Code, No., Team Name, B Elle, C Sweet, A Chcomic, A Ally, A Joker, B Kevin
    When the cell range that you want to calculate subtotals for is selected
    And Data Subtotals is clicked
    Then The Subtotal dialog appears and the current tab page is 1st Group and the combo box Group by uses the first column label as its default value
    When a column label is selected in the Group by combo box
    And a check box of the column labels which contains numbers that you want to subtotal is selected in the Calculate subtotals for box
    And the function Sum is selected in the Use function box
    When OK button is clicked
    Then The subtotal result is displayed in hierarchy according to the 1st group option specified
    When the cell that contains the result of subtotal is clicked
    Then There is a formula =SUBTOTAL(9,...) shown in formula bar
