# Cluster: 152
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 152
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-316_values_can_display_in_filter_if_set_Auto_filter_for_some_items_but_not_for_the_whole_line.html
Feature: AutoFilter values display in filter when applied to selected items only

Scenario: Filter values display when AutoFilter is applied to selected cells only
  Given a new spreadsheet is created
  When the user enters some data into cells A1 to C4
  And the user selects cells A1 and B1
  And the user clicks Data then Filter then Auto filter
  And the user clicks the small arrow at A1 or B1
  Then the instant filter is displayed correctly

