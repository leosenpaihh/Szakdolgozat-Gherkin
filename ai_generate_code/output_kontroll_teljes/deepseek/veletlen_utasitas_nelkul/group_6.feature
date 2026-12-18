# Csoport: 6
# Feltetel: veletlen_utasitas_nelkul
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

Feature: Spreadsheet Validity Date Criteria Greater Than
  Scenario: AOOTest-399 Support 1024 Columns Data - Validity - Criteria - Date - greater than
    Given New a sc , select a cell range and click menu 'Data -) Validity', select Criteria tab
    When select 'Date' from 'Allow'
    And select 'Error Alert' tab, check 'Show error message when invalid values are entered', input some messages in 'Error message' , click ok
    Then Validity dialog is closed
    When Input '02/01/08' in the range, press 'Enter'
    Then No message dialog
    When Input '01/02/08' in the range, press 'Enter'
    Then No message dialog
    When Input '01/01/08' in the range, press 'Enter'
    Then A stop message dialog appears
    When Press 'Enter'
    Then The date you input in step 6 is not accepted
    When Input '12/31/07' in the range, press 'Enter'
    Then A stop message dialog appears
    When Press 'Enter'
    Then The date you input in step 8 is not accepted

Feature: Data Subtotals Function Count Numbers Only
  Background:
    Given Launch application
    And Create a new spreadsheet document
    And Insert some data for Subtotals
  Scenario: AOOTest-358 Data-Subtotals Function Count numbers only
    Given Select the cell range that you want to calculate subtotals for
    When Click 'Data-) Subtotals'
    Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value
    When In the 'Group by' combo box select a column label which contains numbers or characters to group the data
    And In the 'Calculate subtotals for' box, select a check box of the column labels that you want to subtotal
    And In the 'Use function' box, select the function 'Count(numbers only)'
    And Click 'OK' button
    Then The subtotal result is displayed in hierarchy according to the 1st group option specified
    When Click the cell that contains the result of subtotal
    Then There is a formula =SUBTOTAL(2,...) shown in formula bar

Feature: Pure Text Outline Effect
  Background:
    Given open AOO
  Scenario: AOOTest-170 PureText-Outline Effect
    When new a writer document
    Then new successfully
    When iinput some text and set outline effect
    Then seting successfully
    When save to odt, close and reopen to check the text outline effect
    Then same with setting in step 2
    When save to doc, close and reopen to check the text outline effect
    Then same with setting in step 2
    When close AOO
    Then close successfully

Feature: Animation Entrance Bounce Effect
  Scenario: AOOTest-1940 Animation-Extrance-Bounce Effect
    Given Open the sample document FFCMS2007FFCSD_Animation_Bounce0010.pptx from svn in MS PowerPoint 2007 , Play it by main menu (or press F5) and See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Writer 2D Chart Chart Wall Area Tab Via Context Menu Cancel
  Scenario: AOOTest-636 Writer 2D Chart ChartWall AreaTab Via ContextMenu Cancel
    Given New a Text Document
    When Go to main menu, select Insert-)Object-)Chart and create 2D chart
    And Double click on the chart to trigger the Chart Wall dialogue
    Then The Chart Wall dialogue should pop out
    When From the drop down combo box for Fill, select color item, then from the color panel, select any color and Click on the Cancel button
    Then Verify the selected color will NOT apply to the background of the chart
    When Click undo/redo from the edit menu
    Then Verify the undo and redo works correctly
    When Open the chart wall dialogue again, and select any color
    Then Verify the color will change according to the selection
    When Select Gradient from the drop down combo box
    Then Verify the available options will be listed and Checkbox for Automatic is checked
    When Click undo/redo from the edit menu
    Then Verify the undo and redo works correctly
    When Open the chart wall dialogue again, and select any gradient
    Then Verify the selected gradient will be refreshed
    When Select Hatching from the Fill Combo box and from the listed item, select anyone from the list
    Then The selected hatching will refresh in the bottom in the right way
    When Click undo/redo from the edit menu
    Then Verify the undo and redo works correctly
    When Open the chart wall dialogue again, and select any hatching and changes its background color
    Then Verify changes will be refreshed correctly
    When Select Bitmap from the Fill drop down combo box; and select any bitmap from the list
    Then Verify the selected bitmap will be refreshed
    When Click undo/redo from the edit menu
    Then Verify the undo and redo works correctly
    When Reopen the chart wall dialogue and change the properties of the bitmap and hit reset button
    Then Verify the bitmap will be stored to the initial one

Feature: Comments Macro
  Scenario: AOOTest-1902 Comments macro
    Given Open the sample document FFCMS2007FFCSW_Comments_Macro.docx from svn in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    When Check the comments for macro in step 1 and step 2, to see display and usage in step 2 is the same with display in step 1
    Then It displays and acts same between MS Word and AOO Writer

Feature: Animation Entrance Shape Out Direction Box Shape Effect
  Scenario: AOOTest-1951 Animation-Extrance-Shape Out Direction Box Shape Effect
    Given Open the sample document FFCMS2007FFCSD_Animation_Box0020.pptx from svn in MS PowerPoint 2007 , Play it by main menu (or press F5) and See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Data Subtotals Calculate Subtotals For No Column Selected
  Background:
    Given Launch application
    And Create a new spreadsheet document
    And Insert some data for Subtotals
  Scenario: AOOTest-354 Data-Subtotals Calculate subtotals for No column selected
    Given Select the cell range that you want to calculate subtotals for
    When Click 'Data-) Subtotals'
    Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value
    When Make sure there is no check box checked in box 'Calculate subtotals for' in any tab page
    And Click 'OK' button
    Then There is no subtotal results. But the data are sorted according to the values in the column of which label is selected in combo box Group by
    When Press Ctrl_Z to Undo it
    Then It works successfully
    When Repeat step 2,3
    And Uncheck the 'Pre-sort area according to groups' on 'Options' tab page
    And Click 'OK' button
    Then There is no subtotal results. And the data are not sorted

Feature: Nested Table Copy Column To Inner Table
  Scenario: AOOTest-703 Nested Table - Copy column to inner table
    Given New a Text Document
    When Create a table, input some data in cells, and format the table
    And Select column(s), copy
    And Insert another table in a cell, make sure the column is less than the first, select a cell in inner table , paste
    Then The data is pasted from the cell, the data beyond the inner table column are lost, and the inner table does not add column for them
    When Undo/Redo
    Then Successfully

Feature: Data Validity Text Length
  Scenario: AOOTest-391 Data - Validity - Text Length 00103
    Given Create a new spreadsheet document
    When Select a cell between row 32001 and row 65536
    And Click 'Data -) Validity'
    Then The 'Validity' dialog appears
    When Click the 'Criteria' tab page
    Then The 'Criteria' page is selected
    When Click the 'Allow' field and select the item 'Text Length'
    And Click 'Data' combo box and select the item 'less than'
    Then The 'Maximum' field appears
    When Input '10' value to 'Value' input field
    And Click 'Input Help' tab page
    And Enter the title and the text of the tip
    And Click 'Show input help when cell is selected'
    And Click 'Error Alert' tab page
    And Click 'Action' combo box and select 'Information'
    And Enter the title and the error message
    And Click 'Show error message when invalid values are entered' check box
    And Click 'OK' button
    Then The title and the text of the help is displayed in a yellow tip box
    When Click another cell
    Then the tip disappear
    When Click the cell that defines validity rule again
    Then The title and the text of the help is displayed in a yellow tip box
    When Input a string which length )10 into the cell
    Then The 'Information' message box appears
    When Click the button 'OK'
    Then The input is accepted
    When Input 'hijklmnopqrst' value in the cell
    Then The 'Information' message box appears
    When Click the button 'Cancel'
    Then The input is canceled
    When Input a string which length (10 into the same cell
    Then The input is accepted
    When Input a number '10' into the same cell
    Then The input is accepted

Feature: Animation Emphasis Basic Fill Color Effect
  Scenario: AOOTest-1822 Animation-Emphasis-Basic-Fill Color Effect
    Given Open the sample document FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx from svn in MS PowerPoint 2007 , Play it by main menu (or press F5) and See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Sort Options Language
  Scenario: AOOTest-346 Sort Options Language
    Given Launch application then create a sc document
    When Input some data, for example, input some Chinese character data
    Then Sort dialog pops up
    When Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending and in Pinyin order
    When Undo * Redo for several times
    Then Work correctly
    When Save and close document
    And Reopen document
    Then Verify data sort is not lost

Feature: Pure Text Blink
  Background:
    Given Open AOO
  Scenario: AOOTest-106 PureText-Blink
    When new a writer document
    Then new successfully
    When insert some text and set blink effect fot text
    Then setting successfully
    When save to odt, close and reopen to check to text blink effect
    Then same with step 2
    When save to doc, close and reopen to check text blink effect
    Then same with step 2
    When close AOO
    Then close successfully

Feature: Extend Text Cell Properties Alignment Text Direction
  Background:
    Given AOO is installed under certain locale
    And Launch AOO
    And Check on 'Enable for complex texts layout(CTL)' in 'Tools-) Options-) Language Settings -) Languages' to show CTL font properties in Text and Cell Properties dialog
  Scenario: AOOTest-720 Extend Text Cell Properties Alignment Text direction
    When New a spreadsheet
    Then New spreadsheet is created
    When Input texts into a cell, then select the cell
    And Enter Text and Cell Properties dialog then active Alignment tab page
    And Select an option from Text direction list, then click OK button
    Then Specific text direction should be applied properly
    When Repeat steps 2 to 4 several times, try different options
    Then Ditto
    When Select a cell range which covers the cell mentioned in step 2
    Then Cells are selected
    When Check Text direction in Text and Cell Properties dialog
    Then Text direction is blank if there are more than one direction options in selected range
    When Select an option from Text direction, then click OK button
    Then Specific text direction should be applied properly to contents in all selected cells
    When Undo several times, then redo several times
    Then Undo and redo should perform properly
    When Save and close file
    And Re-open the file and check
    Then File should be saved properly

Feature: Create A Pie Chart With Custom Settings
  Scenario: AOOTest-809 Create a Pie chart with custom settings
    When New a SC document, input some data
    Then Document create successfully
    When Insert a Pie chart with custom settings
    Then Insert successfully
    When Check the settings and chart display
    Then All correct
    When Save the document and reload the document, check the settings and chart display again
    Then Save and reload document successfully, all settings and display correct

Feature: Cross Reference Endnote
  Scenario: AOOTest-1944 Cross reference endnote
    Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    When Check the bookmark as cross reference in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

Feature: Meta Character For Excel Wildcard COUNTIF
  Scenario: AOOTest-327 Meta character for Excel wildcard COUNTIF
    Given Launch application
    Then AOO launched successfully
    When Open excel sample file 'wildcard_countif.xls' with AOO
    Then Sample file should be loaded successfully
    When Check actual results
    Then Formulas with wildcard '*'; '?'; '~' can work correctly as expected result
    When Edit and save as Excel file, then open the sample file in excel
    Then Operation successfully
    When Open this excel file in AOO and save as ODS file, then load it in symphony
    Then Not support for now
    When Open this ods file in AOO and save as Excel file again, then load it in excel
    Then File should be saved successfully and no change when load it in excel

Feature: Support 1024 Columns Sort Options Multiple Settings
  Scenario: AOOTest-351 Support 1024ColumnsSort Options Multiple settings
    Given Launch application then create a sc document
    When Input some data then click Data-)Sort in main menu
    Then Sort dialog pops up
    When Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending
    When Undo * Redo for several times
    Then Work correctly
    When Save and close document
    And Reopen document
    Then Sort is not lost

Feature: Table Row Height
  Background:
    Given Open AOO
  Scenario: AOOTest-92 Table-Row Height
    When New a writer document
    Then a text document is newed successfully
    When Insert a table
    Then Inserted successfully
    When set table first row height, and check off autoheight
    Then setting successfully
    When save to odt, close and reopen the odt document
    Then can save, close and reopen
    When check the table first row height setting
    Then the table row height is same with step 2 setting, and autoheight is not checked
    When close AOO
    Then close successfully

Feature: Pure Text Position
  Background:
    Given open AOO
  Scenario: AOOTest-171 PureText-Position
    When new a writer document
    Then new successfully
    When input some text, and set position as superscript
    Then setting successfully
    When repeat step 2 for 2 times, and setting pure text position as subscript, normal
    Then setting successfully
    When save to odt, close and reopen to check the pute text position
    Then same with setting in step 2&3
    When save to doc, close and reopen to check the pure text position
    Then same with setting in step 2&3
    When close AOO
    Then close successfully

Feature: Nested Table Convert Text To Table
  Scenario: AOOTest-702 Nested Table - Convert text to table
    Given New a Text Document
    When Create a table, in a cell, input some data and separate them by blank or tab or ',' , select these data
    And Select menu Table-)Convert -)Text to Table
    Then Convert Text to Table dialog pops up
    When Choose an option for separate text according your input, OK
    Then Convert Text to Table Successfully
    When Undo/Redo
    Then Successfully

Feature: Table Border
  Background:
    Given Open AOO
  Scenario: AOOTest-95 Table-Border
    When New a writer document
    Then New successfully
    When insert table, and set table border topline, bottomlin, leftline, rightline, horizontalline, verticalline, include line color, line style
    Then setting successfully
    When sava to odt, close and reopen to check the table border setting
    Then the table border setting is same with step2 setting
    When close AOO
    Then close successfully

Feature: Chart Context Menu Data Series
  Scenario: AOOTest-728 Chart ContextMenu DataSeries
    Given New a sc document, input some data and create a chart
    When Add chart title, grid, data series etc (All chart element should be enable)
    And Select data series
    Then Chart area is select correctly. Like below picture
    When Right click mouse
    Then Pop up context menu Like below picture. (If chart is not 3D type, 3D view will not display)
    When Select Format Data Series
    Then Data Series dialog is pop up
    When Make some setting on this dialog and click ok
    Then Setting applied to select Data Series correctly
    When Select one data series in Legend area
    Then Select as below picture
    When Right click mouse
    Then Pop up below context menu
    When Select Format Data Series
    Then Pop up Data Series dialog
    When Make some setting on this dialog
    Then Setting applied correctly
    When Repeat step 3 and Step 4
    And Select Create Data Labels
    Then Data label is create for the selected data series
    When Select the data series which selected in step11 again and right click mouse
    Then Pop up menu like below . There is Delete Data labels is added

Feature: Function Directly Input Value Into Shrink Window
  Scenario: AOOTest-402 FunctionDirectly input value into shrink window 00089
    Given Launch application
    Then Application is launched successfully
    When New a SC document
    Then Document is created successfully
    When Click 'Data-)Validity...'
    Then 'Validity' dialog pop up
    When Switch 'Criteria' tab, select 'Cell range' from 'Allow' then click 'Shrink' button
    Then Shrink window pop up
    When Directly input legal value into shrink window (eg:“$A.$C$12:$E$15”) then click 'Shrink' button
    Then Shrink window close, switch back to 'Validity' dialog
    When Click 'OK' button in 'Validity' dialog
    And Input legal character into cell to check if the Criteria does work
    Then Criteria work. normally

Feature: Graphic Bullet Indent
  Scenario: AOOTest-246 Graphic Bullet-indent
    Given launch AOO, open the sample file
    Then can open the sample file
    When Go to page6, check the indent graphic bullet
    Then it should be same with MS 2003 office
    When select some graphic bullet with increase indent one time and modify to other format graphic bullet
    Then bullet will be modified correctly
    When select one graphic bullet with increase indent two times, and delete it
    Then can delete successfully
    When insert some text between two line text which have different level graphic bullets
    Then bullet will be added automatically beyond this text
    When select some graphic bullets and increase indent many times, and then decrease indent many times
    Then can increase\decrease indent correctly
    When undo all previous steps, then redo all previous steps
    Then redo\undo correctly
    When save the sample file in *.odt type, and reopen it with AOO
    Then can open it, and all graphic bullet is shown correctly
    When save the sample in *.doc type, and reopen it with AOO
    Then can open it, and all graphic bullet is shown correctly

Feature: List Style Level 10 Add Paragraph Style
  Scenario: AOOTest-209 List Style-Level 10-add Paragraph style
    When launch Apache OpenOffice and new a writer document
    Then new successfully
    When input some text, and enable "style list" by "F11", switch to "Numbering styles", and select one style as "Numbering list 5"
    Then select successfully
    When click "Modify..." button to enable "Numbering style" dialog, switch to "options" tab, and select "level 10"
    Then the "paragraph style" become enabled
    When select one paragraph style as "index" or other styles, and click "ok" button to close the dialog
    Then the paragraph style is applied on the lelvel 10
    When switch to "paragraph style" in the style list box, and apply the paragraph style selected in step 4 on the text
    Then apply successfully
    When save to odt file and reopen it with AOO, and check the paragraph style
    Then same with setting in step 4

Feature: Clean Install AOO On Windows
  Scenario: AOOTest-2181 Clean Install AOO on Windows
    Given Either using Windows Explorer or Mozilla/Netscape's Download Manager, navigate to the Apache OpenOffice file you downloaded, then launch the unpacking and installation program
    Then The Installation Preparation window is displayed to note that you need to unpack the installation files and copy them to your hard disk
    When Click Next
    Then The Select Folder window is displayed
    When Accept the destination folder name displayed in the text box or enter the name of the folder in which to save the unpacked files, and click Unpack
    Then Once the files are unpacked, the AOO 4.x Installation Wizard is displayed
    When Click Next
    Then The Customer Information window appears
    When Complete Customer Information form and click Next
    Then The Setup Type window is displayed
    When Select a setup type (Typical or Custom) and click Next
    Then The Ready to Install the Program window is displayed
    When Click the Back button to return previous windows to change your installation options, otherwise click Install to begin the installation process
    Then Once the installation process done, the Installation Wizard Completed window is displayed
    When Click the Finish button
    Then AOO is installed on your system
    When Launch AOO either from desktop shortcut or from startup group item
    Then AOO is launched

Feature: Clean Install AOO On Linux
  Scenario: AOOTest-2183 Clean Install AOO on Linux
    Given Either using Windows Explorer or Mozilla/Netscape's Download Manager, navigate to the Apache OpenOffice file you downloaded, then launch the unpacking and installation program
    Then The Installation Preparation window is displayed to note that you need to unpack the installation files and copy them to your hard disk
    When Click Next
    Then The Select Folder window is displayed
    When Accept the destination folder name displayed in the text box or enter the name of the folder in which to save the unpacked files, and click Unpack
    Then Once the files are unpacked, the AOO 4.x Installation Wizard is displayed
    When Click Next
    Then The Customer Information window appears
    When Complete Customer Information form and click Next
    Then The Setup Type window is displayed
    When Select a setup type (Typical or Custom) and click Next
    Then The Ready to Install the Program window is displayed
    When Click the Back button to return previous windows to change your installation options, otherwise click Install to begin the installation process
    Then Once the installation process done, the Installation Wizard Completed window is displayed
    When In Ready to Install the Program window: 1. If the current version is 3.x, do one of the following, and click Install - To remove 3.x and install 4.x, select Remove all older product versions. - To have both 3.x and 4.x on your computer, deselect Remove all older product versions. 2. If the current version is 4.x, but is older than the point version that you want to install, click Install
    Then 1.If the current version is 3.x, - AOO 3.x will be removed and 4.x will be installed, the startup group item, desktop icon, and entry in the Add/Remove Programs list will all refer to 4.x. - AOO 4.x is installed, each version will have its own startup group item, desktop icon, and entry in the Add/Remove Programs list. 2. If the current version is 4.x, but is older than the point version that you want to install (for example, you have 4.0.0 but want to install 4.0.1), the older version will be removed and the later one will be installed. The startup group item, desktop icon, and entry in the Add/Remove Programs list will all refer to the later version
    When Click the Finish button
    Then AOO is installed on your system (see expected result in step 8)
    When Launch AOO either from desktop shortcut or from startup group item
    Then AOO is launched (see expected result according to step 8)

Feature: Animation Emphasis Basic Spin CounterClockwise Direction Two Spins Amount Effect
  Scenario: AOOTest-1881 Animation-Emphasis-Basic-Spin CounterClockwise Direction Two Spins Amount Effect
    Given Open the sample document FFCMS2007FFCSD_Animation_Spin0090.pptx from svn in MS PowerPoint 2007 , Play it by main menu (or press F5) and See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress
