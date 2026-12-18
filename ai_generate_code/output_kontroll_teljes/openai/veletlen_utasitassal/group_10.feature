# Csoport: 10
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html
# Teszt: AOOTest-1975_Animation-Extrance-Crawl_From_Left_Direction_Effect.html
# Teszt: AOOTest-740_Adjust_chart_Chart_type_Column_and_Line.html
# Teszt: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html

Feature: Cell Properties and Chart Functionality

  Background:
    Given the application is launched

  Scenario Outline: Verify text cell properties can be applied/modified properly
    When a new spreadsheet is created
    Then the result should be "<result>"
  
    Examples:
      | result                                             |
      | New spreadsheet is created.                        |
      | Category should be General as default.            |
      | Category is changed, default date format is selected, and preview in preview field should update properly. |
      | Default date format should be applied properly.    |
      | Specific date format should be applied properly.   |
      | Undo and redo should perform properly.             |
      | File should be saved properly.                     |

  Scenario: Create a Chart in SC document
    Given a new SC document is created
    When inputting data in several columns and rows
    And selecting this data and inserting a chart
    Then a default Normal Column chart is created

  Scenario: Test Crawl From Left Direction Effect in AOO
    Given the sample document FFFCMS2007FFCSD_Animation_Crawl0020.pptx is opened in MS PowerPoint 2007
    When the document is played
    Then the animation effect should be displayed successfully
   
  Scenario: Adjust Chart Type Column and Line
    Given a chart is created on a selected range after inputting data
    When the chart is put into edit mode
    Then the Chart Type dialog pops up
    And Column and Line type is displayed in the right panel
    
  Scenario: Test Meta character for Excel wildcard DCOUNT
    Given the Excel sample file 'wildcard_dcount.xls' is opened 
    Then formulas with wildcard '*'; '?'; '~' should work correctly as expected result.
