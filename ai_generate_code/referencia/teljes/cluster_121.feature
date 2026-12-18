# Cluster: 121
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 121

# Source: AOOTest-99_Table-Table_Style.html
    Scenario: AOOTest-99 Table-Table Style
        Given Launch Aoo.
        Then Aoo can be opened successfully.
        When Open one of the test files in the attachment.
        Then File can be opened successfully.
        When Check the tables in the test file, focus on table cell background color and font color.
        Then The table cell background color and font color should match the screenshot, which is captured in MS Word.
