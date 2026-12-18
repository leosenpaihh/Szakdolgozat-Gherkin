# Cluster: 137
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 137

# Source: AOOTest-281_Extend_Text__Cell_Properties_Font_CTL_font_Font_size.html
    Scenario: AOOTest-281 Extend Text  Cell Properties Font CTL font Font size
        Given New a spreadsheet.
        Then New spreadsheet is created.
        When Input texts (including CTL characters and Western characters) into a cell, then select the cell.
        When Enter 'Format Cells' dialog then active Font tab page.
        When Change font size of Western text font, then click OK button.
        Then Only Western characters are changed.
        When Enter 'Format Cells' dialog and change font size of CTL font, then click OK button.
        Then Only CTL characters are changed.
        When Repeat steps 3 to 5 several times, try different font properties.
        Then Ditto.
        When Enter 'Format Cells' dialog and change font size of Western text font and CTL font, then click OK button.
        Then Properties of Western characters and CTL characters are applied respectively.
        When Undo several times, then redo several times.
        Then Undo and redo should perform properly.
        When Save and close file.
        When Re-open the file and check.
        Then Applied font properties should be saved properly.
