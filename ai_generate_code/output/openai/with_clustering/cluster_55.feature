# Cluster: 55
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 55
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-254_Drag_and_move_data_from_row_column_header_bar_-_change_tracking_works.html
Feature: Drag and Move Data from Row/Column Header Bar with Change Tracking

  Background:
    Given the application is launched
    And a SC document is created

  Scenario: Enable Change Tracking and Move Data
    When I input data into cells
    And I check Edit-)Changes-)Record
    Then Change Tracking enables

    When I drag and move a row/column to another position
    Then the selected row/column is moved to the position correctly

    When I drag and move several rows/columns to another position
    Then the selected rows/columns are moved to the position correctly

    When I click Edit-)Revisions-)Accept or Reject
    Then the rows/columns which position changed are listed out

