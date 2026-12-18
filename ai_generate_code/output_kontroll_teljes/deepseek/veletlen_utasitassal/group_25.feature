# Csoport: 25
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html
# Teszt: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html

Feature: Chart Wall Position and Size AutoFit

  Scenario: Modify chart wall position and size properties
    Given a new Text Document is created
    And a chart of any type is created in the document
    When the Wall inside the chart is selected
    Then the Wall should be selected
    When the Wall is right-clicked
    Then the context menu should contain the item "Position and Size..."
    When the item "Position and Size..." is chosen
    Then the "Position and Size" dialog should be created correctly
    When the Base Point in the Position group is changed to bottom-left
    And the Position Y spin box value is changed to 0 and focus is lost
    Then the Position Y spin box value should be 0.62
    When the Position X spin box value is changed to 0 and focus is lost
    Then the Position X spin box value should be 0.81
    When the Base Point in the Position group is changed to middle-center
    Then the Position Y spin box value should be 0.31
    When the Position Y spin box value is changed to 100 and focus is lost
    Then the Position Y spin box value should be 3.23
    When the Position X spin box value is changed to 100 and focus is lost
    Then the Position X spin box value should be 5.90
    When the Base Point in the Size group is changed to bottom-left
    And the Width spin box value is changed to 0 and focus is lost
    Then the Width spin box value should be 0.01
    When the Height spin box value is changed to 0 and focus is lost
    Then the Height spin box value should be 0.02
    When the "Keep ratio" checkbox is unchecked
    And the Width spin box value is changed to 100 and focus is lost
    Then the Width spin box value should be 5.71
    When the Height spin box value is changed to 100 and focus is lost
    Then the Height spin box value should be 5.19
    When the "Cancel" push button is pressed
    Then the dialog should close correctly

  Scenario: Use existing table data to create a Column Chart in Writer
    Given AOO is launched and a text document is created
    And a table is created
    When the table is selected and the menu "Insert->Object->Chart" is clicked
    Then the "Chart Wizard" dialog should pop up
    When the data in the table is modified
    Then the chart should refresh correctly
