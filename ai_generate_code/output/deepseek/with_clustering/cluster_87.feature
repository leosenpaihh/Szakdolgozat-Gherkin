# Cluster: 87
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 87
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-326_Verify_function_and_Check_menu_Auto_Fill_-_Standard_Filter.html
Feature: Verify function and Check menu Auto Fill - Standard Filter

  Scenario: Verify Standard Filter and Auto Fill functionality
    Given Create a spreadsheet document and input data into cells:
      | Number | Value |
      | 1      | 10000 |
      | 3      | 50000 |
      | 1      | 10000 |
      | 3      | 45000 |
    When Select all the cells which contain data
    And Click the menu 'Data -> Filter -> Standard Filter'
    Then Pop up 'Standard Filter' dialog
    When Set 'Field name is Number' ; 'Condition is =' and 'Value is 1' then click 'OK' button
    Then Selected values should be displayed correctly
    And Check main menu 'Edit -> Fill -> Sequence'
    And The menu should be disabled
    When Change the Value '1' to '2', then using mouse drag to do auto fill, make sure that cover cell of the second row
    Then It will use copy mode, the cell of the second row is also changed to '2'
    When Instant filter Column 'Number', make sure that display all the data
    Then All the values should be displayed, and 'Number = 3' should not be changed
    And Check main menu 'Edit -> Fill -> Sequence'
    And The menu should be enabled
    When Undo and Redo several times
    Then Undo and Redo work well

