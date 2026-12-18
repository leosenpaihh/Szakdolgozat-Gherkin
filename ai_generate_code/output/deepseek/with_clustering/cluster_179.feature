# Cluster: 179
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 179
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-315_The_status_menu_and_toolbar_icon_Auto_Filter_Do_Remove.html
Feature: Auto Filter menu and toolbar icon status

Scenario: Remove Auto Filter from filtered data
  Given a spreadsheet is created
  And a list of numbers is input in a column
  And a label is input in the first cell of the data range
  And all of them are selected
  When the user checks the status of the menu Data -> Filter -> Auto Filter and toolbar icon Auto Filter without filtered data
  Then the item in main menu should not be ticked
  And the toolbar icon should not be activated or circled by blue rectangle
  When the user clicks main menu Data -> Filter -> Auto Filter or clicks toolbar button Auto Filter
  Then filter icon button should be added at the top right corner of the first cell of the list
  When the user checks the status of the menu Data -> Filter -> Auto Filter and toolbar icon Auto Filter with filtered data
  Then the item in main menu should be ticked
  And the toolbar icon should be activated or circled by blue rectangle

