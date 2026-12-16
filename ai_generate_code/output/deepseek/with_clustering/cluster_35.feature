# Cluster: 35
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Using existing data in table to create Column Chart

  Scenario Outline: Create Column Chart from existing table data in <application>
    Given Launch AOO and create a <application> document
    And Create table, e.g.
    When Select the table and click menu 'Insert->Object->Chart'
    Then 'Chart Wizard' dialog popup
    When Modify the data in table
    Then Chart refresh correctly

    Examples:
      | application |
      | Writer      |
      | SW          |