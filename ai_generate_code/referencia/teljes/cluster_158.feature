# Cluster: 158
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 158

# Source: AOOTest-752_font_size_in_Text_and_Cell_dialog_should_same_from_that_was_set_in_Text_dialog.html
    Scenario: AOOTest-752 font size in Text and Cell dialog should same from that was set in Text dialog
        Given New a spreadsheet.
        When Focus on a cell then press 'F2' to enter edit mode.
        When Input some texts and select all.
        When Change texts font size, say to '32', '40', in Text dialog.
        When Exit cell edit mode and keep focus on the cell.
        When Check font size in Text and Cell dialog.
        Then Font size is '32', '40', in Text dialog.
