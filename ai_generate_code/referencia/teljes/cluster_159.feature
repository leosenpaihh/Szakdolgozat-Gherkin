# Cluster: 159
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 159

# Source: AOOTest-658_Default_jumping_TOC--Open_TOC_created_by_MS_Word.html
    Scenario: AOOTest-658 Default jumping TOC--Open TOC created by MS Word
        Given Create a sample file which has TOC by MS Word, and open it in AOO
        Then Opened correctly
        When Check the TOC style.
        Then No underline for TOC items.
        When Modify the Structure and Update it.
        Then update correctly
        When Save as to .ODT type file and reopen
        Then Save and Reopen correctly
