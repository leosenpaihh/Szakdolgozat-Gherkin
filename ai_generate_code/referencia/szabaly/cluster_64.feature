# Cluster: 64
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 64

# Source: AOOTest-804_Edit_paragraph_Alignment.html
    Scenario: AOOTest-804 Edit paragraph Alignment
        Given Launch OO and new a text Document.
        When Input 1 paragraph
        When Change the paragraph alignment for several times by Icon button in 'Context Sensitive' Toobar.
        When Undo randomly
        When Redo randomly
        When Set paragraph style (Bullet 1, Heading 2 ....) for the paragraph
        When Change the paragraph alignment for several times by shortcut key(Ctrl+E,Ctrl+L. ...).
        When Undo randomly
        When Redo randomly
        When Set paragraph properties(Indent, Numbering Style,Borders,Background ....) for the paragraph.
        When Change the paragraph alignment for several times by 'Paragraph Properties-)Alignment' dialog.
        When Undo randomly
        When Redo randomly
        When Close the document (Saved or without saved)
        Then Close the document succesfully.
