# Cluster: 162
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 162

# Source: AOOTest-270_Look_and_Feel_Cell_Border_style_for_SC.html
    Scenario: AOOTest-270 Look and Feel Cell Border style for SC
        Given New a SC.
        When Select one or more cells then open 'Format Cells' dialog.
        When Find 'Borders-)Shadow style' and select one style.
        When Find the unactivated shadow styles.
        Then It should like the pic in the step3.
