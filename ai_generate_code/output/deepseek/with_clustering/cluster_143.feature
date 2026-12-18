# Cluster: 143
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 143
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-805_Edit_paragraph_IndentSpacing.html
Feature: Edit paragraph indent and spacing

  Scenario: Edit paragraph indent and spacing properties with undo and redo
    Given Launch OO,new a text document.
    Then Document created successful.
    When Input some paragraphs.
    And Apply Indent(Before  text, after text,first line ...)  to current paragraph  for several  times by 'Paragraph Properties-)Indents*Spacing' dialog.
    Then Properties  are correctly applied
    When Undo randomly
    Then Undo work normally.
    When Redo randomly
    Then Redo work normally.
    When Select all paragraphs  then apply Spacing(Above paragraph,Below paragrap ...)  to paragraphs   for several times by 'Paragraph Properties-)Indents*Spacing' dialog.
    Then Properties  are correctly applied
    When Undo randomly
    Then Undo work normally.
    When Redo randomly
    Then Redo work normally.
    When Select all paragraphs  then apply Line Spacing(Single,1.5 Lines,Double ...)  to paragraphs  for  several times by 'Paragraph Properties-)Indents*Spacing' dialog.
    Then Properties  are correctly applied
    When Undo randomly
    Then Undo work normally.
    When Redo randomly
    Then Redo work normally.
    When Close the document (Saved or without saved)Redo randomly
    Then Close the document succesfully.Redo work normally.

