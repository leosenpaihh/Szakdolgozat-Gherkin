# Csoport: 138
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-287_Extend_Text__Cell_Properties_Numbers_Negative_numbers_red.html
# Teszt: AOOTest-290_Extend_Text__Cell_Properties_Numbers_Thousands_separator.html

Feature: Cell Properties Numbers Formatting

Scenario Outline: Verify negative numbers red option in Number category
  Given a new spreadsheet is created
  When numbers including positive negative whole and decimal are entered into cells and selected
  And the Format Cells dialog is opened on the Numbers tab
  Then the Category is General by default and the Negative numbers red checkbox is disabled
  When the category is changed to <category>
  Then the Negative numbers red checkbox is enabled
  And the default format in the format list is selected
  When the Negative numbers red checkbox is checked
  Then the preview updates properly
  When OK is clicked
  Then the specified number format is applied and negative numbers display in red
  When some cells are selected and the Negative numbers red checkbox is unchecked
  Then the selected negative numbers display in default color
  Examples:
    | category |
    | Number   |
    | Percent  |
    | Currency |

Scenario: Undo and redo operations for negative numbers red formatting
  Given a new spreadsheet has negative numbers formatted with Negative numbers red enabled
  When undo is performed several times and redo is performed several times
  Then undo and redo perform properly

Scenario: Save and reopen file with negative numbers red formatting
  Given a spreadsheet with Negative numbers red formatting applied is saved and closed
  When the file is reopened
  Then the file should be saved properly

Scenario Outline: Verify thousands separator option in Number category
  Given a new spreadsheet is created
  When numbers are entered into cells and selected
  And the Format Cells dialog is opened on the Numbers tab
  Then the Category is General by default and the Thousands separator checkbox is disabled
  When the category is changed to <category>
  Then the Thousands separator checkbox is enabled
  And the default format in the format list is selected
  When the Thousands separator checkbox is checked
  Then the preview updates properly
  When OK is clicked
  Then the specified number format is applied and a proper separator is inserted between thousands
  When some cells are selected and the Thousands separator checkbox is unchecked
  Then separators should not be removed
  Examples:
    | category |
    | Number   |
    | Percent  |
    | Currency |

Scenario: Undo and redo operations for thousands separator formatting
  Given a new spreadsheet has numbers formatted with Thousands separator enabled
  When undo is performed several times and redo is performed several times
  Then undo and redo perform properly

Scenario: Save and reopen file with thousands separator formatting
  Given a spreadsheet with Thousands separator formatting applied is saved and closed
  When the file is reopened
  Then the file should be saved properly
