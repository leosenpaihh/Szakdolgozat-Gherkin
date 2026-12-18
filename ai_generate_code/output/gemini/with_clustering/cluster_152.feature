# Cluster: 152
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 152
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-316_values_can_display_in_filter_if_set_Auto_filter_for_some_items_but_not_for_the_whole_line.html
Feature: Display values in filter for partial auto-filter range

Scenario: Verify auto-filter displays values correctly for specific items
Given a spreadsheet with data entered into cells A1 through C4
When I select cells A1 and B1
And I enable Auto filter via Data menu
And I click the small arrow at cell A1 or B1
Then the instant filter should display the values correctly

