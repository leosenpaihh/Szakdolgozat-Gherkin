# Cluster: 35
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-629_AOO4.0_Using_existing_data_in_table_to_create_Column_Chart_in_Writer.html
Feature: Create Column Chart in Writer using existing table data

Scenario: Successfully create and update a chart from a Writer table
Given I have launched AOO and created a text document
And I have created a table in the document
When I select the table
And I click menu Insert then Object then Chart
Then the Chart Wizard dialog should appear
When I modify the data in the table
Then the chart should refresh correctly

# Source: AOOTest-799_Using_existing_data_in_table_to_create_Column_Chart_in_SW.html
Feature: Using existing data in table to create Column Chart in SW

Scenario: Create a column chart from an existing table in a Writer document
  Given I launch AOO and create a SW document
  And I create a table in the document
  When I select the table
  And I click menu 'Insert' then 'Object' then 'Chart'
  Then the 'Chart Wizard' dialog should popup
  When I modify the data in the table
  Then the chart should refresh correctly

