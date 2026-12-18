# Csoport: 72
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-726_Chart_ContextMenu_Data_Lable.html
# Teszt: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html

Feature: Chart and Spreadsheet Formatting

Background:
  Given a new document is opened

Scenario: Chart Context Menu Data Label
  Given a new chart is created with data series
  When the user selects a data series and right clicks
  And the user selects Create data label
  Then the data label is created successfully
  When the user right clicks the data label
  And the user selects Format Data Labels
  Then the Data Labels dialog is displayed
  When the user changes settings and clicks OK
  Then the data labels for the selected series are updated
  When the user right clicks the data label
  And the user selects Chart Type
  And the user changes the chart type and clicks OK
  Then the chart type is updated correctly

Scenario Outline: Apply Custom Number Format Codes to Spreadsheet Cells
  Given a spreadsheet with a decimal value in a cell
  When the user enters the Format Cells dialog and activates the Numbers tab
  And the user changes the category
  And the user enters the format code "<format_code>" in the Format code field
  And the user clicks the Add button
  And the user clicks the OK button
  Then the format "<format_code>" is applied to the cell
  And the format is added to the category list

  Examples:
    | format_code |
    | #.00;(RED)-#.00;(BLUE)0.00 |
    | ####.#;-000.0 |
    | #.000 |
    | #.0# |
    | # ???/??? |
    | #.##;(0.##);0.0 |

Scenario: Verify Undo Redo and Persistence for Custom Formats
  Given a customized format is applied to a cell
  When the user performs undo and redo actions
  Then the customized format is maintained
  When the user saves, closes, and reopens the file
  Then the customized format is preserved
