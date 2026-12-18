# Cluster: 143
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 143

# Source: AOOTest-805_Edit_paragraph_IndentSpacing.html
    Scenario: AOOTest-805 Edit paragraph IndentSpacing
        Given Launch OO,new a text document.
        Then Document created successful.
        When Input some paragraphs.
        When Apply Indent(Before text, after text,first line ...) to current paragraph for several times by 'Paragraph Properties-)Indents*Spacing' dialog.
        Then Properties are correctly applied
        When Undo randomly
        Then Undo work normally.
        When Redo randomly
        Then Redo work normally.
        When Select all paragraphs then apply Spacing(Above paragraph,Below paragrap ...) to paragraphs for several times by 'Paragraph Properties-)Indents*Spacing' dialog.
        Then Properties are correctly applied
        When Undo randomly
        Then Undo work normally.
        When Redo randomly
        Then Redo work normally.
        When Select all paragraphs then apply Line Spacing(Single,1.5 Lines,Double ...) to paragraphs for several times by 'Paragraph Properties-)Indents*Spacing' dialog.
        Then Properties are correctly applied
        When Undo randomly
        Then Undo work normally.
        When Redo randomly
        Then Redo work normally.
        When Close the document (Saved or without saved)Redo randomly
        Then Close the document succesfully.Redo work normally.
