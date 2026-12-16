# Cluster: 187
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 187

# Source: AOOTest-666_TOC_-_Type_-_Alphabetical_Index.html
    Scenario: AOOTest-666 TOC - Type - Alphabetical Index
        Given New a Text Document, input some paragraphs
        When Select one paragraph ,select menu Insert-)Indexes and Tables-)Entry
        When Select Alphabetical Index from Index combo box, input an entry text, OK
        When Redo step 2,3 to create several entries for other paragraphs
        When Select menu Insert-)Indexes and Tables-)Indexes and Tables... Index/Table tab
        When Input a title, select Alphabetical Index from Type combo box, OK
        Then Alphabetical Index table is created.
