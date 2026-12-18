# Csoport: 1
# Feltetel: veletlen_utasitassal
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
    Given the sample file is downloaded locally
    When AOO is started and the sample file is opened
    Then the sample file is opened successfully
    When the TOC on the first page is checked and compared with MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When the file is saved as DOC format
    Then save as is successful
    When the new saved DOC file is closed and reopened in AOO
    Then the same result is obtained as corresponding steps
    When the new saved DOC file is reopened in MS Word 2003
    Then the TOC displays well and is the same as the original doc file in MS Word 2003
    When the original sample file is opened in AOO Writer
    Then the sample file is opened successfully
    When the file is saved as ODT format and the new saved ODT file is closed and reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003


Feature: Animation Emphasis Basic Desaturate Effect

  Scenario: Verify OOXML Desaturate Basic Emphasis Animation Effect support
    Given the sample document FFCMS2007FFCSD_Animation_Desaturate0010.pptx is opened in MS PowerPoint 2007 and played
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress


Feature: 1M Rows Data Subtotals Page Break Between Groups

  Scenario: Verify subtotals with page break between groups on 1M rows data
    Given a spreadsheet document is created
    When data is input into a range of cells from row 1048560 to 1048570 with the first row as column labels and the area is selected
    And Data - Subtotals is clicked
    Then the Subtotals dialog appears
    When a column is selected in the Group By box
    And check boxes are selected in the Calculate subtotals for box
    And a function is selected in the Use function box
    And the Option tab page is clicked and Page break between groups check box is selected
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the group options and a blue page break line is inserted after each group of subtotaled data with no page break between each last subtotaled data of current level and its upper level


Feature: Pure Text Shadow

  Scenario: Verify pure text shadow settings saved to ODT and DOC
    Given AOO is open
    When a new writer document is created
    Then new is successful
    When some text is input and shadow is set
    Then setting is successful
    When the file is saved to ODT, closed and reopened to check the shadow setting
    Then it is the same as the setting in step 2
    When the file is saved to DOC, closed and reopened to check the shadow setting
    Then it is the same as the setting in step 2
    When AOO is closed
    Then close is successful


Feature: AutoText Insert AutoText by Shortcut

  Scenario: Verify AutoText insertion by shortcut
    Given a new Text Document is created
    When ELE1 is input and F3 is pressed
    Then the auto text is inserted to the document
    When Ctrl+F3 opens the Auto Text dialog and other entries shortcut are checked and Auto Text is inserted by shortcut like step 2
    Then the auto text is inserted to the document
    When an entry Shortcut is modified and inserted by the new shortcut
    Then the auto text is inserted to the document


Feature: List Style Level 4 Add Paragraph Style

  Scenario: Verify list style of added paragraph style imported and exported
    Given Apache OpenOffice is launched and a new writer document is created
    Then new is successful
    When some text is input, styles list dialog is enabled by F11, and Numbering style is selected in style type list box
    Then many styles are shown in the style box
    When Numbering list 2 style is selected
    And Modify... button is clicked and the Numbering style dialog pops up
    Then the paragraph style becomes enabled
    When one paragraph style is selected as Heading 1 and OK is clicked to close the dialog
    Then heading 1 is set successfully
    When the style type box is switched to paragraph style and heading 1 is applied to text
    Then apply is successful
    When the file is saved to ODT, reopened with AOO, and the paragraph style is checked
    Then the text in the document shows the same effect as step 6


Feature: AutoFit Column

  Scenario: Verify AutoFit optimal column width and distribute columns evenly
    Given a new Text Document is created
    When a table is created, some data is input in cells with different string lengths
    And column width is changed and Table - AutoFit - Optimal Column Width is selected
    Then the column width is adjusted to match the contents of the cell
    When Undo/Redo is performed
    Then it is successful
    When some column width is changed and then selected
    And Table - AutoFit - Distribute Columns Evenly is selected
    Then the width of the selected columns is adjusted to match the width of the widest column in the selection and the total width of the table does not exceed the width of the page


Feature: Sort Options Custom Sort Order Predefined in Preferences Copy List From

  Scenario: Verify custom sort order with copied list from preferences
    Given the application is launched and a sc document is created
    When some data is input
    And an item is selected in Sort by list and Ascending is chosen
    Then data is sorted by the selected item ascending in alphabet order
    When Undo and Redo are performed several times
    Then they work correctly
    When original data is copied to another sheet
    And an item is selected in Sort by list and Ascending is chosen
    Then data is sorted by the selected item ascending in custom order
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then data sort is not lost


Feature: Character Scale

  Scenario: Verify OOXML Character scale support
    Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the character styles are checked in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer


Feature: Animation Entrance Shape In Direction Box Shape Effect

  Scenario: Verify OOXML Shape In Direction Box Shape Effect Entrance Animation
    Given the sample document FFCMS2007FFCSD_Animation_Box0010.pptx is opened in MS PowerPoint 2007 and played
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress


Feature: Writer 2D Chart Chart Wall Transparency Tab Via Context Menu OK

  Scenario: Verify Chart Wall transparency settings via context menu
    Given a new Text Document is created
    When Insert - Object - Chart is selected and a 2D chart is created
    And the chart is double clicked to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue pops out
    When the Area tab is opened, a color is selected from Fill drop down combo box, and the Transparency tab is opened
    And no transparency is selected from Transparency mode
    Then no transparency is applied for the selected color
    When the transparency radio box is selected and its value is changed by up/down arrow from 0% to 100%
    Then the color becomes increasingly transparent as the value increases and when the value is 100% it becomes a blank area
    When the gradient radio button is selected and type, CenterX, CenterY, Angle, Border, Start Value and End Value are changed for the area
    Then the style changes accordingly
    When step 4 to step 7 are repeated for Gradient
    Then the same as above
    When step 4 to step 7 are repeated for Hatching
    Then the same as above
    When step 4 to step 7 are repeated for Bitmap
    Then the same as above
    When OK is clicked on the dialogue
    Then all the changes apply correctly
    When undo/redo is clicked from the edit menu
    Then the undo and redo work correctly


Feature: Animation Entrance Zoom Effect

  Scenario: Verify OOXML Zoom Effect Entrance Animation
    Given the sample document FFCMS2007FFCSD_Animation_FadedZoom0010.pptx is opened in MS PowerPoint 2007 and played
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress


Feature: Drag and Move Data From Row Column Header Bar Chart Updated Correctly

  Scenario: Verify chart updates when dragging rows and columns from header bar
    Given the application is launched and a sc document is created
    Then SC document is created
    When data is input into cells
    And the data is selected and a chart is created
    Then chart is created correctly
    When some rows/columns are dragged and moved into the data range
    Then the selected rows/columns are moved to the position correctly
    When some rows/columns in the data range are dragged and moved to another position inside the data range
    Then the selected rows/columns are moved to the position correctly
    When some rows/columns in the data range are dragged and moved to another position outside the data range
    Then the selected rows/columns are moved to the position correctly


Feature: 1M Rows Sort Options Multiple Settings

  Scenario: Verify sort options with multiple settings on 1M rows data
    Given the application is launched and a sc document is created
    When some data is input and Data - Sort is clicked in main menu
    Then Sort dialog pops up
    When an item is selected in Sort by list and Ascending is chosen
    Then data is sorted by the selected item ascending
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then sort is not lost


Feature: Chart Context Menu Drawing Object

  Scenario: Verify context menu on drawing object in chart
    Given a new sc document is created, some data is input and a chart is created
    When chart title, grid, data series etc are added with all chart elements enabled
    And a drawing object is inserted in Chart area and some text is input in it
    Then insert is correct
    When the inserted drawing object is selected and right clicked
    Then context menu pops up
    When Description is selected
    Then it pops up
    When some data is input and OK is clicked
    Then Description is added correctly
    When step 4 is repeated and Name is selected
    Then Object Name dialog pops up
    When data is input and OK is clicked
    Then Name is added correctly


Feature: Text Shrink To Fit

  Scenario: Verify OOXML text shrink to fit in Cell Style support
    Given the sample document MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx is opened in MS Excel 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the Cell A1, B1, C1 text is checked in step 1 and step 2
    Then it displays the same between MS Excel and AOO Calc


Feature: Extend Text Cell Properties Numbers Language

  Scenario: Verify text cell properties numbers language
    Given a new spreadsheet is created
    Then new spreadsheet is created
    When a decimal is input into one cell and the cell is selected
    And Format Cells dialog is entered and Numbers tab is activated
    Then category is General by default
    When category is changed
    Then Language list is enabled and default format is selected
    When an option is selected from Language list
    Then Language is changed, available formats in format list update, and default format is selected
    When an option is selected from format list
    Then specific format is selected and preview in preview field updates properly
    When steps 5 and 6 are repeated several times
    Then ditto
    When steps 4 to 7 are repeated several times
    Then ditto
    When OK is clicked
    Then specific format is applied properly
    When steps 2 to 9 are repeated several times
    Then ditto
    When Undo is performed several times and Redo several times
    Then Undo and redo perform properly
    When the file is saved and closed
    And the file is opened
    Then file is saved properly


Feature: Fill

  Scenario: Verify OOXML fill in Cell Style support
    Given the sample document MS2007FFCSC_CellStyle_Fill.xlsx is opened in MS Excel 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the fill attributes are checked in step 1 and step 2
    Then it displays the same between MS Excel and AOO Calc


Feature: AOO4.0 Data Subtotals Recalculate and Refresh Results When Data Rows Deleted

  Scenario: Verify subtotals recalculate and refresh results when data rows are deleted
    Given the application is launched and a new spreadsheet document is created
    When some data for Subtotals is inserted
    And the cell range to calculate subtotals for is selected with the first row as column labels
    And Data - Subtotals is clicked
    Then the Subtotal dialog appears with 1st Group tab page active and Group by combo box using the first column label as default
    When a column label is selected in the Group by combo box
    And a check box of column labels containing numbers is selected in the Calculate subtotals for box
    And a function is selected in the Use function box
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When rows of source data are deleted and the results of subtotals are checked
    Then the results are recalculated and refreshed automatically and they are correct
    When Undo and Redo are performed
    Then it works correctly


Feature: TOC Type Illustration Index

  Scenario: Verify Illustration Index table creation
    Given a new Text Document is created
    When a graphic is inserted, its name is changed to pic1, and caption c_pic1 is added
    And step 2 is repeated to insert other graphics using different name and caption content such as pic2, c_pic2
    Then several graphics are inserted
    When Insert - Indexes and Tables - Indexes and Tables... is selected in Index/Table tab
    Then Indexes and Tables dialog pops up
    When a title is input and Illustration Index is selected from Type combo box
    Then Create from section is changed
    When References is selected from Display and OK is clicked
    Then Illustration Index table is inserted
    When steps 4 and 5 are repeated to insert another Illustration Index table
    Then Illustration Index table is inserted
    When steps 4 and 5 are repeated to insert another Illustration Index table
    Then Illustration Index table is inserted
    When steps 4 and 5 are repeated to insert another Illustration Index
    Then Illustration Index table is inserted


Feature: Font Effect

  Scenario: Verify OOXML Font effect support
    Given the sample documents FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx and FFCMS2007FFCSW_CharacterStyle_FontEffect0010.docx are opened in MS Word 2007
    When the sample documents are opened in AOO
    Then they can be opened successfully
    When the character styles are checked in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer


Feature: Create Column Chart in SC

  Scenario: Verify column chart creation and 3D chart types
    Given the application is launched and a SC document is created
    When some data is input in several columns and rows
    And these data are selected and Insert - Chart is selected from menu and Finish is clicked
    Then a default Normal Column chart is created
    When the chart is double clicked to make sure chart is in edit mode
    Then chart type is changed
    When Chart Type is changed from Column Stacked to Percent Stacked
    Then chart type is changed
    When in Chart Type dialog 3D Look is checked and Simple is chosen with Box selected for Shape option
    Then Simple Box is applied
    When step 5 is repeated, Simple is selected with Cylinder and OK is clicked
    Then Simple Cylinder is applied
    When step 5 is repeated, Simple is selected with Cone and OK is clicked
    Then Simple Cone is applied
    When step 5 is repeated, Simple is selected with Pyramid and OK is clicked
    Then Simple Pyramid is applied


Feature: Column with SmartArt

  Scenario: Verify OOXML Character border support
    Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the character styles are checked in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer


Feature: Animation Emphasis Basic Blast Effect

  Scenario: Verify OOXML Blast Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Blast0010.pptx is opened in MS PowerPoint 2007 and played
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress


Feature: Nested Table Convert Table to Text

  Scenario: Verify converting nested table to text
    Given a new Text Document is created
    When a table is created, another table is created in a cell, and some data is input in it
    And the inner table is focused and Table - Convert - Table to Text is selected
    Then Convert Table to Text dialog pops up
    When an option for separate text is chosen and OK is clicked
    Then Convert Table to Text is successful
    When Undo/Redo is performed
    Then it is successful


Feature: Border

  Scenario: Verify OOXML border in Cell Style support
    Given the sample document MS2007FFCSC_CellStyle_Border.xlsx is opened in MS Excel 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the border attributes are checked in step 1 and step 2
    Then it displays the same between MS Excel and AOO Calc


Feature: Number Format Currency

  Scenario: Verify currency number format in table
    Given a new Text Document is created
    When a table is created and some numbers are input in cells
    And Table - Number Format... is clicked
    Then Number Format dialog pops up
    When Category is changed to Currency
    And one Format is selected
    And OK is clicked
    Then Number Format dialog is closed and the number in the cell changes the format as set in the dialog
    When the cell Number is copied and pasted to another table cell
    Then paste is successful and the format is kept
    When Undo/Redo is performed
    Then Undo/Redo is successful
