# Csoport: 25
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html
# Teszt: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html

Feature: Writer Chart Wall Position and Size AutoFit

  Scenario: AOOTest-652 Writer Chart Wall Position and Size AutoFit
    Given a new Text Document is created
    And a chart with any type is created in the new document
    When the Wall inside the new chart is selected
    Then the Wall is selected
    When right-clicking on the Wall
    Then the item 'Position and Size...' appears inside the popup context menu
    When choosing the item 'Position and Size...'
    Then the 'Position and Size' dialog is created correctly
    When changing the selected point in 'Base Point' in group 'Position' to the bottom-left one
    And changing the value inside spin box 'Position Y' to '0' and leaving focus from said spin box
    Then the value inside spin box 'Position Y' is changed to 0.62
    When changing the value inside spin box 'Position X' to '0' and leaving focus from said spin box
    Then the value inside spin box 'Position X' is changed to 0.81
    When changing the selected point in 'Base Point' in group 'Position' to the middle-center one
    Then the value inside spin box 'Position Y' is changed to 0.31
    When changing the value inside spin box 'Position Y' to '100' and leaving focus from said spin box
    Then the value inside spin box 'Position Y' is changed to 3.23
    When changing the value inside spin box 'Position X' to '100' and leaving focus from said spin box
    Then the value inside spin box 'Position X' is changed to 5.90
    When changing the selected point in 'Base Point' in group 'Size' to the bottom-left one
    And changing the value inside spin box 'Width' to '0' and leaving focus from said spin box
    Then the value inside spin box 'Width' is changed to 0.01
    When changing the value inside spin box 'Height' to '0' and leaving focus from said spin box
    Then the value inside spin box 'Height' is changed to 0.02
    When un-checking the check box 'Keep ratio'
    And changing the value inside spin box 'Width' to '100' and leaving focus from said spin box
    Then the value inside spin box 'Width' is changed to 5.71
    When changing the value inside spin box 'Height' to '100' and leaving focus from said spin box
    Then the value inside spin box 'Height' is changed to 5.19
    When pressing the 'Cancel' push button
    Then the dialog is closed correctly

  Scenario: AOOTest-629 AOO4.0 Using existing data in table to create Column Chart in Writer
    Given AOO is launched and a text document is created
    And a table is created
    When the table is selected and the menu 'Insert->Object->Chart' is clicked
    Then the 'Chart Wizard' dialog pops up
    When the data in the table is modified
    Then the chart refreshes correctly
