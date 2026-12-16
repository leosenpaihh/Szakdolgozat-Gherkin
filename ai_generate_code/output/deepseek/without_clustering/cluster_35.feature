# Cluster: 35
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html
Feature: Using existing data in table to create Column Chart in Writer

  Scenario: Create a Column Chart from an existing table in a text document
    Given AOO is launched and a text document is created
    When a table is created
    And the table is selected
    And the menu 'Insert->Object->Chart' is clicked
    Then the 'Chart Wizard' dialog should popup
    When the data in the table is modified
    Then the chart should refresh correctly

# Source: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html
Feature: Create Column Chart in SW using existing table data

  Scenario: Create a column chart from existing table data in a SW document
    Given AOO is launched and a SW document is created
    And a table is created in the document
    When the table is selected and the menu Insert-Object-Chart is clicked
    Then the Chart Wizard dialog should popup
    When the data in the table is modified
    Then the chart should refresh correctly

