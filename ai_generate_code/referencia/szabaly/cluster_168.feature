# Cluster: 168
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 168

# Source: AOOTest-398_Help--Button--SC--Dialog--Validity_00028.html
    Scenario: AOOTest-398 Help--Button--SC--Dialog--Validity 00028
        Given Start application.
        When New a Spreadsheet Document.
        When Click the menu “Data”-)” Validity”
        When Click “Criteria”tab, then click the “Help” button.
        When Click “Input Help”tab, then click the “Help” button.
        When Click “Error Alert”tab, then click the “Help” button.
        Then Help of “Error Alert” open.
