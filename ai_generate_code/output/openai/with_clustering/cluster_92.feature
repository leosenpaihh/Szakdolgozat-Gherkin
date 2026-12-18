# Cluster: 92
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Drag and Move Data Functionality

  Background:
    Given Launch application and create a sc document
    Then SC document is created

  Scenario Outline: Drag and move data within and out of the data range
    When Input data into cells
    And Select the data and create a chart
    Then Chart is created correctly
    When Drag and move some rows/columns <position> in the data range
    Then Verify the selected rows/columns are moved to the position correctly

  Examples:
    | position                      |
    | inside the data range        |
    | outside the data range       |

  Scenario: Conditional formatting retention
    Given Launch application and create a sc document
    Then SC document is created
    When Input data into cells
    And Click Layout-)Style List and create some styles
    Then Verify all customize styles are created
    When Select the data and click Layout-)Cell Formatting Conditions and apply different styles according to different conditions
    Then Verify conditional formatting work correctly
    When Drag and move several rows/columns with the format inside the range which is applied the conditional formatting
    Then Verify the selected rows/columns are moved to the position correctly
    When Drag and move several rows/columns with the format outside the range which is applied the conditional formatting
    Then Verify the selected rows/columns are moved to the position correctly

  Scenario: Pivot table interaction
    Given Launch application and create a sc document
    Then SC document is created
    When Input data into cells
    And Select the data and create Pivot table
    Then Pivot table works correctly
    When Drag and move several rows/columns to the position inside the Pivot table
    Then Verify the selected rows/columns are moved to the position correctly
    When Refresh Pivot table
    Then Pivot table is refreshed and not affected by the rows/columns
    When Drag and move several rows/columns to the data in step2
    Then Verify the selected rows/columns are moved to the position correctly
    When Refresh Pivot table
    Then Pivot table is refreshed and is updated with new inserted data