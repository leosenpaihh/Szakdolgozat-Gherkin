# Cluster: 35
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html
Feature: Create a Column Chart in Writer using existing data in a table

  Background:
    Given the user launches AOO and creates a text document

  Scenario: Insert and modify a chart using table data
    Given the user creates a table
    When the user selects the table and clicks menu 'Insert -> Object -> Chart'
    Then the 'Chart Wizard' dialog should pop up
    When the user modifies the data in the table
    Then the chart should refresh correctly

# Source: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html
Feature: Create Column Chart in SW using existing data in table

  Background:
    Given Launch AOO and create a SW document
    And Create table, e.g.

  Scenario: Creating a Column Chart
    When Select the table, click menu 'Insert->Object->Chart'
    Then 'Chart Wizard' dialog popup should appear
    When Modify the data in table
    Then Chart refresh should occur correctly

