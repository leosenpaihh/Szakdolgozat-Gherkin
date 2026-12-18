# Cluster: 149
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 149
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-698_Create_Table_with_Table_name.html
Feature: Create Table with Table name

  Scenario: Create a table with a name and verify its properties
    Given New a Text Document
    When Insert a table via menu 'Table->Insert->Table' or shortcut 'Ctrl+F12'
    Then 'Create Table' dialog pops up
    When Input some string in the Name input field then click OK button
    Then 'Create Table' dialog closed and the table was inserted into the document successfully
    When Open the Table Properties dialog by 'Table->Table Properties...'
    Then 'Table Properties' dialog pop up
    When switch to Table tab
    Then Check the String in the Name field. It should same as you input in step 3.
    When alter the name string and then Click OK button.
    And Repeat step 4-6.
    Then All should be correct.
    When Select the table and then copy it
    And New SD and SC, then paste in them
    Then Paste successfully.
    When Undo/Redo
    Then Undo/Redo successfully
    And Manual Importance:

