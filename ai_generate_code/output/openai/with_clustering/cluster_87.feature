# Cluster: 87
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 87
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-326_Verify_function_and_Check_menu_Auto_Fill_-_Standard_Filter.html
Feature: Verify function and Check menu Auto Fill - Standard Filter

  Background:
    Given a spreadsheet document is created
    And the following data is input into cells:
      | Number | Value  |
      | 1      | 10000  |
      | 3      | 50000  |
      | 1      | 10000  |
      | 3      | 45000  |

  Scenario: Verify standard filter functionality and menu options
    When the user selects all the cells which contain data
    And clicks the menu 'Data -) Filter -) Standard Filter'
    Then the 'Standard Filter' dialog should pop up
    When the user sets 'Field name is Number', 'Condition is =' and 'Value is 1' then clicks 'OK' button
    Then the selected values should be displayed correctly
    When the user checks main menu 'Edit -) Fill -) Sequence'
    Then the menu should be disabled
    When the user changes the Value '1' to '2', then uses mouse drag to do auto fill, making sure that it covers the cell of the second row
    Then it will use copy mode and the cell of the second row should also change to '2'
    When the user instantly filters Column 'Number'
    Then all the values should be displayed and 'Number = 3' should not be changed
    When the user checks main menu 'Edit -) Fill -) Sequence'
    Then the menu should be enabled
    When the user undoes and redoes several times
    Then undo and redo should work well

