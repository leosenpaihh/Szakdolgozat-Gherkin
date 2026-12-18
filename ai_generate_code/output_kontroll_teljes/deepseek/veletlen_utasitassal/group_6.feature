# Csoport: 6
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-399_Support_1024ColumnsData_-_Validity_-_Criteria_-Date_-_greater_than.html
# Teszt: AOOTest-358_Data-Subtotals_Function_Countnumbers_only.html
# Teszt: AOOTest-170_PureText-Outline_Effect.html
# Teszt: AOOTest-1940_Animation-Extrance-Bounce_Effect.html
# Teszt: AOOTest-636_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-1902_Comments_macro.html
# Teszt: AOOTest-1951_Animation-Extrance-Shape_Out_Direction_Box_Shape_Effect.html
# Teszt: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
# Teszt: AOOTest-703_Nested_Table_-_Copy_column_to_inner_table.html
# Teszt: AOOTest-391_Data_-_Validity_-_Text_Length_00103.html
# Teszt: AOOTest-1822_Animation-Emphasis-Basic-Fill_Color_Effect.html
# Teszt: AOOTest-346_Sort_Options_Language.html
# Teszt: AOOTest-106_PureText-Blink.html
# Teszt: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html
# Teszt: AOOTest-809_Create_a_Pie_chart_with_custom_settings.html
# Teszt: AOOTest-1944_Cross_reference_endnote.html
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF.html
# Teszt: AOOTest-351_Support_1024ColumnsSort_Options_Multiple_settings.html
# Teszt: AOOTest-92_Table-Row_Height.html
# Teszt: AOOTest-171_PureText-Position.html
# Teszt: AOOTest-702_Nested_Table_-_Convert_text_to_table.html
# Teszt: AOOTest-95_Table-Border.html
# Teszt: AOOTest-728_Chart_ContextMenu_DataSeries.html
# Teszt: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
# Teszt: AOOTest-246_Graphic_Bullet-indent.html
# Teszt: AOOTest-209_List_Style-Level_10-add_Paragraph_style.html
# Teszt: AOOTest-2181_Clean_Install_AOO_on_Windows.html
# Teszt: AOOTest-2183_Clean_Install_AOO_on_Linux.html
# Teszt: AOOTest-1881_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Two_Spins_Amount_Effect.html

Feature: Spreadsheet Data Validity Date Greater Than
  Scenario: Validate date greater than criteria
    Given a new spreadsheet document is created
    And a cell range is selected
    When the user opens Data - Validity and selects the Criteria tab
    And selects Date from the Allow list
    And selects the Error Alert tab
    And checks Show error message when invalid values are entered
    And enters error messages and clicks OK
    Then the Validity dialog is closed
    When the user inputs '02/01/08' in the range and presses Enter
    Then no message dialog appears
    When the user inputs '01/02/08' in the range and presses Enter
    Then no message dialog appears
    When the user inputs '01/01/08' in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the date input is not accepted
    When the user inputs '12/31/07' in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the date input is not accepted

Feature: Spreadsheet Data Subtotals Count Numbers Only
  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And data is inserted for Subtotals with columns Level, Code, No., Team Name
  Scenario: Calculate subtotals using Count(numbers only)
    Given the cell range for subtotals is selected
    When the user clicks Data - Subtotals
    Then the Subtotal dialog appears with the 1st Group tab active
    And the Group by combo box uses the first column label as default
    When the user selects a column label in Group by
    And selects a checkbox in Calculate subtotals for
    And selects Count(numbers only) in Use function
    And clicks OK
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When the user clicks the cell containing the subtotal result
    Then a formula =SUBTOTAL(2,...) is shown in the formula bar

Feature: Writer Pure Text Outline Effect
  Background:
    Given Apache OpenOffice is open
  Scenario: Set and verify text outline effect across formats
    When a new writer document is created
    Then the document is created successfully
    When some text is input and outline effect is set
    Then the setting is applied successfully
    When the document is saved to odt, closed, and reopened
    Then the text outline effect is the same as the setting
    When the document is saved to doc, closed, and reopened
    Then the text outline effect is the same as the setting
    When Apache OpenOffice is closed
    Then it closes successfully

Feature: Impress Animation Entrance Bounce Effect
  Scenario: Verify Bounce Effect entrance animation in OOXML presentation
    Given the sample document FFCMS2007FFCSD_Animation_Bounce0010.pptx is opened in MS PowerPoint 2007 and played
    When the document is opened in AOO
    Then it can be opened successfully
    When the presentation is played by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: Writer 2D Chart Chart Wall Area Tab Via Context Menu Cancel
  Scenario: Verify Chart Wall fill, gradient, hatching, and bitmap behavior with cancel and undo/redo
    Given a new Text Document is created
    When the user inserts a 2D chart via Insert - Object - Chart
    And double-clicks the chart to open the Chart Wall dialog
    Then the Chart Wall dialog pops out
    When the user selects a color from Fill and clicks Cancel
    Then the selected color is not applied to the chart background
    When the user clicks undo/redo from the edit menu
    Then undo and redo work correctly
    When the Chart Wall dialog is reopened and a color is selected
    Then the color changes according to the selection
    When Gradient is selected from the Fill combo box
    Then available options are listed and Automatic checkbox is checked
    When the user clicks undo/redo from the edit menu
    Then undo and redo work correctly
    When the Chart Wall dialog is reopened and a gradient is selected
    Then the selected gradient is refreshed
    When Hatching is selected from the Fill combo box and an item is chosen
    Then the selected hatching refreshes correctly
    When the user clicks undo/redo from the edit menu
    Then undo and redo work correctly
    When the Chart Wall dialog is reopened, a hatching is selected, and its background color is changed
    Then changes are refreshed correctly
    When Bitmap is selected from the Fill combo box and a bitmap is chosen
    Then the selected bitmap is refreshed
    When the user clicks undo/redo from the edit menu
    Then undo and redo work correctly
    When the Chart Wall dialog is reopened, bitmap properties are changed, and reset is clicked
    Then the bitmap is restored to its initial state

Feature: Writer Comments Macro OOXML Support
  Scenario: Verify Comments macro display in OOXML document
    Given the sample document FFCMS2007FFCSW_Comments_Macro.docx is opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    When the comments for macro are checked
    Then display and usage are the same between MS Word and AOO Writer

Feature: Impress Animation Entrance Shape Out Direction Box Shape Effect
  Scenario: Verify Box Shape entrance animation in OOXML presentation
    Given the sample document FFCMS2007FFCSD_Animation_Box0020.pptx is opened in MS PowerPoint 2007 and played
    When the document is opened in AOO
    Then it can be opened successfully
    When the presentation is played by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: Spreadsheet Data Subtotals No Column Selected
  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And data is inserted for Subtotals with columns Level, Code, No., Team Name
  Scenario: Calculate subtotals with no column selected
    Given the cell range for subtotals is selected
    When the user clicks Data - Subtotals
    Then the Subtotal dialog appears with the 1st Group tab active
    And the Group by combo box uses the first column label as default
    When no checkbox is checked in Calculate subtotals for in any tab page
    And clicks OK
    Then no subtotal results are shown
    And the data are sorted according to the values in the Group by column
    When the user presses Ctrl+Z to undo
    Then it works successfully
    When steps 2 and 3 are repeated
    And Pre-sort area according to groups is unchecked on the Options tab
    And clicks OK
    Then no subtotal results are shown
    And the data are not sorted

Feature: Writer Nested Table Copy Column To Inner Table
  Scenario: Verify copying column to inner table
    Given a new Text Document is created
    When a table is created, data is input in cells, and the table is formatted
    And a column is selected and copied
    And another table is inserted in a cell with fewer columns than the first
    And a cell in the inner table is selected and pasted
    Then the data is pasted from the cell
    And data beyond the inner table columns are lost
    And the inner table does not add columns for them
    When undo/redo is performed
    Then it succeeds

Feature: Spreadsheet Data Validity Text Length
  Background:
    Given a new spreadsheet document is created
  Scenario: Validate text length less than criteria
    Given a cell between row 32001 and row 65536 is selected
    When the user clicks Data - Validity
    Then the Validity dialog appears
    When the Criteria tab page is clicked
    Then the Criteria page is selected
    When Text Length is selected in the Allow field
    And less than is selected in the Data combo box
    Then the Maximum field appears
    When '10' is entered in the Value input field
    And the Input Help tab page is clicked
    And the title and text of the tip are entered
    And Show input help when cell is selected is clicked
    And the Error Alert tab page is clicked
    And Information is selected in the Action combo box
    And the title and error message are entered
    And Show error message when invalid values are entered is checked
    And OK is clicked
    Then the title and text of the help is displayed in a yellow tip box
    When another cell is clicked
    Then the tip disappears
    When the cell that defines the validity rule is clicked again
    Then the title and text of the help is displayed in a yellow tip box
    When a string with length greater than 10 is input into the cell
    Then the Information message box appears
    When OK is clicked
    Then the input is accepted
    When 'hijklmnopqrst' is input in the cell
    Then the Information message box appears
    When Cancel is clicked
    Then the input is canceled
    When a string with length less than 10 is input into the same cell
    Then the input is accepted
    When a number '10' is input into the same cell
    Then the input is accepted

Feature: Impress Animation Emphasis Basic Fill Color Effect
  Scenario: Verify Fill Color emphasis animation in OOXML presentation
    Given the sample document FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx is opened in MS PowerPoint 2007 and played
    When the document is opened in AOO
    Then it can be opened successfully
    When the presentation is played by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: Spreadsheet Sort Options Language
  Scenario: Verify sort by language for Chinese characters
    Given the application is launched and a new spreadsheet document is created
    When some Chinese character data is input
    Then the Sort dialog pops up
    When an item is selected in Sort by and Ascending is chosen
    Then the data is sorted by the selected item ascending in Pinyin order
    When undo and redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And reopened
    Then the data sort is not lost

Feature: Writer Pure Text Blink Effect
  Background:
    Given Apache OpenOffice is open
  Scenario: Set and verify text blink effect across formats
    When a new writer document is created
    Then the document is created successfully
    When some text is inserted and blink effect is set for the text
    Then the setting is applied successfully
    When the document is saved to odt, closed, and reopened
    Then the text blink effect is the same as the setting
    When the document is saved to doc, closed, and reopened
    Then the text blink effect is the same as the setting
    When Apache OpenOffice is closed
    Then it closes successfully

Feature: Spreadsheet Text Cell Properties Alignment Text Direction
  Background:
    Given Apache OpenOffice is launched
    And Enable for complex texts layout (CTL) is checked in Tools - Options - Language Settings - Languages
  Scenario: Verify text direction in cell properties
    Given a new spreadsheet is created
    When texts are input into a cell and the cell is selected
    And the Text and Cell Properties dialog is opened on the Alignment tab page
    And an option is selected from the Text direction list and OK is clicked
    Then the specific text direction is applied properly
    When steps 2 to 4 are repeated several times with different options
    Then the same behavior is observed
    When a cell range covering the cell is selected
    And the Text direction in Text and Cell Properties dialog is checked
    Then the Text direction is blank when multiple direction options exist in the selected range
    When an option is selected from Text direction and OK is clicked
    Then the specific text direction is applied properly to contents in all selected cells
    When undo and redo are performed several times
    Then undo and redo perform properly
    When the file is saved and closed
    And reopened
    Then the file is saved properly

Feature: Chart Create Pie Chart With Custom Settings
  Scenario: Create and verify Pie chart with custom settings
    Given a new spreadsheet document is created and data is input
    Then the document is created successfully
    When a Pie chart is inserted with custom settings
    Then it is inserted successfully
    When the settings and chart display are checked
    Then all are correct
    When the document is saved and reloaded
    And the settings and chart display are checked again
    Then saving and reloading succeed and all settings and display are correct

Feature: Writer Cross Reference Endnote OOXML Support
  Scenario: Verify cross reference endnote display in OOXML document
    Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    When the bookmark as cross reference is checked
    Then display is the same between MS Word and AOO Writer

Feature: Spreadsheet Meta Character For Excel Wildcard COUNTIF
  Scenario: Verify wildcard characters in COUNTIF formulas
    Given the application is launched
    Then AOO is launched successfully
    When the Excel sample file wildcard_countif.xls is opened in AOO
    Then the sample file is loaded successfully
    When actual results are checked
    Then formulas with wildcards '*', '?', '~' work correctly as expected
    When the file is edited and saved as Excel and opened in Excel
    Then the operation is successful
    When this Excel file is opened in AOO, saved as ODS, and loaded in Symphony
    Then it is not supported for now
    When the ODS file is opened in AOO, saved as Excel again, and loaded in Excel
    Then the file is saved successfully and no change occurs when loaded in Excel

Feature: Spreadsheet Sort Options Multiple Settings
  Scenario: Verify sort with multiple settings
    Given the application is launched and a new spreadsheet document is created
    When data is input and Data - Sort is clicked in the main menu
    Then the Sort dialog pops up
    When an item is selected in Sort by and Ascending is chosen
    Then the data is sorted by the selected item ascending
    When undo and redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And reopened
    Then the sort is not lost

Feature: Writer Table Row Height
  Background:
    Given Apache OpenOffice is open
  Scenario: Set and verify table row height
    When a new writer document is created
    Then the text document is created successfully
    When a table is inserted
    Then it is inserted successfully
    When the table first row height is set and autoheight is unchecked
    Then the setting is applied successfully
    When the document is saved to odt, closed, and reopened
    Then the document can be saved, closed, and reopened
    When the table first row height setting is checked
    Then the row height is the same as the setting and autoheight is not checked
    When Apache OpenOffice is closed
    Then it closes successfully

Feature: Writer Pure Text Position
  Background:
    Given Apache OpenOffice is open
  Scenario: Set and verify text position across formats
    When a new writer document is created
    Then the document is created successfully
    When some text is input and position is set as superscript
    Then the setting is applied successfully
    When step 2 is repeated twice and position is set as subscript and normal
    Then the settings are applied successfully
    When the document is saved to odt, closed, and reopened
    Then the text position is the same as the settings
    When the document is saved to doc, closed, and reopened
    Then the text position is the same as the settings
    When Apache OpenOffice is closed
    Then it closes successfully

Feature: Writer Nested Table Convert Text To Table
  Scenario: Verify converting text to table inside a cell
    Given a new Text Document is created
    When a table is created, data is input in a cell separated by blank, tab, or comma, and the data is selected
    And Table - Convert - Text to Table is selected
    Then the Convert Text to Table dialog pops up
    When an option for separating text is chosen and OK is clicked
    Then Text to Table conversion succeeds
    When undo/redo is performed
    Then it succeeds

Feature: Writer Table Border
  Background:
    Given Apache OpenOffice is open
  Scenario: Set and verify table border settings
    When a new writer document is created
    Then it is created successfully
    When a table is inserted and borders are set for top, bottom, left, right, horizontal, and vertical lines including line color and line style
    Then the setting is applied successfully
    When the document is saved to odt, closed, and reopened
    Then the table border settings are the same as the setting
    When Apache OpenOffice is closed
    Then it closes successfully

Feature: Chart Context Menu Data Series
  Scenario: Verify context menu on Data Series
    Given a new spreadsheet document is created, data is input, and a chart is created
    When chart title, grid, data series, and all chart elements are added and enabled
    And a data series is selected
    Then the chart area is selected correctly
    When the user right-clicks
    Then the context menu pops up
    When Format Data Series is selected
    Then the Data Series dialog pops up
    When settings are made on the dialog and OK is clicked
    Then the settings are applied to the selected Data Series correctly
    When one data series is selected in the Legend area
    Then it is selected correctly
    When the user right-clicks
    Then the context menu pops up
    When Format Data Series is selected
    Then the Data Series dialog pops up
    When settings are made on the dialog
    Then the settings are applied correctly
    When steps 3 and 4 are repeated
    And Create Data Labels is selected
    Then data labels are created for the selected data series
    When the data series selected in step 11 is selected again and right-clicked
    Then the context menu shows Delete Data Labels is added

Feature: Spreadsheet Validity Function Directly Input Value Into Shrink Window
  Scenario: Directly input legal value into shrink window
    Given the application is launched
    Then the application is launched successfully
    When a new SC document is created
    Then the document is created successfully
    When Data - Validity is clicked
    Then the Validity dialog pops up
    When the Criteria tab is switched, Cell range is selected from Allow, and Shrink is clicked
    Then the Shrink window pops up
    When a legal value such as "$A.$C$12:$E$15" is entered directly into the shrink window and Shrink is clicked
    Then the Shrink window closes and the Validity dialog is shown
    When OK is clicked in the Validity dialog
    And a legal character is input into the cell
    Then the Criteria works normally

Feature: Writer Graphic Bullet Indent
  Scenario: Verify graphic bullet indent in imported MS Word document
    Given Apache OpenOffice is launched and the sample file is opened
    Then the sample file can be opened
    When page 6 is checked for the indent graphic bullet
    Then it is the same as MS 2003 office
    When some graphic bullets are selected, indent is increased once, and the format is modified to another graphic bullet
    Then the bullet is modified correctly
    When one graphic bullet is selected with indent increased twice and deleted
    Then it is deleted successfully
    When some text is inserted between two lines with different-level graphic bullets
    Then bullets are added automatically beyond this text
    When some graphic bullets are selected, indent is increased many times, then decreased many times
    Then indent is increased and decreased correctly
    When all previous steps are undone and then redone
    Then undo and redo work correctly
    When the sample file is saved as odt and reopened with AOO
    Then it opens and all graphic bullets are shown correctly
    When the sample file is saved as doc and reopened with AOO
    Then it opens and all graphic bullets are shown correctly

Feature: Writer List Style Level 10 Add Paragraph Style
  Scenario: Verify list style with added paragraph style import and export
    Given Apache OpenOffice is launched and a new writer document is created
    Then it is created successfully
    When some text is input, style list is enabled by F11, Numbering styles is switched to, and Numbering list 5 is selected
    Then the selection succeeds
    When Modify is clicked to open the Numbering style dialog, the options tab is switched to, and level 10 is selected
    Then the paragraph style becomes enabled
    When a paragraph style such as index is selected and OK is clicked
    Then the paragraph style is applied to level 10
    When the paragraph style list is switched to and the paragraph style selected in step 4 is applied to the text
    Then it is applied successfully
    When the document is saved to odt and reopened with AOO and the paragraph style is checked
    Then it is the same as the setting

Feature: Clean Install AOO On Windows
  Background:
    Given all older product versions are uninstalled if present
  Scenario: Clean install Apache OpenOffice on Windows
    When the downloaded Apache OpenOffice file is launched to start unpacking and installation
    Then the Installation Preparation window is displayed
    When Next is clicked
    Then the Select Folder window is displayed
    When the destination folder is accepted or entered and Unpack is clicked
    Then the AOO 4.x Installation Wizard is displayed
    When Next is clicked
    Then the Customer Information window appears
    When the Customer Information form is completed and Next is clicked
    Then the Setup Type window is displayed
    When a setup type is selected and Next is clicked
    Then the Ready to Install the Program window is displayed
    When Back is clicked to return or Install is clicked to begin installation
    Then the Installation Wizard Completed window is displayed
    When Finish is clicked
    Then AOO is installed on the system
    When AOO is launched from desktop shortcut or startup group item
    Then AOO is launched

Feature: Clean Install AOO On Linux
  Scenario: Clean install Apache OpenOffice on Linux
    When the downloaded Apache OpenOffice file is launched to start unpacking and installation
    Then the Installation Preparation window is displayed
    When Next is clicked
    Then the Select Folder window is displayed
    When the destination folder is accepted or entered and Unpack is clicked
    Then the AOO 4.x Installation Wizard is displayed
    When Next is clicked
    Then the Customer Information window appears
    When the Customer Information form is completed and Next is clicked
    Then the Setup Type window is displayed
    When a setup type is selected and Next is clicked
    Then the Ready to Install the Program window is displayed
    When Back is clicked to return or Install is clicked to begin installation
    Then the Installation Wizard Completed window is displayed
    When Ready to Install options are configured per current version and Install is clicked
    Then the installation proceeds according to the version handling rules
    When Finish is clicked
    Then AOO is installed on the system
    When AOO is launched from desktop shortcut or startup group item
    Then AOO is launched

Feature: Impress Animation Emphasis Basic Spin CounterClockwise Direction Two Spins Amount Effect
  Scenario: Verify Spin CounterClockwise Two Spins emphasis animation in OOXML presentation
    Given the sample document FFCMS2007FFCSD_Animation_Spin0090.pptx is opened in MS PowerPoint 2007 and played
    When the document is opened in AOO
    Then it can be opened successfully
    When the presentation is played by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress
