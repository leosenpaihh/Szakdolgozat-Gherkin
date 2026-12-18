# Cluster: 167
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 167

# Source: AOOTest-677_Apply_numbering_type_to_paragraphs_has_Heading_style.html
    Scenario: AOOTest-677 Apply numbering type to paragraphs has Heading style
        Given Create a new writer document and input several paragraphs
        Then Paragraphs successfully created
        When Select several paragraphs in the new created paragraphs and apply numbering from tool bar
        Then Default numbering are correctly applied to the specified paragraphs
        When Select these paragraphs then open 'Bullest and Numbering" dialog from right click -> Numbering/Bullets and then switch to Numbering Type tab. Select another numbering type , click ok
        Then All the selected Paragraphs applied with number using the selected numbering type.
        When Undo/Redo several times
        Then The previous action can be successfully undo/redo
