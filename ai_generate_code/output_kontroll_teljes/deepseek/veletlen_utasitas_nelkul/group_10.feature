# Csoport: 10
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html
# Teszt: AOOTest-1975_Animation-Extrance-Crawl_From_Left_Direction_Effect.html
# Teszt: AOOTest-740_Adjust_chart_Chart_type_Column_and_Line.html
# Teszt: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html

Feature: Extend Text Cell Properties Numbers Date
  Scenario: Verify text cell properties can be applied and modified properly for numbers and date
    Given a new spreadsheet is created
    When I input a number into one cell and select the cell
    And I enter Format Cells dialog and activate Numbers tab
    Then Category should be General as default
    When I change category to Date
    Then Category is changed and default date format is selected and preview in preview field should update properly
    When I click OK button
    Then Default date format should be applied properly
    When I repeat steps 3 to 5 several times and select some other options in Format list
    Then Specific date format should be applied properly
    When I input a number into another cell and repeat steps 3 to 5
    Then Ditto
    When I select the two cells mentioned in steps 2 and 7
    And I enter Format Cells dialog and activate Numbers tab
    Then Category should be General once date formats of two cells are different
    When I change category to Date and specify a format then click OK button
    Then Specific date format should be applied to selected cells
    When I undo several times then redo several times
    Then Undo and redo should perform properly
    When I save and close file
    And I open the file
    Then File should be saved properly

Feature: Create Bire Chart in SC
  Scenario: Create Bire Chart in SC
    Given I launch application and create a SC document
    When I input some data in several columns and rows
    And I select these data and from menu Insert->Chart and then click Finish button
    Then A default Normal Column chart is created
    When I double click chart to make sure chart is in edit mode
    Then Chart type is changed
    When I change Chart Type from Column Stacked to Percent Stacked
    Then Chart type is changed
    When For 3D chart
    And In Chart Type dialog check 3D Look and choose Simple select Box for Shape option
    Then Simple Box
    When I repeat step 5 select Simple select Cylinder and click OK
    Then Simple Cylinder
    When I repeat step 5 select Simple select Cone and click OK
    Then Simple Cone
    When I repeat step 5 select Simple select Pyramid and click OK
    Then Simple Pyramid

Feature: Animation Entrance Crawl From Left Direction Effect
  Scenario: Check OOXML MS PowerPoint support with feature Crawl From Left Direction Effect Entrance Animation Effect in AOO
    Given Need apache.org account to get sample document
    When I open the sample document FFFCMS2007FFCSD_Animation_Crawl0020.pptx from svn in MS PowerPoint 2007 Play it by main menu or press F5 and See animation effect
    And I open it in AOO
    Then It can be opened successfully
    When I play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Adjust chart Chart type Column and Line
  Scenario: Adjust chart Chart type Column and Line
    Given I launch Applications and create a sc document and input data such as Item Units Counts Total Binders $3.00 38 $114.00 Desk $5.00 47 $235.00 PEN $8.00 34 $272.00 Pen Sets $12.00 15 $180.00 Pencils $1.00 55 $55.00
    When I select a range from the data then click Insert->Chart
    And I click Finish button and a chart is created on the selected range
    And I double-click the chart to chart edit mode
    When I click Layout->Chart Type
    Then Chart Type dialog pops up
    When I check Column and Line in left panel
    Then Column and Line type is displayed in right panel
    When I select one type in type list
    Then The chart changes to the selected Column and Line type
    When I change the Number of lines
    Then The chart changes to the setting
    When I click OK
    And I save and close document then re-open
    Then The chart setting is not lost

Feature: Meta character for Excel wildcard DCOUNT
  Scenario: Meta character for Excel wildcard DCOUNT
    Given I launch AOO application
    Then AOO launched successfully
    When I open excel sample file wildcard_dcount.xls with symphony
    Then Sample file should be loaded successfully
    When I check actual results
    Then Formulas with wildcard * ? ~ can work correctly as expected result
    When I edit and save as Excel file then open the sample file in excel
    Then File should be opened successfully and no change when load it in excel
    When I open this excel file in AOO and save as ODS file then load it in symphony
    Then File should be opened successfully and no change when load it in AOO
    When I open this ods file in AOO and save as Excel file again then load it in excel
    Then File should be saved successfully and no change when load it in excel
