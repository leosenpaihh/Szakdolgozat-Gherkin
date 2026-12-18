# Csoport: 1
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-83_TOC-MarkText-TCField.html
# Teszt: AOOTest-1837_Animation-Emphasis-Basic-Desaturate_Effect.html
# Teszt: AOOTest-353_1M_Rows_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-174_PureText-Shadow.html
# Teszt: AOOTest-625_AutoText_-_Insert_AutoText_by_Shortcut.html
# Teszt: AOOTest-203_List_Style-Level_4-add_Paragraph_style.html
# Teszt: AOOTest-682_AutoFit_-_Column.html
# Teszt: AOOTest-342_Sort_Options_Custom_sort_order_Predefined_in_preferences_Copy_list_from.html
# Teszt: AOOTest-1804_Character_scale.html
# Teszt: AOOTest-1941_Animation-Extrance-Shape_In_Direction_Box_Shape_Effect.html
# Teszt: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-1995_Animation-Extrance-Zoom_Effect.html
# Teszt: AOOTest-255_Drag_and_move_data_from_row_column_header_bar_-_chart_updated_correctly.html
# Teszt: AOOTest-336_1M_Rows_Sort_Options_Multiple_settings.html
# Teszt: AOOTest-732_Chart_ContextMenu_Drawing_Object_3.html
# Teszt: AOOTest-1791_TextShrinkToFit.html
# Teszt: AOOTest-286_Extend_Text__Cell_Properties_Numbers_Language.html
# Teszt: AOOTest-1773_Fill.html
# Teszt: AOOTest-377_AOO4.0Data-Subtotals_Recalculate_and_refresh_results_when_data_rows_deleted.html
# Teszt: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
# Teszt: AOOTest-1808_Font_effect.html
# Teszt: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-1831_Column_with_SmartArt.html
# Teszt: AOOTest-1819_Animation-Emphasis-Basic-Blast_Effect.html
# Teszt: AOOTest-701_Nested_Table_-_Convert_Table_to_Text.html
# Teszt: AOOTest-1770_Border.html
# Teszt: AOOTest-708_Number_Format_-_Currency.html

Feature: TOC Mark Text TC Field
  Scenario: Verify TC field entry in TOC matches MS Word 2003
    Given Download sample file locally
    When Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format, close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

Feature: Animation Emphasis Basic Desaturate Effect
  Scenario: Check OOXML MS PowerPoint support with Desaturate Basic Emphasis Animation Effect in AOO
    Given Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Desaturate0010.pptx from svn in MS PowerPoint 2007, play it by main menu or press F5 and see animation effect
    Then Animation effect is observed
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

Feature: 1M Rows Data Subtotals Page Break Between Groups
  Scenario: Verify subtotals page break between groups
    Given Create a spreadsheet document
    When Input data into a range of cells from row 1048560 to 1048570, the first row of the range is column labels, select the area in the sheet that you want to calculate subtotals for
    Then Data is input
    When Click Data->Subtotals
    Then The Subtotals dialog appears
    When In the Group By box, select the column that you want to add the subtotals to
    Then Column is selected
    When In the Calculate subtotals for box, select the check boxes for the columns containing the values that you want to subtotal
    Then Check boxes are selected
    When In the Use function box, select the function that you want to use to calculate the subtotals
    Then Function is selected
    When Click Option tab page and select Page break between groups check box
    Then Check box is selected
    When Click OK button
    Then The subtotal result is displayed in hierarchy according to the group options and a blue page break line is inserted after each group of subtotaled data, however there is no page break between each last subtotaled data of current level and its upper level

Feature: Pure Text Shadow
  Scenario: Test pure text shadow save to odt and doc
    Given Open AOO
    When New a writer document
    Then New successfully
    When Input some text and set shadow
    Then Setting successfully
    When Save to odt, close and reopen to check the shadow setting
    Then Same with setting in step 2
    When Save to doc, close and reopen to check the shadow setting
    Then Same with setting in step 2
    When Close AOO
    Then Close successfully

Feature: AutoText Insert AutoText by Shortcut
  Scenario: Insert AutoText by shortcut
    Given New a Text Document
    Then Document is created
    When Input ELE1, press F3
    Then The auto text is inserted to the document
    When Ctrl+F3 open the Auto Text dialog, check other entries shortcut, and try to insert Auto Text by Shortcut in document just like step 2
    Then The auto text is inserted to the document
    When Modify an entry Shortcut, insert it by new shortcut
    Then The auto text is inserted to the document
    And Manual Importance

Feature: List Style Level 4 Add Paragraph Style
  Scenario: Add paragraph style to list style
    Given Launch Apache OpenOffice, new a writer document
    Then New successfully
    When Input some text, enable styles list dialog by F11, and select Numbering style in style type list box
    Then Many styles will be shown in the style box
    When Select Numbering list 2 style
    Then Style is selected
    When Click Modify button in the style box, and Numbering style dialog pop up
    Then The paragraph style become enabled
    When Select one paragraph style as Heading 1 and click OK button to close the dialog
    Then The heading 1 is setting successfully
    When Switch to paragraph style in the style type box, and apply heading 1 to text
    Then Apply successfully
    When Save to odt file and reopen it with AOO, and check the paragraph style
    Then The text in the document shown same effect with step 6
    And Manual Importance

Feature: AutoFit Column
  Scenario: Verify auto fit optimal column width and distribute columns evenly
    Given New a Text Document
    Then Document is created
    When Create a table, input some data in cells, make sure the string length is different
    Then Table is created
    When Change column width, select menu Table->AutoFit->Optimal Column Width
    Then The column width is adjusted to match the contents of the cell
    When Undo/Redo
    Then Successfully
    When Change some column width and then select them
    Then Columns are selected
    When Select menu Table->AutoFit->Distribute Columns Evenly
    Then Adjusts the width of the selected columns to match the width of the widest column in the selection, the total width of the table can not exceed the width of the page
    And Manual Importance

Feature: Sort Options Custom Sort Order Predefined in Preferences Copy List From
  Scenario: Verify custom sort order predefined in preferences
    Given Launch application then create a sc document
    Then SC document is created
    When Input some data
    Then Sort dialog pops up
    When Select an item in Sort by list and choose Ascending
    Then Verify data is sorted by the selected item ascending in alphabet order
    When Undo and Redo for several times
    Then Work correctly
    When Copy original data to another sheet
    Then Data is copied
    When Select an item in Sort by list and choose Ascending
    Then Verify data is sorted by the selected item ascending in custom order
    When Undo and Redo for several times
    Then Work correctly
    When Save and close document
    Then Document is saved and closed
    When Reopen document
    Then Verify data sort is not lost

Feature: Character Scale
  Scenario: Check OOXML MS Word support with Character scale in AOO
    Given Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx from svn in MS Word 2007
    Then Sample document is opened
    When Open it in AOO
    Then It can be opened successfully
    When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

Feature: Animation Entrance Shape In Direction Box Shape Effect
  Scenario: Check OOXML MS PowerPoint support with Shape In Direction Box Shape Effect Entrance Animation Effect in AOO
    Given Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Box0010.pptx from svn in MS PowerPoint 2007, play it by main menu or press F5 and see animation effect
    Then Animation effect is observed
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Writer 2D Chart Chart Wall Transparency Tab Via Context Menu
  Scenario: Verify chart wall transparency settings
    Given New a Text Document
    Then Document is created
    When Go to main menu, select Insert->Object->Chart and create 2D chart
    Then Chart is created
    When Double click on the chart to trigger the Chart Wall dialogue
    Then The Chart Wall dialogue should pop out
    When Go to Area tab and select color from drop down combo box from Fill, then go to Transparency tab
    Then Area tab is configured
    When From the Transparency mode, select no transparency
    Then Verify no transparency applied for the selected color
    When Select transparency radio box and change its value by up/down arrow, from 0% to 100%
    Then Verify the color will become increasingly transparent as the value increases, and when the value is 100%, it become blank area
    When Select gradient radio button and change the type, CenterX CenterY, Angle, Border, Start Value and End Value for the area
    Then Verify the style will change accordingly
    When Repeat step 4 to step 7 for Gradient
    Then The same as above
    When Repeat step 4 to step 7 for Hatching
    Then The same as above
    When Repeat step 4 to step 7 for Bitmap
    Then The same as above
    When Click on the OK button of the dialogue
    Then All the changes applies correctly
    When Click undo/redo from the edit menu
    Then Verify the undo and redo works correctly
    And Manual Importance

Feature: Animation Entrance Zoom Effect
  Scenario: Check OOXML MS PowerPoint support with Zoom Effect Entrance Animation Effect in AOO
    Given Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_FadedZoom0010.pptx from svn in MS PowerPoint 2007, play it by main menu or press F5 and see animation effect
    Then Animation effect is observed
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Drag and Move Data From Row Column Header Bar Chart Updated Correctly
  Scenario: Verify chart updates when dragging and moving rows and columns
    Given Launch application and create a sc document
    Then SC document is created
    When Input data into cells
    Then Data is input
    When Select the data and create a chart
    Then Chart is created correctly
    When Drag and move some rows/columns into the data range
    Then Verify the selected rows/columns are moved to the position correctly
    When Drag and move some rows/columns in the data range to another position inside the data range
    Then Verify the selected rows/columns are moved to the position correctly
    When Drag and move some rows/columns in the data range to another position outside the data range
    Then Verify the selected rows/columns are moved to the position correctly

Feature: 1M Rows Sort Options Multiple Settings
  Scenario: Verify sort options with multiple settings
    Given Launch application then create a sc document
    Then SC document is created
    When Input some data then click Data->Sort in main menu
    Then Sort dialog pops up
    When Select an item in Sort by list and choose Ascending
    Then Verify data is sorted by the selected item ascending
    When Undo and Redo for several times
    Then Work correctly
    When Save and close document
    Then Document is saved and closed
    When Reopen document
    Then Sort is not lost

Feature: Chart Context Menu Drawing Object 3
  Scenario: Verify context menu works when selecting drawing object
    Given New a sc document, input some data and create a chart
    Then Chart is created
    When Add chart title, grid, data series etc, all chart element should be enable
    Then Chart elements are added
    When Insert a drawing object in Chart area and input some text in it
    Then Insert correctly
    When Select the inserted drawing object and right click Mouse
    Then Pop Up context menu as below picture, the menu item description and Name may be need update
    When Select Description
    Then Pop up
    When Input some data and click OK
    Then Description is added correctly
    When Repeat step 4 and select Name
    Then Object Name dialog pop up
    When Input data and click OK
    Then Name added correctly
    And Manual Importance

Feature: Text Shrink To Fit
  Scenario: Check OOXML MS Excel support with text shrink to fit in Cell Style in AOO
    Given Need apache.org account to get sample document
    When Open the sample document MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx from svn in MS Excel 2007
    Then Sample document is opened
    When Open it in AOO
    Then It can be opened successfully
    When Check the Cell A1, B1, C1 text in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Excel and AOO Calc

Feature: Extend Text Cell Properties Numbers Language
  Scenario: Verify text cell properties numbers language
    Given New a spreadsheet
    Then New spreadsheet is created
    When Input a decimal into one cell, then select the cell
    Then Cell is selected
    When Enter Format Cells dialog and active Numbers tab
    Then Category should be General by default
    When Change category
    Then Language list is enabled, and default format is selected
    When Select an option from Language list
    Then Language is changed, available formats in format list should update, and default format is selected
    When Select an option from format list
    Then Specific format is select, and preview in preview field should update properly
    When Repeat steps 5 and 6 several times
    Then Ditto
    When Repeat steps 4 to 7 several times
    Then Ditto
    When Click OK button
    Then Specific format should be applied properly
    When Repeat steps 2 to 9 several times
    Then Ditto
    When Undo several times, then redo several times
    Then Undo and redo should perform properly
    When Save and close file
    Then File is saved and closed
    When Open the file
    Then File should be saved properly

Feature: Fill
  Scenario: Check OOXML MS Excel support with fill in Cell Style in AOO
    Given Need apache.org account to get sample document
    When Open the sample document MS2007FFCSC_CellStyle_Fill.xlsx from svn in MS Excel 2007
    Then Sample document is opened
    When Open it in AOO
    Then It can be opened successfully
    When Check the fill attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Excel and AOO Calc

Feature: AOO4.0 Data Subtotals Recalculate and Refresh Results When Data Rows Deleted
  Scenario: Verify subtotals recalculate and refresh when data rows deleted
    Given Launch application
    And Create a new spreadsheet document
    And Insert some data for Subtotals, following data as a reference: Level Code No. Team Name BS 20 4 B Elle BS 20 6 C Sweet BS 20 2 A Chcomic CS 30 5 A Ally MS 10 1 A Joker MS 10 3 B Kevin
    When Select the cell range that you want to calculate subtotals for, the contents in the first row will be regarded as column labels
    Then Cell range is selected
    When Click Data->Subtotals
    Then The Subtotal dialog appears, the current tab page is 1st Group, the combo box Group by use the first column label as its default value
    When In the Group by combo box select a column label which will used to group the data
    Then Column label is selected
    When In the Calculate subtotals for box, select a check box of the column labels which contains numbers that you want to subtotal
    Then Check box is selected
    When In the Use function box, select a function
    Then Function is selected
    When Click OK button
    Then The subtotal result is displayed in hierarchy according to the 1st group option specified
    When Delete rows of source data, and check the results of subtotals
    Then The results will be recalculated and refreshed automatically, they are correct
    When Undo and Redo it
    Then It works correctly

Feature: TOC Type Illustration Index
  Scenario: Verify illustration index table insertion
    Given New a Text Document
    Then Document is created
    When Insert a graphic, change its name pic1, and add caption, c_pic1
    Then Graphic is inserted
    When Do step 2 to insert other graphics, using different name and caption content, say, pic2, c_pic2
    Then Several graphics are inserted
    When Select menu Insert->Indexes and Tables->Indexes and Tables in Index/Table tab
    Then Indexes and Tables dialog pops up
    When Input a title, select Illustration Index from Type combo box
    Then Create from section is changed
    When Select References from Display, OK
    Then Illustration Index table is inserted
    When Do step 4,5 to insert another Illustration Index table
    Then Illustration Index table is inserted
    When Do step 4,5 to insert another Illustration Index table
    Then Illustration Index table is inserted
    When Do step 4,5 to insert another Illustration Index
    Then Illustration Index table is inserted
    And Manual Importance

Feature: Font Effect
  Scenario: Check OOXML MS Word support with Font effect in AOO
    Given Need apache.org account to get sample document
    When Open the sample documents FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx and FFCMS2007FFCSW_CharacterStyle_FontEffect0010.docx from svn in MS Word 2007
    Then Sample documents are opened
    When Open it in AOO
    Then It can be opened successfully
    When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

Feature: Create Column Chart in SC
  Scenario: Verify column chart creation and 3D chart options
    Given Launch application and create a SC document
    Then SC document is created
    When Input some data in several columns and rows
    Then Data is input
    When Select these data and from menu Insert->Chart and then click Finish button
    Then A default Normal Column chart is created
    When Double click chart to make sure chart is in edit mode
    Then Chart type is changed
    When Change Chart Type from Column Stacked to Percent Stacked
    Then Chart type is changed
    When For 3D chart, in Chart Type dialog, check 3D Look and choose Simple select Box for Shape option
    Then Simple Box
    When Repeat step 5, select Simple select Cylinder and click OK
    Then Simple Cylinder
    When Repeat step 5, select Simple select Cone and click OK
    Then Simple Cone
    When Repeat step 5, select Simple select Pyramid and click OK
    Then Simple Pyramid

Feature: Column with SmartArt
  Scenario: Check OOXML MS Word support with Character border in AOO
    Given Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn in MS Word 2007
    Then Sample document is opened
    When Open it in AOO
    Then It can be opened successfully
    When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

Feature: Animation Emphasis Basic Blast Effect
  Scenario: Check OOXML MS PowerPoint support with Blast Basic Emphasis Animation Effect in AOO
    Given Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Blast0010.pptx from svn in MS PowerPoint 2007, play it by main menu or press F5 and see animation effect
    Then Animation effect is observed
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Nested Table Convert Table to Text
  Scenario: Verify convert nested table to text
    Given New a Text Document
    Then Document is created
    When Create a table, create another table in a cell, and input some data in it
    Then Nested table is created
    When Focus the inner table, select menu Table->Convert->Table to Text
    Then Convert Table to Text dialog pops up
    When Choose an option for separate text, OK
    Then Convert Table to Text Successfully
    When Undo/Redo
    Then Successfully
    And Manual Importance

Feature: Border
  Scenario: Check OOXML MS Excel support with border in Cell Style in AOO
    Given Need apache.org account to get sample document
    When Open the sample document MS2007FFCSC_CellStyle_Border.xlsx from svn in MS Excel 2007
    Then Sample document is opened
    When Open it in AOO
    Then It can be opened successfully
    When Check the following border attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Excel and AOO Calc

Feature: Number Format Currency
  Scenario: Verify currency number format in table
    Given New a Text Document
    Then Document is created
    When Create a table and input some numbers in cells
    Then Table is created and numbers are input
    When Click Table->Number Format
    Then Number Format dialog pop up
    When Change Category to Currency
    Then Category is changed to Currency
    When Select one Format
    Then Format is selected
    When Click OK button
    Then Number Format dialog closed, the number in the cell should change the format as you setting in the dialog
    When Copy the cell Number then paste it to another table cell
    Then Paste successfully and the format should be kept
    When Undo/Redo
    Then Undo/Redo successfully
    And Manual Importance
