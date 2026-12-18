# Cluster: 125
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 125
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-802_Insert_muti_objects_in_table.html
Feature: Insert multiple objects in a table

  Background: 
    Given Launch OO and create a new text document

  Scenario: Insert hyperlink, table, graphic, and chart in the document
    When I insert a table into the document via the main menu "Table - Insert"
    Then the table is created successfully
    When I insert some columns and rows
    Then the rows and columns are inserted successfully
    When I move focus to one cell and insert an Internet/Document hyperlink via "Insert - Hyperlink"
    Then the hyperlink is created in the cell successfully
    When I insert a graphic via "Insert - Graphic from file"
    Then the graphic is inserted correctly
    When I move focus to another cell, press the Enter key, and then insert a table via "Table - Insert"
    Then the table is created successfully
    When I insert a chart via "Insert - Chart"
    Then the chart is created successfully
    When I save and close the document
    Then the document is saved and closed successfully
    When I reopen the document and check
    Then the document is opened, and all modifications are saved correctly
    When I select the table and click "Table - Change Table to Text"
    Then the table is changed to text and all contents are not lost
    When I click "Edit - Undo"
    Then the undo is performed correctly
    When I click "Edit - Redo"
    Then the table change to text again is performed correctly

