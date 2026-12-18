# Cluster: 192
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 192

# Source: AOOTest-307_UI_wording_Dialog_Title_SC_Create-Chart.html
    Scenario: AOOTest-307 UI wording Dialog Title SC Create-Chart
        Given New a SC or open a file that SC support.
        When Open 'Chart' dialog(Click main menu Insert-)Chart)
        When Check the UI wording of the dialog's title.
        Then The dialog's tilte should be 'Chart Wizard'.
