# Cluster: 64
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 64

# Source: AOOTest-804_Edit_paragraph_Alignment.html
    Scenario: AOOTest-804 Edit paragraph Alignment
        Given Launch OO and new a text Document.
        Then Apache OpenOffice is launched and new Document is created.
        When Input 1 paragraph
        When Change the paragraph alignment for several times by Icon button in 'Context Sensitive' Toobar.
        Then Change successfully.
        When Undo randomly
        Then Undo work normally.
        When Redo randomly
        Then Redo work normally.
        When Set paragraph style (Bullet 1, Heading 2 ....) for the paragraph
        Then Set successfully.
        When Change the paragraph alignment for several times by shortcut key(Ctrl+E,Ctrl+L. ...).
        Then Change successfully.
        When Undo randomly
        Then Undo work normally.
        When Redo randomly
        Then Redo work normally.
        When Set paragraph properties(Indent, Numbering Style,Borders,Background ....) for the paragraph.
        Then Set successfully.
        When Change the paragraph alignment for several times by 'Paragraph Properties-)Alignment' dialog.
        Then Change successfully.
        When Undo randomly
        Then Undo work normally.
        When Redo randomly
        Then Redo work normally.
        When Close the document (Saved or without saved)
        Then Close the document succesfully.
