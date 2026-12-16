# Cluster: 137
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 137

# Source: AOOTest-281_Extend_Text__Cell_Properties_Font_CTL_font_Font_size.html
    Scenario: AOOTest-281 Extend Text  Cell Properties Font CTL font Font size
        Given New a spreadsheet.
        When Input texts (including CTL characters and Western characters) into a cell, then select the cell.
        When Enter 'Format Cells' dialog then active Font tab page.
        When Change font size of Western text font, then click OK button.
        When Enter 'Format Cells' dialog and change font size of CTL font, then click OK button.
        When Repeat steps 3 to 5 several times, try different font properties.
        When Enter 'Format Cells' dialog and change font size of Western text font and CTL font, then click OK button.
        When Undo several times, then redo several times.
        When Save and close file.
        When Re-open the file and check.
        Then Applied font properties should be saved properly.
