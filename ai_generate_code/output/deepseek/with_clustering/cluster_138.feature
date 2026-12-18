# Cluster: 138
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Apply and modify number cell properties

  Scenario Outline: Negative numbers red option in Format Cells dialog
    Given a new spreadsheet is created
    When numbers including positive, negative, whole, and decimal values are entered into cells
    And the cells are selected
    And the Format Cells dialog is opened on the Numbers tab
    Then the category should be General by default
    And the Negative numbers red checkbox should be disabled
    When the category is changed several times
    Then the Negative numbers red checkbox is enabled only when the category is <category>
    When the category is set to <category>
    Then the default format in the format list is selected
    And the Negative numbers red checkbox is enabled
    When the Negative numbers red checkbox is checked
    Then the preview field updates properly
    When the OK button is clicked
    Then the specified number format is applied and negative numbers display in red
    When some cells are selected and the Negative numbers red checkbox is unchecked
    Then the selected negative numbers display in default color
    When the steps are repeated several times with different categories
    Then the behavior is consistent
    When undo and redo are performed several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is reopened
    Then the file is saved properly
    Examples:
      | category |
      | Number   |
      | Percent  |
      | Currency |

  Scenario Outline: Thousands separator option in Format Cells dialog
    Given a new spreadsheet is created
    When numbers are entered into cells
    And the cells are selected
    And the Format Cells dialog is opened on the Numbers tab
    Then the category should be General by default
    And the Thousands separator checkbox should be disabled
    When the category is changed several times
    Then the Thousands separator checkbox is enabled only when the category is <category>
    When the category is set to <category>
    Then the default format in the format list is selected
    And the Thousands separator checkbox is enabled
    When the Thousands separator checkbox is checked
    Then the preview field updates properly
    When the OK button is clicked
    Then the specified number format is applied and a proper separator is inserted between thousands
    When some cells are selected and the Thousands separator checkbox is unchecked
    Then separators should not be removed
    When the steps are repeated several times with different categories
    Then the behavior is consistent
    When undo and redo are performed several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is reopened
    Then the file is saved properly
    Examples:
      | category |
      | Number   |
      | Percent  |
      | Currency |