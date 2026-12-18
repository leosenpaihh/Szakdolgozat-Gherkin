# Csoport: 6
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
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

Feature: AOO Test Cases

  Background: 
    Given AOO is open

  Scenario: AOOTest-399 Support 1024 Columns Data - Validity - Criteria - Date - greater than
    Given I select a cell range and click menu 'Data -) Validity'
    And I select 'Date' from 'Allow'
    And I check 'Show error message when invalid values are entered'
    And I input some messages in 'Error message' 
    And I click OK
    When I input '02/01/08' in the range
    Then No message dialog should appear
    When I input '01/02/08' in the range
    Then No message dialog should appear
    When I input '01/01/08' in the range
    Then A stop message dialog appears
    When I press Enter
    Then The date I input in step 6 is not accepted
    When I input '12/31/07' in the range
    Then A stop message dialog appears
    When I press Enter
    Then The date I input in step 8 is not accepted

  Scenario: AOOTest-358 Data-Subtotals Function Count numbers only
    Given I launch application
    And I create a new spreadsheet document
    And I insert some data for Subtotals
    When I select the cell range that you want to calculate subtotals for
    And I click 'Data-) Subtotals'
    Then The 'Subtotal' dialog appears
    When I select a column label which contains numbers or characters to group the data
    And I select a check box of the column labels that you want to subtotal
    And I select the function 'Count(numbers only)'
    And I click 'OK' button
    Then The subtotal result is displayed in hierarchy according to the 1st group option specified
    When I click the cell that contains the result of subtotal
    Then There is a formula =SUBTOTAL(2,...) shown in formula bar

  Scenario: AOOTest-170 PureText-Outline Effect
    Given I open AOO
    When I create a writer document
    And I input some text and set outline effect
    Then setting successfully
    When I save to odt and close
    And I reopen to check the outline effect
    Then same with setting in step 2
    When I save to doc and close
    And I reopen to check the outline effect
    Then same with setting in step 2
    When I close AOO
    Then close successfully

  Scenario: AOOTest-1940 Animation-Entrance-Bounce Effect
    Given I check OOXML(MS PowerPoint) support with feature Bounce Effect Entrance Animation Effect in AOO
    When I open the sample document from svn in MS PowerPoint 2007
    And I play it by main menu
    Then I see animation effect
    When I open it in AOO
    Then It can be opened successfully
    When I play it by main menu
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-636 Writer 2D Chart Chart Wall Area Tab Via Context Menu Cancel
    Given I create a new Text Document
    When I select Insert-)Object-)Chart and create 2D chart
    And I double click on the chart to trigger the Chart Wall dialog
    Then The Chart Wall dialog should pop out
    When I select a color item and click Cancel button
    Then Verify the selected color will NOT apply to the background of the chart
    When I click undo/redo from the edit menu
    Then Verify the undo and redo works correctly

  Scenario: AOOTest-1902 Comments macro
    Given I check OOXML(MS Word) support with feature Comments (macro) in AOO
    When I open the sample document in MS Word 2007
    Then It can be opened successfully
    When I check the comments for macro
    Then It displays and acts same between MS Word and AOO Writer

  Scenario: AOOTest-1951 Animation-Entrance-Shape Out Direction Box Shape Effect
    Given I check OOXML(MS PowerPoint) support with feature Shape Out Direction Box Shape Effect in AOO
    When I open the sample document from svn in MS PowerPoint 2007
    And I play it by main menu
    Then I see animation effect
    When I open it in AOO
    Then It can be opened successfully
    When I play it by main menu
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-354 Data-Subtotals Calculate subtotals for No column selected
    Given I launch application
    And I create a new spreadsheet document
    And I insert some data for Subtotals
    When I select the cell range that you want to calculate subtotals for
    And I click 'Data-) Subtotals'
    Then The 'Subtotal' dialog appears
    When I ensure there is no check box checked in box 'Calculate subtotals for'
    And I click 'OK' button
    Then There are no subtotal results

  Scenario: AOOTest-703 Nested Table - Copy column to inner table
    Given I create a new Text Document
    When I create a table and input some data in cells
    And I select column(s) and copy
    And I insert another table in a cell and select a cell in inner table to paste
    Then The data is pasted from the cell

  Scenario: AOOTest-391 Data - Validity - Text Length 
    Given I create a new spreadsheet document
    When I select a cell between row 32001 and row 65536
    And I click 'Data -) Validity'
    Then The 'Validity' dialog appears
    When I click the 'Criteria' tab page
    And I select 'Text Length' from 'Allow'
    And I select 'less than' from 'Data'
    And I input '10' value to 'Value' input field
    Then The title and the text of the help are displayed in a yellow tip box

  Scenario: AOOTest-1822 Animation-Emphasis-Basic-Fill Color Effect
    Given I check OOXML(MS PowerPoint) support with feature Fill Color Basic Emphasis Animation Effect in AOO
    When I open the sample document from svn in MS PowerPoint 2007
    And I play it by main menu
    Then I see animation effect

  Scenario: AOOTest-346 Sort Options Language
    Given I launch application then create a sc document
    When I input some data
    Then Sort dialog pops up
    When I select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending

  Scenario: AOOTest-106 PureText-Blink
    Given I open AOO
    When I create a writer document
    And I insert some text and set blink effect
    Then setting successfully
    When I save to odt, close and reopen
    Then same with step 2

  Scenario: AOOTest-720 Extend Text Cell Properties Alignment Text direction
    Given I launch AOO
    When I create a new spreadsheet
    Then New spreadsheet is created
    When I input texts into a cell and select the cell
    And I active Alignment tab page
    And I select an option from Text direction list
    Then Specific text direction should be applied properly

  Scenario: AOOTest-809 Create a Pie chart with custom settings
    Given I create a Pie chart with custom settings
    Then Document create successfully
    When I insert a Pie chart with custom settings
    Then Insert successfully
    When I check the settings and chart display
    Then All correct

  Scenario: AOOTest-1944 Cross reference endnote
    Given I check OOXML(MS Word) support with feature Cross reference(endnote) in AOO
    When I open the sample document in MS Word 2007
    Then It can be opened successfully
    When I check the bookmark as cross reference
    Then It displays same between MS Word and AOO Writer

  Scenario: AOOTest-327 Meta character for Excel wildcard COUNTIF
    Given I launch application
    And I open excel sample file 'wildcard_countif.xls' with AOO
    Then Sample file should be loaded successfully
    When I check actual results
    Then Formulas with wildcard '*' can work correctly as expected result

  Scenario: AOOTest-351 Support 1024 Columns Sort Options Multiple settings
    Given I launch application then create a sc document
    When I input some data then click Data-)Sort in main menu
    Then Sort dialog pops up
    When I select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending

  Scenario: AOOTest-92 Table-Row Height
    Given I open AOO
    When I create a new writer document
    And I insert a table
    And I set table first row height and check off auto height
    Then setting successfully
    When I save to odt and close
    And I reopen the odt document
    Then the table row height is same with step 2 setting

  Scenario: AOOTest-171 PureText-Position
    Given I open AOO
    When I create a new writer document
    And I input some text and set position as superscript
    Then setting successfully
    When I repeat step 2 and set pure text position as subscript and normal
    Then setting successfully

  Scenario: AOOTest-702 Nested Table - Convert text to table
    Given I create a new Text Document
    When I create a table, input some data and separate them by blank or tab or ','
    And I select menu Table-)Convert -)Text to Table
    Then Convert Text to Table dialog pops up
    When I choose an option for separate text according your input and click OK
    Then Convert Text to Table Successfully

  Scenario: AOOTest-95 Table-Border
    Given I open AOO
    When I create a new writer document
    And I insert table and set table border
    Then setting successfully
    When I save to odt and close
    And I reopen to check the table border setting
    Then the table border setting is same with step 2 setting

  Scenario: AOOTest-728 Chart ContextMenu DataSeries
    Given I create a new sc document, input some data and create a chart
    When I add chart title, grid, data series etc
    And I select data series
    Then Chart area is selected correctly
    When I right click mouse
    Then Pop up context menu appears
    When I select Format Data Series
    Then Data Series dialog is pop up

  Scenario: AOOTest-402 Function Directly input value into shrink window
    Given I launch application
    And I create a new SC document
    When I click 'Data-)Validity...'
    Then 'Validity' dialog pop up
    When I switch 'Criteria' tab, select 'Cell range' from 'Allow' then click 'Shrink' button
    Then Shrink window pop up
    When I directly input legal value into shrink window
    And I click 'Shrink' button
    Then Shrink window closes and switches back to 'Validity' dialog

  Scenario: AOOTest-246 Graphic Bullet-indent
    Given I launch AOO
    And I open the sample file
    When I go to page 6, check the indent graphic bullet
    Then it should be same with MS 2003 office
    When I select some graphic bullet and modify to other format graphic bullet
    Then bullet will be modified correctly

  Scenario: AOOTest-209 List Style-Level 10-add Paragraph style
    Given I launch Apache OpenOffice and create a new writer document
    When I input some text and enable "style list"
    And I select one style as "Numbering list 5"
    Then select successfully
    When I click "Modify..." button to enable "Numbering style" dialog
    And I select one paragraph style as "index" or other styles
    Then the paragraph style is applied on the level 10

  Scenario: AOOTest-2181 Clean Install AOO on Windows
    Given I have no older product versions
    When I navigate to the Apache OpenOffice file and launch the unpacking and installation program
    Then The Installation Preparation window is displayed
    When I click Next
    Then The Select Folder window is displayed
    When I accept the destination folder name and click Unpack
    Then The AOO 4.x Installation Wizard is displayed

  Scenario: AOOTest-2183 Clean Install AOO on Linux
    Given I navigate to the Apache OpenOffice file and launch the unpacking and installation program
    When I click Next
    Then The Select Folder window is displayed
    When I accept the destination folder name and click Unpack
    Then The AOO 4.x Installation Wizard is displayed
  
  Scenario: AOOTest-1881 Animation-Emphasis-Basic-Spin CounterClockwise Direction Two Spins Amount Effect
    Given I check OOXML(MS PowerPoint) support with feature Spin CounterClockwise Direction Two Spins Amount Basic Emphasis Animation Effect in AOO
    When I open the sample document from svn in MS PowerPoint 2007
    And I play it by main menu
    Then I see animation effect
    When I open it in AOO
    Then It can be opened successfully
    When I play it by main menu
    Then It displays same between MS PowerPoint and AOO Impress
