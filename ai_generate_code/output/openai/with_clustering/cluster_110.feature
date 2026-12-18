# Cluster: 110
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 110
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-694_Create_Table_in_a_frame.html
Feature: Create Table in a Frame

  Background:
    Given New a Text Document
    And create a frame by menu Insert - Frame

  Scenario: Insert and modify a table within a frame
    When I move the cursor in the frame
    And I create a table
    Then a table is inserted in the section

    When I modify some table properties, such as border, column width, text properties, formatting
    Then it is successful

    When I insert a row/column
    Then it is successful

    When I undo twice
    Then it is undone successfully

    Then the importance is manual

