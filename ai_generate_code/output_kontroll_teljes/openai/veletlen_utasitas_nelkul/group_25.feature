# Csoport: 25
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html
# Teszt: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html

Feature: Writer Chart Wall Position and Size AutoFit

  Background: 
    Given I have launched AOO and created a text document

  Scenario: Adjust wall position and size
    When I create a chart with any type in the new created document
    And I select the Wall inside the new created chart
    Then the Wall could be selected
    When I right click on the Wall
    Then the item 'Position and Size...' inside the pop up context menu should be displayed
    When I choose the item 'Position and Size...' item
    Then the 'Position and Size' dialog created correctly
    When I change the selected point in 'Base Point' in group 'Position' to the bottom-left one
    When I change value inside spin box 'Position Y' to '0' and leave focus from said spin box
    Then the value inside spin box 'Position Y' changed to 0.62
    When I change value inside spin box 'Position X' to '0' and leave focus from said spin box
    Then the value inside spin box 'Position X' changed to 0.81
    When I change the selected point in 'Base Point' in group 'Position' to the middle-center one
    Then the value inside spin box 'Position Y' changed to 0.31
    When I change value inside spin box 'Position Y' to '100' and leave focus from said spin box
    Then the value inside spin box 'Position Y' changed to 3.23
    When I change value inside spin box 'Position X' to '100' and leave focus from said spin box
    Then the value inside spin box 'Position X' changed to 5.90
    When I change the selected point in 'Base Point' in group 'Size' to the bottom-left one
    When I change value inside spin box 'Width' to '0' and leave focus from said spin box
    Then the value inside spin box 'Width' changed to 0.01
    When I change value inside spin box 'Height' to '0' and leave focus from said spin box
    Then the value inside spin box 'Width' changed to 0.02
    When I un-check the check box 'Keep ratio'
    When I change value inside spin box 'Width' to '100' and leave focus from said spin box
    Then the value inside spin box 'Width' changed to 5.71
    When I change value inside spin box 'Height' to '100' and leave focus from said spin box
    Then the value inside spin box 'Height' changed to 5.19
    When I press the 'Cancel' push button
    Then the dialog closed correctly

Feature: Using existing data in table to create Column Chart in Writer

  Background:
    Given I have launched AOO and created a text document

  Scenario: Create a column chart using existing data
    When I create a table
    And I select the table, click menu 'Insert-)Object-)Chart'
    Then 'Chart Wizard' dialog popup should be displayed
    When I modify the data in table
    Then the chart refreshes correctly
