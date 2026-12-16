# Cluster: 73
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 73

# Source: AOOTest-803_Verify_table_properties.html
    Scenario: AOOTest-803 Verify table properties
        Given Launch OO,New a text document.
        When Insert a table into the doc,set table properties as:
        When Select the first row and right click,click 'Table' in context menu.
        When In 'Table' tab,check 'Alignment-)Center' option;
        When In 'Text Flow' tab,check 'Break' * 'Page' * 'After' options;
        When In 'Borders' tab,set border propterties as:
        When In 'Background' tab,change as Graphic,and select a graphic via 'Browse' button.
        When Click 'OK' button.
        When Undo then Redo.
        When Input some characters into all the cells.
        When Save and close the document.
        When Reopen the document then check.
        When Select the table,copy * paste it to other space.
        Then A new table created,and all the properties same as the first one.
