# Cluster: 152
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 152
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-316_values_can_display_in_filter_if_set_Auto_filter_for_some_items_but_not_for_the_whole_line.html
Feature: Auto Filter Display in Spreadsheet

  Background:
    Given a spreadsheet with data in cells A1 to C4

  Scenario: Check if values display in filter for selected items
    When I select cell A1 and B1
    And I click on Data -> Filter -> Auto filter
    And I click the small arrow at A1 or B1
    Then the instant filter should display correctly
    And it should show "Manual" as an option
    And it should reflect the importance of the selected data

