# Cluster: 178
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 178

# Source: AOOTest-681_Change_numbering_type_for_paragraphs_with_2_numbering_rule_-_with_restart_number.html
    Scenario: AOOTest-681 Change numbering type for paragraphs with 2 numbering rule - with restart number
        Given New a Text Document and input 12 paragraphs
        When Select from paragraph 1 to paragraph 6 input in in step1, from context menu, select Bullets and Numbering
        When Switch to Numbering Type tab, and select a numbering type, click ok
        When Select from paragraph 7 to paragraph 10 input in in step1, from context menu, select Bullets and Numbering
        When Switch to Numbering Type tab, and select another
        When In paragraph 4, from context menu, select restart number
        When Select from paragraph 3 to Paragraph 8, from context menu, select Bullets and Numbering
        When Switch to Numbering Type tab, and select another new numbering type, click ok
        When Press ctrl+z
        When Select Paragraph3, Paragraph 5, and Paragraph 8(Cursor is in Paragraph 8),
        When Switch to Numbering Type tab, and select another new numbering type, click ok
        When Press ctrl+z
        When Select Paragraph3, Paragraph 5, and Paragraph 8(Cursor is in Paragraph 3),
        When Switch to Numbering Type tab, and select another new numbering type, click ok
        When Press ctrl+z
        When Select Paragraph3, Paragraph 5, and Paragraph 8(Cursor is in Paragraph 5),
        When Switch to Numbering Type tab, and select another new numbering type, click ok
        Then 1.Number for Paragraph 3 is changed using new numbering type, value is 1
