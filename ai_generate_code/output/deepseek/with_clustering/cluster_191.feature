# Cluster: 191
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Chart Creation in Writer and Impress

  Scenario: Create all chart types in Impress with stack series and smooth lines
    Given a new Impress document
    When I create all chart types
    And I enable the stacked series option
    And I enable the smooth lines option
    Then the chart is created with stacked series and smooth lines

  Scenario: Create all 3D chart types in Writer and verify persistence
    Given a new Writer document
    When I create all 3D chart types using default settings
    And I save the document
    And I reopen the document
    Then the charts should appear unchanged

  Scenario: Create all chart types in Writer using default settings
    Given a new Writer document
    When I create all chart types using default settings
    Then the charts are created successfully