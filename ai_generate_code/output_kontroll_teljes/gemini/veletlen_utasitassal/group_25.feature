# Csoport: 25
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html
# Teszt: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html

Feature: Chart management in Writer

  Scenario: Verify chart wall position and size auto-fit
    Given I have a new text document
    And I create a chart in the document
    When I select the wall of the chart
    And I open the Position and Size dialog
    And I set the Position Base Point to "bottom-left"
    And I set "Position Y" to "0"
    Then the "Position Y" value should be "0.62"
    And I set "Position X" to "0"
    Then the "Position X" value should be "0.81"
    And I set the Position Base Point to "middle-center"
    Then the "Position Y" value should be "0.31"
    And I set "Position Y" to "100"
    Then the "Position Y" value should be "3.23"
    And I set "Position X" to "100"
    Then the "Position X" value should be "5.90"
    And I set the Size Base Point to "bottom-left"
    And I set "Width" to "0"
    Then the "Width" value should be "0.01"
    And I set "Height" to "0"
    Then the "Width" value should be "0.02"
    And I uncheck "Keep ratio"
    And I set "Width" to "100"
    Then the "Width" value should be "5.71"
    And I set "Height" to "100"
    Then the "Height" value should be "5.19"
    And I press "Cancel"
    Then the dialog is closed

  Scenario: Create column chart from existing table
    Given I have launched the application and created a text document
    And I have a table in the document
    When I select the table
    And I navigate to "Insert" then "Object" then "Chart"
    Then the "Chart Wizard" dialog should appear
    When I modify the data in the table
    Then the chart should refresh correctly
