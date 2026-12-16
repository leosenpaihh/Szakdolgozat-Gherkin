# Cluster: 112
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 112

# Source: AOOTest-679_Change_numbering_type_contain_outline_style_number.html
    Scenario: AOOTest-679 Change numbering type contain outline style number
        Given Create a new writer document, input 10 paragraphs
        When Select paragraph 5-7, from context menu select 'Numbering/Bullets..." again
        When Switch to Numbering Type tab, and select a new numbering type different with the applied two in step 1, click 'OK' button to apply
        Then Now paragraph 1-4 should have a numbering type set in step 1, paragraph 8-10 should have another numbering type set in step 1, paragraph 5-7 should have a new numbering type set in step 2
