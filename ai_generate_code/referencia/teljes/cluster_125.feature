# Cluster: 125
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 125

# Source: AOOTest-802_Insert_muti_objects_in_table.html
    Scenario: AOOTest-802 Insert muti objects in table
        Given Launch OO,new a text document
        Then New document is created.
        When Insert a table into the doc via main menu 'Table-)Insert'.
        Then Table created successful.
        When Insert some Culumns and Rows.
        Then Rows and Columns inserted successful.
        When Move focus in one cell,insert a Internet/Document Hyperlink via 'Insert-)Hyperlink'.
        Then Hyperlink created in the cell successful.
        When Insert a Graphic via 'Insert-)Graphic from file';
        Then Graphic inserted correct.
        When Move focus in other cell,press Enter key,then insert a table via 'Table-)Insert'.
        Then Table created successful.
        When Insert a Chart via 'Insert-)Chart'.
        Then Chart created successful.
        When Save and close the document.
        Then Saved and closed successful.
        When Reopen the document then check.
        Then Document opened,and all modification saved correct.
        When Select the table,click 'Table-)Change Table to Text' then check.
        Then Table changed to texts and all contents in it are not lost.
        When Click 'Edit-)Undo'.
        Then Undo step 10 correct.
        When Click 'Edit-)Redo'.
        Then Table change to text again.
