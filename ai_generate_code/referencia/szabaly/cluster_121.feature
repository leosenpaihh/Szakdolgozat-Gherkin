# Cluster: 121
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 121

# Source: AOOTest-99_Table-Table_Style.html
    Scenario: AOOTest-99 Table-Table Style
        Given Launch Aoo.
        When Open one of the test files in the attachment.
        When Check the tables in the test file, focus on table cell background color and font color.
        Then The table cell background color and font color should match the screenshot, which is captured in MS Word.
