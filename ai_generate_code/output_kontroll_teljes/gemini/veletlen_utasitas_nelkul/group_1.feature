# Csoport: 1
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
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

Feature: TC field support in TOC
Scenario: Verify TC field entry in TOC matches MS Word 2003
Given Start AOO and open sample file
When Check the TOC in first page and compare it with MS Word 2003
Then TOC in AOO is same as that in MS Word 2003
And Save it as DOC format
And Close the new saved DOC file
And Open the new saved DOC file in AOO
Then Same result as corresponding steps
And Reopen the new saved DOC file in MS Word 2003
Then TOC display well, same as original doc file in MS Word 2003
And Open original sample file in AOO writer
And Save it as ODT format
And Close and reopen the new saved ODT file in AOO
Then TOC in AOO is same as that in MS Word 2003

Feature: Desaturate Basic Emphasis Animation Effect support
Scenario: Check OOXML support for Desaturate effect in AOO
Given Open the sample document FFCMS2007FFCSD_Animation_Desaturate0010.pptx in MS PowerPoint 2007
When Play it by main menu
And Open it in AOO
Then It can be opened successfully
And Play it by main menu
Then It displays same between MS PowerPoint and AOO Impress

Feature: Subtotals with page breaks
Scenario: Calculate subtotals with page breaks between groups
Given Create a spreadsheet document
And Input data into a range of cells from row 1048560 to 1048570
When Click Data Subtotals
Then The Subtotals dialog appears
And In the Group By box select the column to add subtotals
And In the Calculate subtotals for box select columns to subtotal
And In the Use function box select the calculation function
And Click Option tab page and select Page break between groups check box
And Click OK button
Then The subtotal result is displayed in hierarchy and a blue page break line is inserted after each group

Feature: Pure Text Shadow
Scenario: Verify text shadow persistence across formats
Given Open AOO
When New a writer document
And Input some text and set shadow
Then Setting successfully
And Save to odt close and reopen to check the shadow setting
Then Same with setting in step 2
And Save to doc close and reopen to check the shadow setting
Then Same with setting in step 2
And Close AOO

Feature: AutoText by Shortcut
Scenario: Insert and manage AutoText using shortcuts
Given New a Text Document
When Input ELE1 and press F3
Then The auto text is inserted to the document
And Ctrl+F3 open the Auto Text dialog and insert Auto Text by shortcut
Then The auto text is inserted to the document
And Modify an entry Shortcut and insert it by new shortcut
Then The auto text is inserted to the document

Feature: List Style and Paragraph Style
Scenario: Import and export list style with paragraph style
Given Launch Apache OpenOffice and new a writer document
When Input some text and select Numbering style in style type list
And Select Numbering list 2 style
And Click Modify button
And Select one paragraph style as Heading 1 and click OK
And Switch to paragraph style and apply Heading 1 to text
And Save to odt file and reopen it with AOO
Then The text in the document shown same effect with step 6

Feature: AutoFit Column Width
Scenario: Adjust column width in table
Given New a Text Document
And Create a table and input some data
When Change column width and select menu Table AutoFit Optimal Column Width
Then The column width is adjusted to match the contents of the cell
And Undo/Redo
Then Successfully
And Change some column width and select them
And Select menu Table AutoFit Distribute Columns Evenly
Then Adjusts the width of the selected columns to match the widest column

Feature: Sort Options with Custom Lists
Scenario: Sort data using custom predefined lists
Given Launch application and create a sc document
When Input some data
And Select an item in Sort by list and choose Ascending
Then Verify data is sorted by the selected item ascending
And Undo Redo for several times
And Copy original data to another sheet
And Select an item in Sort by list and choose Ascending
Then Verify data is sorted by the selected item ascending in custom order
And Undo Redo for several times
And Save and close document
And Reopen document
Then Verify data sort is not lost

Feature: Character scale support
Scenario: Check OOXML support for character scaling in AOO
Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx in MS Word 2007
When Open it in AOO
Then It can be opened successfully
And Check the character styles to see if display matches MS Word

Feature: Shape In Direction Box Shape Effect
Scenario: Check OOXML support for Shape In Direction Box animation in AOO
Given Open the sample document FFCMS2007FFCSD_Animation_Box0010.pptx in MS PowerPoint 2007
When Open it in AOO
Then It can be opened successfully
And Play it by main menu
Then It displays same between MS PowerPoint and AOO Impress

Feature: Chart Wall Transparency
Scenario: Modify chart wall transparency and style
Given New a Text Document
And Insert Object Chart and create 2D chart
When Double click on the chart to trigger the Chart Wall dialogue
And Go to Area tab and select color then go to Transparency tab
And Select no transparency
Then Verify no transparency applied
And Select transparency radio box and change value from 0% to 100%
Then Verify the color becomes transparent
And Select gradient radio button and change settings
Then Verify the style changes accordingly
And Click on the OK button
Then All the changes apply correctly

Feature: Zoom Effect Animation
Scenario: Check OOXML support for Zoom animation in AOO
Given Open the sample document FFCMS2007FFCSD_Animation_FadedZoom0010.pptx in MS PowerPoint 2007
When Open it in AOO
Then It can be opened successfully
And Play it by main menu
Then It displays same between MS PowerPoint and AOO Impress

Feature: Drag and move data in spreadsheet
Scenario: Verify chart updates when moving row/column data
Given Launch application and create a sc document
And Input data into cells
And Select the data and create a chart
When Drag and move some rows/columns into the data range
Then Verify the selected rows/columns are moved correctly
And Drag and move some rows/columns inside the data range
Then Verify the movement is correct
And Drag and move some rows/columns outside the data range
Then Verify the movement is correct

Feature: 1M Rows Sort Options
Scenario: Verify multiple sort settings functionality
Given Launch application then create a sc document
When Input some data then click Data Sort
And Select an item in Sort by list and choose Ascending
Then Verify data is sorted by the selected item ascending
And Undo Redo for several times
And Save and close document
And Reopen document
Then Sort is not lost

Feature: Chart Context Menu
Scenario: Add description and name to drawing objects in chart
Given New a sc document and create a chart
And Insert a drawing object in Chart area
When Select the drawing object and right click
And Select Description and input data
Then Description is added correctly
And Select Name and input data
Then Name added correctly

Feature: Text Shrink To Fit
Scenario: Check OOXML support for text shrink to fit in AOO
Given Open the sample document MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx in MS Excel 2007
When Open it in AOO
Then It can be opened successfully
And Check the cell text display matches between MS Excel and AOO

Feature: Cell Properties Numbers Language
Scenario: Verify format cell number and language settings
Given New a spreadsheet and input a decimal
When Enter Format Cells dialog and activate Numbers tab
And Change category
Then Language list is enabled
And Select an option from Language list
Then Language is changed
And Select an option from format list
Then Specific format is selected
And Click OK button
Then Specific format should be applied properly

Feature: Cell Style Fill
Scenario: Check OOXML support for cell fill style in AOO
Given Open the sample document MS2007FFCSC_CellStyle_Fill.xlsx in MS Excel 2007
When Open it in AOO
Then It can be opened successfully
And Check the fill attributes match between MS Excel and AOO

Feature: Subtotals Recalculation
Scenario: Recalculate subtotals when data rows are deleted
Given New a spreadsheet document with subtotal data
When Click Data Subtotals
And Select Group by column and functions
And Click OK button
Then Subtotal result is displayed
And Delete rows of source data
Then The results are recalculated and refreshed automatically
And Undo and Redo
Then It works correctly

Feature: Illustration Index
Scenario: Insert and manage illustration index tables
Given New a Text Document
When Insert graphic pic1 with caption c_pic1
And Insert other graphics with different captions
And Select menu Insert Indexes and Tables
And Input title and select Illustration Index
And Select References from Display and click OK
Then Illustration index table is inserted

Feature: Font Effect support
Scenario: Check OOXML support for font effects in AOO
Given Open sample documents FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx and 0010.docx in MS Word 2007
When Open it in AOO
Then It can be opened successfully
And Check character styles to see if display matches MS Word

Feature: Create Column Chart in SC
Scenario: Create and modify column charts
Given Launch application and create a SC document
When Input data in columns and rows
And Select data and Insert Chart
Then A default Normal Column chart is created
And Change Chart Type to Percent Stacked
And For 3D chart check 3D Look and choose Box shape
And Repeat steps for Cylinder, Cone, and Pyramid

Feature: Underline style support
Scenario: Check OOXML support for underline style in AOO
Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx in MS Word 2007
When Open it in AOO
Then It can be opened successfully
And Check character styles to see if display matches MS Word

Feature: Blast Emphasis Effect
Scenario: Check OOXML support for Blast emphasis animation in AOO
Given Open the sample document FFCMS2007FFCSD_Animation_Blast0010.pptx in MS PowerPoint 2007
When Open it in AOO
Then It can be opened successfully
And Play it by main menu
Then It displays same between MS PowerPoint and AOO Impress

Feature: Nested Table Convert
Scenario: Convert nested table to text
Given New a Text Document
And Create a table with an inner table
When Focus inner table and select menu Table Convert Table to Text
And Choose an option for separate text and OK
Then Convert Table to Text Successfully
And Undo/Redo

Feature: Cell Style Border
Scenario: Check OOXML support for cell border in AOO
Given Open the sample document MS2007FFCSC_CellStyle_Border.xlsx in MS Excel 2007
When Open it in AOO
Then It can be opened successfully
And Check border attributes to see if display matches MS Excel

Feature: Number Format Currency
Scenario: Apply currency number format to table cells
Given New a Text Document
And Create a table and input numbers
When Click Table Number Format
And Change Category to Currency
And Select a format and click OK
Then The number format changes
And Copy cell number and paste to another table cell
Then Format is kept
And Undo/Redo
