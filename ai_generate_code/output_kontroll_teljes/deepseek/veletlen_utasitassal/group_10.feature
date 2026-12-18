# Csoport: 10
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html
# Teszt: AOOTest-1975_Animation-Extrance-Crawl_From_Left_Direction_Effect.html
# Teszt: AOOTest-740_Adjust_chart_Chart_type_Column_and_Line.html
# Teszt: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html

Feature: Spreadsheet Cell Properties and Number Formatting
  Scenario: Verify text cell properties can be applied and modified for numbers and dates
    Given a new spreadsheet is created
    When a number is input into one cell and the cell is selected
    And the Format Cells dialog is opened on the Numbers tab
    Then the default category is General
    And all other controls in the dialog are grayed out when category is General
    When the category is changed to Date
    Then the category is changed, the default date format is selected, and the preview updates properly
    When the OK button is clicked
    Then the default date format is applied properly
    When steps 3 to 5 are repeated several times with other Format list options selected
    Then the specific date format is applied properly
    When a number is input into another cell and steps 3 to 5 are repeated
    Then the specific date format is applied properly
    When the two cells are selected and the Format Cells dialog is opened on the Numbers tab
    Then the category is General when the date formats of the two cells are different
    When the category is changed to Date with a specified format and OK is clicked
    Then the specific date format is applied to the selected cells
    When undo is performed several times followed by redo several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is reopened
    Then the file is saved properly

Feature: Chart Creation and Type Modification
  Scenario: Create a Bire Chart in a spreadsheet document
    Given the application is launched and a spreadsheet document is created
    And some data is input in several columns and rows
    When the data is selected and Insert Chart is chosen from the menu with the Finish button clicked
    Then a default Normal Column chart is created
    When the chart is double-clicked to enter edit mode
    Then the chart is in edit mode
    When the Chart Type is changed from Column Stacked to Percent Stacked
    Then the chart type is changed

  Scenario Outline: Modify 3D chart type options
    Given the chart is in edit mode and the Chart Type dialog is open
    When 3D Look is checked and Simple is chosen with the Shape option set to <shape>
    And OK is clicked
    Then the chart displays as Simple <shape>

    Examples:
      | shape    |
      | Box      |
      | Cylinder |
      | Cone     |
      | Pyramid  |

Feature: OOXML Animation Crawl From Left Direction Effect
  Scenario: Verify Crawl From Left Direction Effect entrance animation in OOXML
    Given the sample document FFFCMS2007FFCSD_Animation_Crawl0020.pptx is opened in MS PowerPoint 2007
    When the presentation is played by main menu or F5
    Then the animation effect is displayed
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: Adjust Chart Chart Type Column and Line
  Scenario: Modify chart type to Column and Line
    Given the application is launched and a spreadsheet document is created with sample data
    And a range is selected from the data and Insert Chart is clicked
    And the Finish button is clicked to create a chart on the selected range
    And the chart is double-clicked to enter edit mode
    When Layout Chart Type is clicked
    Then the Chart Type dialog pops up
    When Column and Line is checked in the left panel
    Then the Column and Line type is displayed in the right panel
    When one type is selected in the type list
    Then the chart changes to the selected Column and Line type
    When the Number of lines is changed
    Then the chart changes to the setting
    When OK is clicked and the document is saved, closed, and reopened
    Then the chart setting is not lost

Feature: Excel Wildcard Meta Character DCOUNT
  Scenario: Verify Excel wildcard meta characters work with DCOUNT
    Given the AOO application is launched
    When the Excel sample file wildcard_dcount.xls is opened
    Then the sample file is loaded successfully
    And formulas with wildcard characters asterisk, question mark, and tilde work correctly as expected
    When the file is edited and saved as an Excel file and opened in Excel
    Then the file is opened successfully with no change when loaded in Excel
    When the Excel file is opened in AOO and saved as an ODS file and loaded in symphony
    Then the file is opened successfully with no change when loaded in AOO
    When the ODS file is opened in AOO and saved as an Excel file again and loaded in Excel
    Then the file is saved successfully with no change when loaded in Excel
