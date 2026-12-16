# Cluster: 59
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 59

# Source: AOOTest-806_Edit_paragraph_styles.html
    Scenario: AOOTest-806 Edit paragraph styles
        Given Launch OO and new a text document.
        When Input 1 paragraph
        When Change style of the paragraph to 'Bullet 1' by 'Style List-)Paragraph' dialog.
        When Repeat step 3 for several times, with other values(Bullet2, Default Text,First Line Indent,Heading 1,Heading 2,Numbering List 1,Text Body Indent,Text Body Single,Title ...).
        When Undo then redo for several times.
        Then Operations are undone then redone correctly.
