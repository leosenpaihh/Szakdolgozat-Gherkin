# Cluster: 160
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 160
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-19_Change_Sheet_Tab_color.html
Feature: Change Sheet Tab color

Scenario Outline: Change sheet tab color and verify persistence
  Given <action>
  Then <expected_result>

Examples:
  | action | expected_result |
  | New a SpreadSheet Document | SpreadSheet document create successfully |
  | Change a sheet tab color | Color change as expect color successfully |
  | Copy the color sheet to other Sheet | Copy successfully including the tab color |
  | Save the SpreadSheet document | Save successfully |
  | Reopen the document, check the sheet color | Save as before save |

