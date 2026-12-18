# Csoport: 6
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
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

Feature: Data Validity Date Criteria

Scenario: Test validity date greater than criteria
Given a new spreadsheet document
When I select a cell range and open the 'Data - Validity' menu
And I select 'Date' from the 'Allow' criteria tab
And I configure the 'Error Alert' tab to show a message
And I input '02/01/08' in the range
Then the value is accepted
When I input '01/02/08' in the range
Then the value is accepted
When I input '01/01/08' in the range
Then a stop message dialog appears
When I input '12/31/07' in the range
Then a stop message dialog appears

Feature: Data Subtotals Count Numbers

Scenario: Verify Subtotals Function Count Numbers Only
Given I have a spreadsheet with team data
When I select the data range
And I open the 'Data - Subtotals' dialog
And I group by a column
And I select 'Count(numbers only)' as the function
And I click 'OK'
Then the subtotal result is displayed in hierarchy
And the formula bar shows a SUBTOTAL(2,...) formula

Feature: Writer Text Outline Effect

Scenario: Check text outline effect in ODT and DOC formats
Given I open the AOO writer
When I create a new document
And I input text and set an outline effect
And I save to ODT and reopen the document
Then the outline effect is preserved
When I save to DOC and reopen the document
Then the outline effect is preserved
And I close AOO

Feature: PowerPoint Bounce Animation

Scenario: Check OOXML Bounce Effect Animation in AOO
Given I have access to the sample document FFCMS2007FFCSD_Animation_Bounce0010.pptx
When I open the document in AOO Impress
And I play the animation
Then it displays the same effect as in MS PowerPoint

Feature: Chart Wall Context Menu

Scenario: Verify chart wall context menu operations
Given I have a new text document with a 2D chart
When I double click the chart wall
And I select a color and click 'Cancel'
Then the color is not applied
When I select a color and click 'OK'
Then the color changes
When I select 'Gradient' and click 'OK'
Then the gradient is refreshed
When I select 'Hatching' and click 'OK'
Then the hatching is applied
When I select 'Bitmap' and click 'OK'
Then the bitmap is refreshed
And I verify undo/redo functionality works for all steps

Feature: Comments Macro Support

Scenario: Verify OOXML comments macro support
Given I have the sample document FFCMS2007FFCSW_Comments_Macro.docx
When I open it in AOO Writer
Then the comments display and act the same as in MS Word

Feature: PowerPoint Shape Out Animation

Scenario: Verify OOXML Shape Out Direction Box Effect in AOO
Given I have the sample document FFCMS2007FFCSD_Animation_Box0020.pptx
When I open the document in AOO
And I play the presentation
Then it displays the same as in MS PowerPoint

Feature: Data Subtotals No Selection

Scenario: Verify behavior when no columns are selected for subtotals
Given I have a spreadsheet with data
When I open the 'Data - Subtotals' dialog
And I ensure no check boxes are selected in 'Calculate subtotals for'
And I click 'OK'
Then no subtotal results appear
And the data is sorted by the 'Group by' column
When I uncheck 'Pre-sort area according to groups' and click 'OK'
Then no subtotal results appear and data is not sorted

Feature: Nested Table Copy Column

Scenario: Verify copy column to inner table
Given I have a text document with a table
When I copy a column
And I paste it into an inner table
Then the data beyond the inner table column width is lost

Feature: Validity Text Length

Scenario: Define validity rule for text length
Given a new spreadsheet document
When I set a 'Text Length' validity rule with 'less than' 10
And I set an 'Information' error alert
And I click 'OK'
When I input a string longer than 10
Then the 'Information' message box appears
When I click 'OK'
Then the input is accepted
When I input a string longer than 10 and click 'Cancel'
Then the input is canceled

Feature: Emphasis Basic Fill Color

Scenario: Verify Fill Color Emphasis Animation
Given I have the sample document FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx
When I open the document in AOO Impress
And I play the presentation
Then it displays the same as in MS PowerPoint

Feature: Sort Language Options

Scenario: Verify sorting with Chinese characters
Given I have a spreadsheet with Chinese data
When I sort the data
Then the data is sorted in Pinyin order
And sorting is maintained after saving and reopening

Feature: Writer Text Blink Effect

Scenario: Verify text blink effect in ODT and DOC
Given I open the AOO writer
When I input text and set a blink effect
And I save to ODT and reopen
Then the blink effect persists
When I save to DOC and reopen
Then the blink effect persists

Feature: Cell Properties Alignment

Scenario: Modify text direction in cells
Given I enable CTL in language settings
When I select a cell and open 'Text and Cell Properties'
And I change the text direction
Then the direction is applied
When I select a range and change direction
Then the direction is applied to all selected cells

Feature: Pie Chart Custom Settings

Scenario: Create and reload Pie chart
Given I have a spreadsheet with data
When I insert a Pie chart with custom settings
And I save and reload the document
Then the chart settings and display are preserved

Feature: Cross Reference Endnote

Scenario: Verify OOXML cross reference support
Given I have the document MS2007FFCSW_CrossReference_Bookmark0000.docx
When I open it in AOO Writer
Then the cross reference display is the same as in MS Word

Feature: Excel Wildcard COUNTIF

Scenario: Check wildcard support for COUNTIF
Given I open 'wildcard_countif.xls' in AOO
Then formulas with '*', '?', and '~' work correctly
When I save as ODS and reload
Then the formulas are preserved

Feature: Sort Multiple Settings

Scenario: Verify sorting with multiple settings
Given I have a spreadsheet with data
When I perform a sort operation
Then the data is sorted correctly
And the sort order is preserved after saving and reopening

Feature: Writer Table Row Height

Scenario: Set and save row height
Given I have a writer document with a table
When I set a specific row height and turn off autoheight
And I save to ODT and reopen
Then the row height and autoheight settings are preserved

Feature: Writer Text Position

Scenario: Check superscript and subscript positioning
Given I have a writer document
When I set text to superscript, subscript, and normal
And I save to ODT and DOC and reopen
Then the text positions are preserved

Feature: Convert Text to Table

Scenario: Convert delimited text to table
Given I have delimited data in a cell
When I select 'Table - Convert - Text to Table'
And I choose the separator
Then the text is converted to a table successfully

Feature: Table Border Settings

Scenario: Save and reload table border settings
Given I have a writer document with a table
When I apply border lines and colors
And I save to ODT and reopen
Then the border settings are preserved

Feature: Chart Data Series Context Menu

Scenario: Verify Data Series context menu
Given I have a chart in a spreadsheet
When I select a data series and right click
Then the context menu appears
When I select 'Format Data Series' and modify settings
Then the changes are applied
When I select 'Create Data Labels'
Then the labels are added to the chart

Feature: Data Validity Shrink Window

Scenario: Verify shrink window functionality
Given a new spreadsheet
When I open the 'Validity' dialog
And I click the 'Shrink' button
And I input a range directly into the shrink window
Then the criteria is applied correctly

Feature: Graphic Bullet Indent

Scenario: Import MS Word graphic bullets
Given I open a sample document containing graphic bullets
When I increase/decrease indents and modify bullets
Then the formatting is handled correctly
And the document remains correct after saving to ODT and DOC

Feature: List Style Paragraph Style

Scenario: Link paragraph style to list style
Given a writer document
When I modify a numbering list style to level 10
And I apply a paragraph style to that level
And I save and reopen the document
Then the paragraph style is preserved

Feature: Clean Install AOO Windows

Scenario: Install AOO on Windows
Given I have the AOO installation file
When I launch the installer
And I complete the customer information
And I select a setup type
And I click install
Then AOO is installed successfully

Feature: Clean Install AOO Linux

Scenario: Install AOO on Linux
Given I have the AOO installation file
When I launch the installer
And I select the setup type
And I choose to remove or keep older versions
And I complete the installation
Then AOO is installed successfully

Feature: Spin CounterClockwise Animation

Scenario: Verify Spin CounterClockwise Emphasis
Given I have the sample document FFCMS2007FFCSD_Animation_Spin0090.pptx
When I open it in AOO Impress
And I play the animation
Then it displays the same as in MS PowerPoint
