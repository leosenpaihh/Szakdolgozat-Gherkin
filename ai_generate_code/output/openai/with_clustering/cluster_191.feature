# Cluster: 191
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Chart Creation Tests

  Background:
    Given I have the necessary software installed

  Scenario Outline: Create different types of charts
    When I <action>
    Then <expected_results>

    Examples:
      | action                                            | expected_results                                              |
      | create all Type chart in Impress                 | Charts should be created with stack series and smooth lines  |
      | start Writer document                              | A new Writer document is opened                             |
      | create all 3D Type chart in Writer               | 3D Type charts should be created using default variables    |
      | save the document and reopen it                   | Charts should show up with no change                         |
      | create all Type chart in Writer                   | Charts should be created using default variables             |