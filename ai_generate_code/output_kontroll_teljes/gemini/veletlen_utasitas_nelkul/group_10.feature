# Csoport: 10
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html
# Teszt: AOOTest-1975_Animation-Extrance-Crawl_From_Left_Direction_Effect.html
# Teszt: AOOTest-740_Adjust_chart_Chart_type_Column_and_Line.html
# Teszt: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html

Feature: Text cell properties for numbers and dates
  Scenario: Verify text cell properties can be modified for numbers and dates
    Given a new spreadsheet is created
    When I input a number into a cell
    And I enter the Format Cells dialog and activate the Numbers tab
    Then the category should be General by default
    And all other controls in the dialog should be grayed out
    When I change the category to Date
    Then the category should be changed, the default date format selected, and the preview updated
    When I click the OK button
    Then the default date format should be applied properly
    When I repeat the process to select other options in the Format list
    Then the specific date format should be applied properly
    When I input a number into another cell and repeat the category change
    Then the specific date format should be applied
    When I select the two cells and enter the Format Cells dialog
    Then the category should be General when date formats are different
    When I change the category to Date and specify a format
    Then the specific date format should be applied to selected cells
    When I perform undo and redo operations
    Then undo and redo should perform properly
    When I save and close the file
    And I open the file
    Then the file should be saved properly

Feature: Create and modify charts in Spreadsheet
  Scenario: Create and modify chart types and 3D properties
    Given I launch the application and create a spreadsheet document
    When I input data in several columns and rows
    And I select the data and insert a chart
    And I click the Finish button
    Then a default Normal Column chart is created
    When I double click the chart to enter edit mode
    And I change the Chart Type from Column Stacked to Percent Stacked
    Then the chart type is changed
    When I check 3D Look in the Chart Type dialog
    And I choose Simple with Box shape
    Then a Simple Box chart is created
    When I select Simple with Cylinder shape
    Then a Simple Cylinder chart is created
    When I select Simple with Cone shape
    Then a Simple Cone chart is created
    When I select Simple with Pyramid shape
    Then a Simple Pyramid chart is created

Feature: Animation Crawl From Left effect
  Scenario: Verify OOXML support for Crawl From Left animation effect
    Given I have a sample document FFFCMS2007FFCSD_Animation_Crawl0020.pptx
    When I open the document in MS PowerPoint 2007
    And I play the animation effect
    And I open the document in AOO Impress
    Then it should open successfully
    When I play the animation in AOO
    Then it should display the same effect as in MS PowerPoint

Feature: Adjust chart types Column and Line
  Scenario: Modify Column and Line chart types
    Given a spreadsheet with data is created
    And a chart is created on the selected range
    And I double-click the chart to enter edit mode
    When I click Layout and then Chart Type
    Then the Chart Type dialog should pop up
    When I check Column and Line in the left panel
    Then Column and Line type should be displayed in the right panel
    When I select a type from the list
    Then the chart should update to the selected Column and Line type
    When I change the Number of lines
    Then the chart should update to the new setting
    When I click OK
    And I save and close the document
    And I re-open the document
    Then the chart setting should not be lost

Feature: Meta characters for Excel wildcard DCOUNT
  Scenario: Verify wildcard formula support for DCOUNT
    Given I launch the AOO application
    When I open the excel sample file wildcard_dcount.xls
    Then the sample file should be loaded successfully
    And formulas with wildcards '*', '?', and '~' should work correctly
    When I edit and save as an Excel file
    And I open the file in Excel
    Then the file should be opened successfully with no changes
    When I open the Excel file in AOO and save as an ODS file
    And I load the file in AOO
    Then the file should be opened successfully with no changes
    When I open the ODS file in AOO and save as an Excel file
    And I load the file in Excel
    Then the file should be saved successfully with no changes
