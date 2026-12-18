# Csoport: 10
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html
# Teszt: AOOTest-1975_Animation-Extrance-Crawl_From_Left_Direction_Effect.html
# Teszt: AOOTest-740_Adjust_chart_Chart_type_Column_and_Line.html
# Teszt: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html

Feature: Cell Properties and Chart Functionality Tests

Background:
  Given AOO application is launched

Scenario: Verify text cell properties can be applied/modified properly - numbers - date
  When New a spreadsheet
  Then New spreadsheet is created
  When Input a number into one cell, then select the cell
  When Enter 'Format Cells' dialog and active Numbers tab
  Then Category should be General as default
  When Change category to Date
  Then Category is changed, default date format is selected, and preview in preview field should update properly
  When Click OK button
  Then Default date format should be applied properly
  When Repeat steps 3 to 5 several times, select some other options in Format list
  Then Specific date format should be applied properly
  When Input a number into another cell, then repeat steps 3 to 5
  Then Ditto
  When Select the two cells mentioned in steps 2 and 7
  When Enter 'Format Cells' dialog and active Numbers tab
  Then Category should be General, once date formats of two cells are different
  When Change category to Date, and specify a format, then click OK button
  Then Specific date format should be applied to selected cells
  When Undo several times, then redo several times
  Then Undo and redo should perform properly
  When Save and close file
  When Open the file
  Then File should be saved properly

Scenario: Create a Bire Chart in SC
  When Launch application and create a SC document
  When Input some data in several columns and rows
  When Select these data and from menu 'Insert-)Chart' and then click 'Finish' button
  Then A default Normal Column chart is created
  When Double click chart to make sure chart is in edit mode
  Then Chart type is changed
  When Change Chart Type from 'Column Stacked' to 'Percent Stacked'
  Then Chart type is changed
  When In Chart Type dialog, check '3D Look' and choose 'Simple' select 'Box' for 'Shape' option
  Then Simple Box is displayed
  When Repeat step 5, select 'Simple' select 'Cylinder' and click 'OK'
  Then Simple Cylinder is displayed
  When Repeat step 5, select 'Simple' select 'Cone' and click 'OK'
  Then Simple Cone is displayed
  When Repeat step 5, select 'Simple' select 'Pyramid' and click 'OK'
  Then Simple Pyramid is displayed

Scenario: Check OOXML support with Crawl From Left Direction Effect Animation
  When Open the sample document FFFCMS2007FFCSD_Animation_Crawl0020.pptx from svn in MS PowerPoint 2007
  When Play it by main menu (or press F5)
  Then animation effect is displayed
  When Open it in AOO
  Then It can be opened successfully
  When Play it by main menu (or press F5)
  Then It displays same between MS PowerPoint and AOO Impress

Scenario: Adjust chart type to Column and Line
  When Launch Applications and create a sc document and input data
  When Select a range from the data then click Insert-)Chart
  When Click Finish button
  Then a chart is created on the selected range
  When Double-click the chart to chart edit mode
  When Click Layout-)Chart Type
  Then Chart Type dialog pops up
  When Check Column and Line in left panel
  Then Column and Line type is displayed in right panel
  When Select one type in type list
  Then The chart changes to the selected Column and Line type
  When Change the Number of lines
  Then The chart changes to the setting
  When Click OK
  Then The chart setting is not lost
  When Save and close document then re-open
  Then The chart setting is not lost

Scenario: Test meta character for Excel wildcard DCOUNT
  When Launch AOO application
  Then AOO launched successfully
  When Open excel sample file 'wildcard_dcount.xls' with symphony
  Then Sample file should be loaded successfully
  When Check actual results
  Then Formulas with wildcard '*'; '?'; '~' can work correctly as expected result
  When Edit and save as Excel file, then open the sample file in excel
  Then File should be opened successfully and no change when load it in excel
  When Open this excel file in AOO and save as ODS file, then load it in symphony
  Then File should be opened successfully and no change when load it in AOO
  When Open this ods file in AOO and save as Excel file again, then load it in excel
  Then File should be saved successfully and no change when load it in excel
