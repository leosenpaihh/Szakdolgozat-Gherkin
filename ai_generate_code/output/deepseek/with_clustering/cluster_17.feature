# Cluster: 17
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Cell editability after switching from validity cell to source cells

Scenario Outline: Verify cells remain editable after switching from validity cell to source cells
  Given the sample file is open
  And on sheet1 a value is selected for Cell F19
  And cell <source_cell> is selected from the range F14 to F17
  When the user tries to enter edit mode
  Then the cells in sheet1 should be editable
  When the user repeats the process several times
  Then the cells in sheet1 should still be editable

  Examples:
    | source_cell |
    | F14         |
    | F15         |
    | F16         |
    | F17         |