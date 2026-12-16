# Cluster: 170
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 170

# Source: AOOTest-801_Edit_table_Columns.html
    Scenario: AOOTest-801 Edit table Columns
        Given Launch application and new a text Document.
        When Insert a table
        When Change table alignment to left by 'Table Properties-)Table' dialog
        When Ajust column widths for several times by 'Table Properties-)Columns' dialog
        When Undo randomly
        When Redo randomly
        When Ajust column widths for several times by draging table border.
        When Undo randomly
        When Redo randomly
        When Close the document (Saved or without saved)
        Then Close the document succesfully.
