# Cluster: 73
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 73
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-803_Verify_table_properties.html
Feature: Verify table properties

  Scenario: Create a table, modify its properties, copy and paste it, and verify all properties are correct
    Given Launch OO, New a text document
    Then New Document is created
    When Insert a table into the doc, set table properties as:
    Then Create table as set successful
    When Select the first row and right click, click 'Table' in context menu
    Then 'Table format' dialog pop up
    When In 'Table' tab, check 'Alignment->Center' option
    Then Modify successful
    When In 'Text Flow' tab, check 'Break' * 'Page' * 'After' options
    Then Modify successful
    When In 'Borders' tab, set border properties as:
    Then Modify successful
    When In 'Background' tab, change as Graphic, and select a graphic via 'Browse' button
    Then Modify successful
    When Click 'OK' button
    Then Table properties set successful
    When Undo then Redo
    Then Undo modify table properties successful
    When Input some characters into all the cells
    When Save and close the document
    Then Document saved and closed
    When Reopen the document then check
    Then Document opened and all properties saved successful
    When Select the table, copy * paste it to other space
    Then A new table created, and all the properties same as the first one

