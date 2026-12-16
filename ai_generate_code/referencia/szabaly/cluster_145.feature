# Cluster: 145
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 145

# Source: AOOTest-800_CopyPaste_table.html
    Scenario: AOOTest-800 CopyPaste table
        Given Create a table via click 'Table-)Insert'.
        When Input some characters into each cell.
        When Select the table,press 'Ctrl+C' to copy it.
        When Press 'Enter' key some times then press 'Ctrl+V' to paste.
        When Undo then Redo.
        When Create another text document,press 'Ctrl+V' to paste.
        When Select the pasted table,then right click,click 'Table' in the context menu.
        When Modify the settings in each tab,then click 'OK' button.
        When Select it,press 'Ctrl+C' to copy it.
        When Press 'Enter' key some times then press 'Ctrl+V' to paste.
        When Undo until can not undo.
        When Redo until can not redo.
        When Create a text document,press 'Ctrl+V' to paste.
        When Undo then Redo.
        When Press 'Enter' key some times,then click 'Table-)Create Table'.
        When Set 'Columns' = '10', 'Rows' = '10';
        When Repeat step 3-15.
        When Save and close all document.
        When Reopen all the documents then check.
        Then All document loaded correct,and all modifications saved.
