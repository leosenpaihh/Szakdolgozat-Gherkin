# Cluster: 108
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 108

# Source: AOOTest-710_Text_to_Columns_different_separators.html
    Scenario: AOOTest-710 Text to Columns different separators
        Given Launch Apache OpenOffice and create a sc document.
        Then The document is created.
        When Input data into a cell.
        When Select the cell and click Data-)Text to Columns.
        Then Text to Columns dialog pops up.
        When Check 'Separated by' and choose Tab.
        Then The string is separated into several columns by Tab key in preview window.
        When Click OK.
        Then The string is correctly separated into columns.
        When Repeat the above steps and choose other keys such as Comma, Semicolon, Space, or customized key
        Then The string can be correctly separated into columns.
        When Check Merge delimiters.
        Then The same separators should be merged.
        When Undo * Redo.
        Then Work correctly.
        When Save and close document then reopen.
        Then The separated columns are saved.
