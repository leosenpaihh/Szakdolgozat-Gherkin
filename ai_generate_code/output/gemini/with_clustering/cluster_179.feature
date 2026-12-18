# Cluster: 179
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 179
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-315_The_status_menu_and_toolbar_icon_Auto_Filter_Do_Remove.html
Feature: Auto Filter functionality in status menu and toolbar

  Background:
    Given I have a spreadsheet with a list of numbers and a label in the first cell of the data range
    And I have selected the entire data range

  Scenario: Verify Auto Filter status without filtered data
    Then the 'Data - Filter - Auto Filter' menu item should not be ticked
    And the 'Auto Filter' toolbar icon should not be activated or circled by a blue rectangle

  Scenario: Activate Auto Filter
    When I click 'Data - Filter - Auto Filter' in the main menu
    Then a filter icon button should be added at the top right corner of the first cell of the list

  Scenario: Verify Auto Filter status with filtered data
    Given the Auto Filter is active
    Then the 'Data - Filter - Auto Filter' menu item should be ticked
    And the 'Auto Filter' toolbar icon should be activated and circled by a blue rectangle

