# Cluster: 155
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 155
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-693_Create_table_by__-_Tab.html
Feature: Create Table Functionality

  Background:
    Given I have opened the application

  Scenario Outline: Creating a one row, two column table
    When I input "<input_sequence>"
    Then "<expected_result>" is displayed

    Examples:
      | input_sequence                 | expected_result                          |
      | New a Text Document            |                                        |
      | +----+----+                   | A one row, two column table is created  |
      | + Tab Tab + Tab Tab +         | A one row, two column table is created  |
      | +----+ Tab Tab +              | A one row, two column table is created  |
      | You can try different columns and width |                               |
      |                               |                                        |
      |                               |                                        |
      |                               |                                        |
      |                               |                                        |
      | Manual                        | Importance:                             |

