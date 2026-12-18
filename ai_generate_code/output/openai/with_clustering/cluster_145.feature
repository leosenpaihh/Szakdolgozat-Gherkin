# Cluster: 145
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 145
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-800_CopyPaste_table.html
Feature: Copy and Paste Table Functionality

  Background:
    Given a document is created

  Scenario: Create and manipulate a table
    When I create a table via click 'Table-)Insert'
    Then a default table created successful

    When I input some characters into each cell
    Then input correct

    When I select the table, press 'Ctrl+C' to copy it
    When I press 'Enter' key some times then press 'Ctrl+V' to paste
    Then table pasted correct

    When I undo then redo
    Then undo and redo paste table correct

    When I create another text document, press 'Ctrl+V' to paste
    Then table pasted in the new created document correct

    When I select the pasted table, then right click, click 'Table' in the context menu
    Then 'Table Format' dialog pop up

    When I modify the settings in each tab, then click 'OK' button
    Then table's properties changed as that I set

    When I select it, press 'Ctrl+C' to copy it
    When I press 'Enter' key some times then press 'Ctrl+V' to paste
    Then table pasted correct, and all properties same as that you set in step 9

    When I undo until can not undo
    Then all undo correct

    When I redo until can not redo
    Then all redo correct

    When I create a text document, press 'Ctrl+V' to paste
    Then frame pasted correct, all properties same as that you set in step 9

    When I undo then redo
    Then undo and redo paste frame correct

    When I press 'Enter' key some times, then click 'Table-)Create Table'
    Then 'Insert table' dialog pop up

    When I set 'Columns' = '10', 'Rows' = '10'
    Then table with heading created correct

    When I repeat step 3 to 15
    Then all actions processed successfully

    When I save and close all documents
    Then document closed and saved successful

    When I reopen all the documents then check
    Then all documents loaded correct, and all modifications saved

