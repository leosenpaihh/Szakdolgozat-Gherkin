# Cluster: 194
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 194
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-756_CoreFunctionFilter-Instant_Filter_ERRORDIALOG.html
Feature: Core Function Filter Instant Filter Error Dialog

Scenario: AutoFilter on empty data range shows error message
  Given a spreadsheet document is created
  When a new spreadsheet is opened
  And a data range with no data is selected
  And the menu "Data -> Filter -> Auto Filter" is clicked
  Then an error message box "AutoFilter not possible" is popped up
  When the menu "Data -> Filter -> Auto Filter" is checked
  Then there should be no toggle

