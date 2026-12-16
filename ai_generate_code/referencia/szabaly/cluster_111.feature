# Cluster: 111
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 111

# Source: AOOTest-680_Change_numbering_type_for_paragraphs_created_by_MS_Office_2003.html
    Scenario: AOOTest-680 Change numbering type for paragraphs created by MS Office 2003
        Given Open the sample file
        When Select Paragraph3 to Paragraph 7, from the context menu, select Bullets and Numbering
        When Switch to Numbering Type tab, and select a different numbering type with these paragraphs already used, click ok
        When Select Paragraph11 to Paragraph 13, from the context menu, select Bullets and Numbering
        When Switch to Numbering Type tab, and select a different numbering type with these paragraphs already used, click ok
        When Select Paragraph16, Paragraph17 and Empty lines after Paragraph17,from the context menu, select Bullets and Numbering
        When Switch to Numbering Type tab, and select a different numbering type with these paragraphs already used, click ok
        When Save this file and close it
        When Reopen this saved file in Current AOO
        When Reopen the new saved file in MS Office 2003
        When Open the original sample file in AOO again
        When Select Paragraph3 and Paragraph 7 (cursor is in Paragraph 7, using ctrl to select these 2 paragraphs), from the context menu, select Bullets and Numbering
        When Switch to Numbering Type tab, and select a different numbering type with these paragraphs already used, click ok
        When Select Paragraph 17, from the context menu, select Bullets and Numbering
        When Switch to Numbering Type tab, and select a different numbering type with these paragraphs already used, click ok
        When Save this file and close it
        When Reopen this saved file in Current AOO
        When Reopen the new saved file in MS Office 2003
        Then Opened correctly.
