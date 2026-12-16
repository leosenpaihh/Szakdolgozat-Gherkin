# Cluster: 50
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Extend spreadsheet cell properties with custom number format codes

Background:
  Given a new spreadsheet is created

Scenario Outline: Verify application and persistence of custom number formats
  Given a decimal value is entered in a cell
  And the "Format Cells" dialog is opened to the "Numbers" tab
  When the category is changed
  And a custom format code <format_code> is entered into the Format code field
  And the format code is added to the list and applied
  Then the custom format should be displayed correctly in the preview
  And the format should be properly applied to the cell
  When the user performs undo and redo operations
  Then the custom format codes should persist
  When the file is saved, closed, and reopened
  Then the file should load with the applied custom formatting preserved

  Examples:
    | format_code |
    | #.00;(RED)-#.00;(BLUE)0.00 |
    | ####.#;-000.0 |
    | #.000 |
    | #.0# |
    | # ???/??? |
    | #.##;(0.##);0.0 |
    | (NatNum1)($-411)0.00 |