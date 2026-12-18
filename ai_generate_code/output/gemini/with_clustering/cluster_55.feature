# Cluster: 55
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 55
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-254_Drag_and_move_data_from_row_column_header_bar_-_change_tracking_works.html
Feature: Drag and move data from row column header bar with change tracking

  Background:
    Given I launch the application
    And I create a new SC document

  Scenario: Drag and move row or column data with change tracking enabled
    Given I input data into cells
    When I enable change tracking via Edit, Changes, Record
    And I drag and move a row or column to another position
    Then the selected row or column should be moved to the new position correctly
    And I drag and move several rows or columns to another position
    Then the selected rows or columns should be moved to the new position correctly
    When I access Edit, Revisions, Accept or Reject
    Then the rows or columns with changed positions should be listed

