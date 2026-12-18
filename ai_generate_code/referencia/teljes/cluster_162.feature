# Cluster: 162
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 162

# Source: AOOTest-270_Look_and_Feel_Cell_Border_style_for_SC.html
    Scenario: AOOTest-270 Look and Feel Cell Border style for SC
        Given New a SC.
        Then Create successfully.
        When Select one or more cells then open 'Format Cells' dialog.
        Then Switch to the 'Borders' tab page.
        When Find 'Borders-)Shadow style' and select one style.
        Then Shadow style selected control is activated and it should like:
        When Find the unactivated shadow styles.
        Then It should like the pic in the step3.
