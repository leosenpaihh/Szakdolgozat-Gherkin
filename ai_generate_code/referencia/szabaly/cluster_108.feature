# Cluster: 108
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 108

# Source: AOOTest-710_Text_to_Columns_different_separators.html
    Scenario: AOOTest-710 Text to Columns different separators
        Given Launch Apache OpenOffice and create a sc document.
        When Input data into a cell.
        When Select the cell and click Data-)Text to Columns.
        When Check 'Separated by' and choose Tab.
        When Click OK.
        When Repeat the above steps and choose other keys such as Comma, Semicolon, Space, or customized key
        When Check Merge delimiters.
        When Undo * Redo.
        When Save and close document then reopen.
        Then The separated columns are saved.
