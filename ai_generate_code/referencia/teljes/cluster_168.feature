# Cluster: 168
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 168

# Source: AOOTest-398_Help--Button--SC--Dialog--Validity_00028.html
    Scenario: AOOTest-398 Help--Button--SC--Dialog--Validity 00028
        Given Start application.
        Then AOO start successfully.
        When New a Spreadsheet Document.
        Then The document is created.
        When Click the menu “Data”-)” Validity”
        Then “Validity” Dialog pop up.
        When Click “Criteria”tab, then click the “Help” button.
        Then Help of “Criteria” open.
        When Click “Input Help”tab, then click the “Help” button.
        Then Help of “Input Help” open.
        When Click “Error Alert”tab, then click the “Help” button.
        Then Help of “Error Alert” open.
