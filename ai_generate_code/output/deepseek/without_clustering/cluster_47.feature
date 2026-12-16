# Cluster: 47
# AI: DEEPSEEK
# Tesztesetek száma: 3

# Source: AOOTest-302_Create_Bire_Chart_in_SC.html
Feature: Create Bar Chart in SC

  Scenario: Create a percent stacked 3D chart with simple box shape
    Given the application is launched and a SC document is created
    And some data is entered in several columns and rows
    When these data are selected and from the menu 'Insert->Chart' the 'Finish' button is clicked
    Then a default Normal Column chart is created
    When the chart is double clicked to ensure it is in edit mode
    And the Chart Type is changed from 'Column Stacked' to 'Percent Stacked'
    Then the chart type is changed
    When in the Chart Type dialog the '3D Look' is checked and 'Simple' is chosen and 'Box' is selected for the 'Shape' option
    And the previous step is repeated selecting 'Simple' with 'Cylinder' and 'OK' is clicked
    Then the simple cylinder chart is displayed
    When the previous step is repeated selecting 'Simple' with 'Cone' and 'OK' is clicked
    Then the simple cone chart is displayed
    When the previous step is repeated selecting 'Simple' with 'Pyramid' and 'OK' is clicked
    Then the simple pyramid chart is displayed

# Source: AOOTest-304_20121024_Create_Column_Chart_in_SC.html
Feature: Create Column Chart in SC

  Scenario: Create a default Normal Column chart
    Given I launch the application and create a SC document
    And I input some data in several columns and rows
    When I select these data and from menu 'Insert->Chart' and then click 'Finish' button
    Then A default Normal Column chart is created

  Scenario: Change chart type from Column Stacked to Percent Stacked
    Given A default Normal Column chart is created
    When I double click chart to make sure chart is in edit mode
    And I change Chart Type from 'Column Stacked' to 'Percent Stacked'
    Then Chart type is changed

  Scenario Outline: Apply 3D look with simple shape to the chart
    Given A default Normal Column chart is created
    When I double click chart to make sure chart is in edit mode
    And In Chart Type dialog, I check '3D Look' and choose 'Simple' and select '<shape>' for 'Shape' option
    And I click 'OK'
    Then The chart is displayed as Simple <shape>

    Examples:
      | shape    |
      | Box      |
      | Cylinder |
      | Cone     |
      | Pyramid  |

# Source: AOOTest-303_Create_Column_Chart_in_SC.html
Feature: Create Column Chart in Spreadsheet

  Scenario: Create a default Normal Column chart from selected data
    Given the application is launched and a SC document is created
    And some data is input in several columns and rows
    When the data is selected and Insert -> Chart is chosen from the menu and the Finish button is clicked
    Then a default Normal Column chart is created

  Scenario: Edit chart and change chart type from Column Stacked to Percent Stacked
    Given a chart exists in the SC document
    When the chart is double-clicked to enter edit mode
    And the Chart Type is changed from Column Stacked to Percent Stacked
    Then the chart type is changed

  Scenario: Apply Simple Box 3D look to the chart
    Given the Chart Type dialog is open for editing
    When the 3D Look checkbox is checked and Simple is selected with Box chosen for the Shape option
    Then a Simple Box 3D chart is displayed

  Scenario: Apply Simple Cylinder 3D look to the chart
    Given the Chart Type dialog is open for editing
    When Simple is selected with Cylinder chosen for the Shape option and OK is clicked
    Then a Simple Cylinder 3D chart is displayed

  Scenario: Apply Simple Cone 3D look to the chart
    Given the Chart Type dialog is open for editing
    When Simple is selected with Cone chosen for the Shape option and OK is clicked
    Then a Simple Cone 3D chart is displayed

  Scenario: Apply Simple Pyramid 3D look to the chart
    Given the Chart Type dialog is open for editing
    When Simple is selected with Pyramid chosen for the Shape option and OK is clicked
    Then a Simple Pyramid 3D chart is displayed

