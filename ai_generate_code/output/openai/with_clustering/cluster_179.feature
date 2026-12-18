# Cluster: 179
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 179
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-315_The_status_menu_and_toolbar_icon_Auto_Filter_Do_Remove.html
Feature: Auto Filter Functionality in Status Menu and Toolbar

  Background:
    Given a list of numbers in a column and a label in the first cell of the data range

  Scenario: Auto Filter without filtered data
    When I check the status of the menu 'Data -) Filter -) Auto Filter' and the toolbar icon 'Auto Filter'
    Then the item in the main menu should not be ticked
    And the toolbar icon should not be activated or circled by a blue rectangle

  Scenario: Add Auto Filter
    When I click the main menu 'Data -) Filter -) Auto Filter' or the toolbar button 'Auto Filter'
    Then a filter icon button should be added at the top right corner of the first cell of the list

  Scenario: Auto Filter with filtered data
    When I check the status of the menu 'Data -) Filter -) Auto Filter' and the toolbar icon 'Auto Filter'
    Then the item in the main menu should be ticked
    And the toolbar icon should be activated or circled by a blue rectangle

