# Cluster: 107
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 107

# Source: AOOTest-20_Link_Sheet_from_other_file.html
    Scenario: AOOTest-20 Link Sheet from other file
        Given Create a new SpreadSheet document SC1, input some value and formula in every sheet, save it to file and close it.
        Then Save and close successfully
        When Create a new SpreadSheet document SC2, Insert 3 new sheet into SC2, link them to SC1 Sheet, the 3 link mode is NONE,VALUE,NORMAL
        Then Link successfully,
        When Save the document and reopen
        Then Same as step 2
        When Change the formula in SC1 and close, then open SC2 document and update the link.
        Then The result should update correct
