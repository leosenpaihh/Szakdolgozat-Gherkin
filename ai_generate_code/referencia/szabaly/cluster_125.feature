# Cluster: 125
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 125

# Source: AOOTest-802_Insert_muti_objects_in_table.html
    Scenario: AOOTest-802 Insert muti objects in table
        Given Launch OO,new a text document
        When Insert a table into the doc via main menu 'Table-)Insert'.
        When Insert some Culumns and Rows.
        When Move focus in one cell,insert a Internet/Document Hyperlink via 'Insert-)Hyperlink'.
        When Insert a Graphic via 'Insert-)Graphic from file';
        When Move focus in other cell,press Enter key,then insert a table via 'Table-)Insert'.
        When Insert a Chart via 'Insert-)Chart'.
        When Save and close the document.
        When Reopen the document then check.
        When Select the table,click 'Table-)Change Table to Text' then check.
        When Click 'Edit-)Undo'.
        When Click 'Edit-)Redo'.
        Then Table change to text again.
