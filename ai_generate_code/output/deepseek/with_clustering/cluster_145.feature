# Cluster: 145
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 145
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-800_CopyPaste_table.html
Feature: AOOTest-800 CopyPaste table

  Scenario: Copy and paste table with property modifications and undo/redo
    Given Document created successful.
    When Create a table via click 'Table->Insert'.
    Then A default table created successful.
    When Input some characters into each cell.
    Then Input correct.
    When Select the table,press 'Ctrl+C' to copy it.
    And Press 'Enter' key some times then press 'Ctrl+V' to paste.
    Then Table pasted correct.
    When Undo then Redo.
    Then Undo and Redo paste table correct.
    When Create another text document,press 'Ctrl+V' to paste.
    Then Table pasted in the new created document correct.
    When Select the pasted table,then right click,click 'Table' in the context menu.
    Then 'Table Format' dialog pop up.
    When Modify the settings in each tab,then click 'OK' button.
    Then Table's properties changed as that you set.
    When Select it,press 'Ctrl+C' to copy it.
    And Press 'Enter' key some times then press 'Ctrl+V' to paste.
    Then Table pasted correct,and all properties same as that you set in step 9.
    When Undo until can not undo.
    Then All undo correct.
    When Redo until can not redo.
    Then All redo correct.
    When Create a text document,press 'Ctrl+V' to paste.
    Then Frame pasted correct,all properties same as that you set in step 9.
    When Undo then Redo.
    Then Undo and Redo paste frame correct.
    When Press 'Enter' key some times,then click 'Table->Create Table'.
    Then 'Insert table' dialog pop up.
    When Set 'Columns' = '10', 'Rows' = '10';
    Then Table with heading created correct.
    When Repeat step 3-15.
    And Save and close all document.
    Then Document closed and saved successful.
    When Reopen all the documents then check.
    Then All document loaded correct,and all modifications saved.

