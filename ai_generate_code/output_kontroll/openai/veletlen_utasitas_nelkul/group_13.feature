# Csoport: 13
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1851_Animation-Emphasis-Basic-Lighten_Effect.html
# Teszt: AOOTest-2183_Clean_Install_AOO_on_Linux.html
# Teszt: AOOTest-2182_Upgrade_Install_AOO_on_Windows.html
# Teszt: AOOTest-743_Adjust_chart_Chart_type_Line_Smooth_lines.html
# Teszt: AOOTest-357_Data-Subtotals_Function_Average.html
# Teszt: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
# Teszt: AOOTest-359_Data-Subtotals_Function_Max.html
# Teszt: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-1773_Fill.html
# Teszt: AOOTest-1829_Column_with_chart.html
# Teszt: AOOTest-88_TOC-CustomerFile.html
# Teszt: AOOTest-1965_Footnotes_Endnotes_FootnotesPosition.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
# Teszt: AOOTest-367_Data-Subtotals_No_column_selected_for_Group_by.html
# Teszt: AOOTest-1778_Animation-Emphasis-Basic-Change_Font_Effect.html
# Teszt: AOOTest-363_Data-Subtotals_Function_Sum.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html
# Teszt: AOOTest-2181_Clean_Install_AOO_on_Windows.html
# Teszt: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-728_Chart_ContextMenu_DataSeries.html

Feature: OOXML Support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Check OOXML(MS PowerPoint) support with feature Lighten Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Lighten0010.pptx" in MS PowerPoint 2007
    Then I should see the animation effect when playing it
    When I open it in AOO
    Then it should be opened successfully
    When I play it in AOO
    Then it should display the same result as in MS PowerPoint

  Scenario: Clean Install AOO on Linux
    When I navigate to the Apache OpenOffice file and launch the unpacking and installation program
    Then the Installation Preparation window is displayed
    When I click Next
    Then the Select Folder window is displayed
    When I accept the destination folder and click Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When I click Next
    Then the Customer Information window appears
    When I complete the Customer Information form and click Next
    Then the Setup Type window is displayed
    When I select a setup type and click Next
    Then the Ready to Install the Program window is displayed
    When I click Install
    Then the Installation Wizard Completed window is displayed
    When I launch AOO
    Then AOO should be launched successfully

  Scenario: Upgrade Install AOO on Windows
    Given there are older product versions installed
    When I navigate to the Apache OpenOffice file and launch the unpacking and installation program
    Then the Installation Preparation window is displayed
    When I click Next
    Then the Select Folder window is displayed
    When I accept the destination folder and click Unpack
    Then the AOO 4.x Installation Wizard is displayed
    When I click Next
    Then the Customer Information window appears
    When I complete the Customer Information form and click Next
    Then the Setup Type window is displayed
    When I select a setup type and click Next
    Then the Ready to Install the Program window is displayed
    When I click Install
    Then the Installation Wizard Completed window is displayed
    When I launch AOO
    Then AOO should be launched successfully

  Scenario: Adjust chart type to Line with Smooth lines
    Given I launch the application and create a spreadsheet document
    When I input data and select a range
    Then I should click Insert -> Chart
    When I click the Finish button
    Then a chart should be created on the selected range
    When I double-click the chart to enter edit mode
    Then I should click Layout -> Chart Type
    When I check 'Line' in the left panel
    Then the line type should be displayed in the right panel
    When I select a type in the type list
    Then the chart should change to the selected Line type
    When I check 'Smooth lines' and click Properties
    Then the Smooth Lines dialog should pop up
    When I adjust the Resolution and Data points order then click OK
    Then the smooth lines properties should be saved
    When I save and close the document then re-open
    Then the chart setting should not be lost

  Scenario: Data Subtotals Function Average
    Given I launch the application and create a new spreadsheet document
    When I insert data for Subtotals
    Then I should select the cell range for subtotals
    When I click 'Data -> Subtotals'
    Then the 'Subtotal' dialog should appear
    When I select a column label in 'Group by' combo box
    Then I should select the function 'Average' in 'Use function' box
    When I click 'OK' button
    Then the subtotal result should be displayed in hierarchy
    When I select the cell that contains the result of subtotal
    Then there should be a formula displayed in the formula bar

  Scenario: Default jumping TOC
    Given I create a new text document
    When I input two paragraphs and assign headings
    Then I should click 'Insert -> Index and Tables -> Indexes and Tables...'
    When I click OK 
    Then a default Index/Table should be inserted correctly
    When I change the second paragraph style to Heading 3
    Then I should right-click on the TOC and select Update
    Then the TOC should update correctly

  Scenario: Data Subtotals Function Max
    Given I launch the application and create a new spreadsheet document
    When I insert data for Subtotals
    Then I should select the cell range for subtotals
    When I click 'Data -> Subtotals'
    Then the 'Subtotal' dialog should appear
    When I select a column label in 'Group by' combo box
    Then I should select the function 'Max' in 'Use function' box
    When I click 'OK' button
    Then the subtotal result should be displayed in hierarchy
    When I select the cell that contains the result of subtotal
    Then there should be a formula displayed in the formula bar

  Scenario: Chart Wall Transparency
    Given I create a new text document
    When I insert a chart and trigger the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When I select transparency options and change values
    Then I should verify the transparency change applies correctly
    When I click the CANCEL button
    Then no changes should apply

  Scenario: Check OOXML(MS Excel) support with feature fill in Cell Style
    When I open the sample document "MS2007FFCSC_CellStyle_Fill.xlsx" in MS Excel 2007
    Then I should check fill attributes
    When I open it in AOO
    Then it should be opened successfully
    When I check the fill attributes
    Then the display should be the same between MS Excel and AOO Calc

  Scenario: Check OOXML(MS Word) support with feature Underline style
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx" in MS Word 2007
    Then it should be opened successfully
    When I open it in AOO
    Then it should be opened successfully
    When I check character styles
    Then the display should be the same between MS Word and AOO Writer

  Scenario: Validate customer file TOC
    Given the sample files come from customers
    When I open the sample file in AOO
    Then it should open successfully
    When I check the TOC in the first page against MS Word 2003
    Then the TOC should match
    When I save it as DOC format
    Then it should save successfully
    When I repeat the check for the new saved DOC file
    Then the TOC should match
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC should display correctly
  
  Scenario: Check OOXML(MS Word) support with Footnotes&Endnotes
    When I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" in MS Word 2007
    Then it should be opened successfully
    When I open it in AOO
    Then it should be opened successfully
    When I check bookmark as cross references
    Then the display should be the same between MS Word and AOO Writer

  Scenario: Validate sorting functionality
    When I launch application and create a new spreadsheet document
    Then I should input some data and click 'Data -> Sort'
    When I select an item in 'Sort by' list and choose 'Ascending'
    Then the data should be sorted accordingly
    When I undo and redo several times
    Then it should work correctly
    When I save and close the document
    Then I should reopen it and sort by another item in 'Then by' list and choose 'Descending'
    Then the data should be sorted accordingly

  Scenario: Create Column Chart in SC
    When I launch the application and create a SC document
    Then I should input some data and insert a chart
    When I double-click the chart to enter edit mode
    Then I should change the chart type
    When I check '3D Look' and make various selections
    Then the chart type should change accordingly

  Scenario: TOC with Illustration Index
    When I create a new text document and insert graphics
    Then I should insert Index/Table dialog
    When I input a title and select Illustration Index from Type combo box
    Then Illustration Index table should be inserted
    When I repeat for more illustration indexes
    Then multiple Illustration Index tables should be inserted

  Scenario: Data Subtotals with no column selected
    Given I launch the application and create a new spreadsheet document
    When I select the cell range for subtotals
    Then I should click 'Data -> Subtotals'
    When I select '-none-' in 'Group by'
    Then I should not check any in 'Calculate subtotals for'
    When I click 'OK'
    Then there should be no subtotal result displayed

  Scenario: Check OOXML(MS PowerPoint) support with Change Font Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_10.pptx" in MS PowerPoint 2007
    Then I should see the animation effect when playing it
    When I open it in AOO
    Then it should be opened successfully
    When I play it in AOO
    Then it should display the same result as in MS PowerPoint

  Scenario: Data Subtotals Function Sum
    Given I launch the application and create a new spreadsheet document
    When I insert some data for Subtotals
    Then I should select the cell range for subtotals
    When I click 'Data -> Subtotals'
    Then the 'Subtotal' dialog should appear
    When I select a column label in 'Group by'
    Then I should select the function 'Sum' in 'Use function' box
    When I click 'OK' button
    Then the subtotal result should be displayed in hierarchy

  Scenario: Meta character for Spreadsheet regular expression, HLOOKUP
    When I launch the AOO application
    Then it should launch successfully
    When I open the ods sample file
    Then the sample file should load successfully
    When I check actual results for wildcard formulas
    Then they should work correctly as expected
    When I save the sample file as an Excel file
    Then it should not support saving

  Scenario: Clean Install AOO on Windows with no previous versions
    Given there are no older product versions
    When I navigate to the Apache OpenOffice file and launch the unpacking and installation program
    Then the Installation Preparation window should be displayed
    When I click Next
    Then the Select Folder window should be displayed
    When I accept the destination folder and click Unpack
    Then the AOO 4.x Installation Wizard should be displayed
    When I click Next
    Then the Customer Information window should appear
    When I complete the Customer Information form and click Next
    Then the Setup Type window should be displayed
    When I select a setup type and click Next
    Then the Ready to Install the Program window should be displayed
    When I click Install
    Then the Installation Wizard Completed window should be displayed
    When I click the Finish button
    Then AOO should be installed on my system
    When I launch AOO
    Then AOO should be launched

  Scenario: Cell not locked after switching from validity to source cells
    When I open the sample file
    Then I should select a value for Cell F19
    When I select a cell from F14 to F17
    Then I should be able to enter edit mode
    When I repeat several times
    Then the cells in sheet1 should remain editable

  Scenario: Chart Context Menu for Data Series
    Given I create a new sc document and input data
    When I create a chart and add elements
    Then I should select the data series
    When I right-click
    Then the context menu should pop up
    When I select Format Data Series
    Then the Data Series dialog should pop up
    When I apply settings and click OK
    Then the settings should apply correctly
    When I repeat for a data series in Legend area
    Then the settings should apply correctly
    When I select Create Data Labels
    Then a data label should be created for the selected data series 
    When I right-click on the selected data series again
    Then the delete data labels option should be available in the pop-up menu
