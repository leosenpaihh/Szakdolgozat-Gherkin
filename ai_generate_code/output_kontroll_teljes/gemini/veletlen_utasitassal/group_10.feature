# Csoport: 10
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
# Teszt: AOOTest-302_Create_Bire_Chart_in_SC.html
# Teszt: AOOTest-1975_Animation-Extrance-Crawl_From_Left_Direction_Effect.html
# Teszt: AOOTest-740_Adjust_chart_Chart_type_Column_and_Line.html
# Teszt: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html

Feature: Spreadsheet and Presentation Management

  Background:
    Given the application is launched

  Scenario: Verify text cell properties for date and numbers
    Given a new spreadsheet is created
    When I input a number into a cell and select it
    And I open the Format Cells dialog and activate the Numbers tab
    Then the default category should be General
    When I change the category to Date
    Then the category should change and the default date format should be selected
    And the preview field should update properly
    When I click the OK button
    Then the default date format should be applied
    When I select other options in the Format list
    Then the specific date format should be applied
    When I perform undo and redo actions
    Then the operations should be performed properly
    And the file can be saved and reopened correctly

  Scenario Outline: Create and modify 3D charts
    Given a spreadsheet with data
    When I select the data and insert a chart
    And I double click the chart to enter edit mode
    And I change the chart type to "<Type>" with shape "<Shape>"
    Then the chart type should be updated
    Examples:
      | Type | Shape |
      | 3D Look | Box |
      | 3D Look | Cylinder |
      | 3D Look | Cone |
      | 3D Look | Pyramid |

  Scenario: Verify Crawl From Left animation effect
    Given a sample file FFFCMS2007FFCSD_Animation_Crawl0020.pptx
    When I open the file in AOO Impress
    Then it should be opened successfully
    When I play the presentation
    Then it should display the same effect as in MS PowerPoint

  Scenario Outline: Adjust Column and Line chart properties
    Given a spreadsheet with data
    And a chart is created for the data
    And the chart is in edit mode
    When I click Layout then Chart Type
    And I select "<Type>" from the list
    Then the chart should update to the selected type
    When I change the number of lines
    Then the chart should reflect the change
    And the settings should persist after saving and reopening
    Examples:
      | Type |
      | Column and Line |

  Scenario: Verify Excel wildcard DCOUNT support
    Given the sample file wildcard_dcount.xls
    When I open the file in AOO
    Then formulas with wildcards should work correctly
    When I edit and save as Excel file
    And I open it in Excel
    Then the file should load without changes
    When I open the file in AOO and save as ODS
    And I reload it in AOO
    Then the file should load without changes
    When I save the ODS as Excel again
    And I open it in Excel
    Then the file should load without changes
