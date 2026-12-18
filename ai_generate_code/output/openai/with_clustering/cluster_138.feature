# Cluster: 138
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Cell Properties Number Formatting

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Apply and modify cell properties for numbers
    When <action>
    Then <expected result>

    Examples:
      | action                                                                                       | expected result                                                         |
      | Input numbers (including positive, negative, whole number, decimal, etc.) into some cells, then select the cells. |                                                                       |
      | Enter 'Format Cells' dialog, and active Numbers tab.                                      | Category should be General by default, and Negative numbers red checkbox should be disabled. |
      | Change category several times.                                                              | Negative numbers red checkbox is enabled only when category is Number, Percent or Currency. |
      | Change category to Number, Percent or Currency.                                             | Category is changed, default format in format list is selected, and Negative numbers red checkbox is enabled. |
      | Check on Negative numbers red checkbox.                                                     | Checkbox is checked, and preview in preview field should update properly. |
      | Click OK button.                                                                             | Specified number format should be applied properly, negative should display in red. |
      | Select some of the cells, and check off Negative numbers red checkbox in dialog.           | Selected negative should display in default color.                       |
      | Repeat steps 2 to 8 several times, try different categories (Number/Percent/Currency).      | Ditto.                                                                  |
      | Undo several times, then redo several times.                                                | Undo and redo should perform properly.                                   |
      | Save and close file.                                                                        |                                                                       |
      | Open the file.                                                                               | File should be saved properly.                                          |

  Scenario Outline: Apply and modify cell properties for thousands separator
    When <action>
    Then <expected result>

    Examples:
      | action                                                                                       | expected result                                                         |
      | Input numbers into some cells, then select the cells.                                       |                                                                       |
      | Enter 'Format Cells' dialog, and active Numbers tab.                                         | Category should be General by default, and Thousands separator checkbox should be disabled. |
      | Change category several times.                                                              | Thousands separator checkbox is enabled only when category is Number, Percent or Currency. |
      | Change category to Number, Percent or Currency.                                             | Category is changed, default format in format list is selected, and Thousands separator checkbox is enabled. |
      | Check on Thousands separator checkbox.                                                       | Checkbox is checked, preview in preview field should update properly.    |
      | Click OK button.                                                                             | Specified number format should be applied properly, proper separator is inserted between thousands. |
      | Select some of the cells, and check off Thousands separator checkbox in dialog.              | Separators should not be removed.                                      |
      | Repeat steps 2 to 8 several times, try different categories (Number/Percent/Currency).      | Ditto.                                                                  |
      | Undo several times, then redo several times.                                                | Undo and redo should perform properly.                                   |
      | Save and close file.                                                                        |                                                                       |
      | Open the file.                                                                               | File should be saved properly.                                          |