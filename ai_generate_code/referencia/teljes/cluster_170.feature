# Cluster: 170
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 170

# Source: AOOTest-801_Edit_table_Columns.html
    Scenario: AOOTest-801 Edit table Columns
        Given Launch application and new a text Document.
        Then Apache OpenOffice is launched and new Document is created.
        When Insert a table
        When Change table alignment to left by 'Table Properties-)Table' dialog
        Then Change successfully
        When Ajust column widths for several times by 'Table Properties-)Columns' dialog
        Then Change successfully
        When Undo randomly
        Then Undo work normally.
        When Redo randomly
        Then Redo work normally.
        When Ajust column widths for several times by draging table border.
        Then Change successfully
        When Undo randomly
        Then Undo work normally.
        When Redo randomly
        Then Redo work normally.
        When Close the document (Saved or without saved)
        Then Close the document succesfully.
