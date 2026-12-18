# Cluster: 125
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 125
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-802_Insert_muti_objects_in_table.html
Feature: Insert multiple objects in table

  Scenario: Insert hyperlink, table, graphic, and chart into a table
    Given I launch OO and create a new text document
    When I insert a table into the doc via main menu Table-Insert
    Then a table is created successful
    When I insert some columns and rows
    Then rows and columns are inserted successful
    When I move focus in one cell and insert a Internet/Document Hyperlink via Insert-Hyperlink
    Then a hyperlink is created in the cell successful
    When I insert a graphic via Insert-Graphic from file
    Then a graphic is inserted correct
    When I move focus in other cell and press Enter key
    And I insert a table via Table-Insert
    Then a table is created successful
    When I insert a chart via Insert-Chart
    Then a chart is created successful
    When I save and close the document
    Then the document is saved and closed successful
    When I reopen the document
    Then the document is opened and all modifications are saved correct
    When I select the table and click Table-Change Table to Text
    Then the table is changed to texts and all contents in it are not lost
    When I click Edit-Undo
    Then the undo step is correct
    When I click Edit-Redo
    Then the table is changed to text again

