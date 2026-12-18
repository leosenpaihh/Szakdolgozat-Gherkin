# Cluster: 93
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 3

Feature: Cluster 93

# Source: AOOTest-669_TOC_-_Type_-_Table_of_Contents.html
    Scenario: AOOTest-669 TOC - Type - Table of Contents
        Given New a Text Document
        When Input 10 paragraphs, apply Heading 1-10 style to them for each paragraph.
        When Select menu Insert-)Indexes and Tables-)Indexes and Tables
        Then Indexes and Tables dialog pops up
        When Input a title for the TOC, select Table of Contents from Type combo box, check off Protected against manual changes, OK
        Then TOC is inserted, 10 levels, and you can modify the text of the TOC
        When Reopen Indexes and Tables dialog by editing the TOC,check on Protected against manual changes,set Evaluate to level to 5 ,OK
        Then You could not modify the TOC content.

# Source: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
    Scenario: AOOTest-663 TOC - Create from - Index marks
        Given New a Text Document
        When Input 3 paragraphs, create entries for paragraph 1*3 by Inset-)Indexes and Tables-)Entries, select Table of Content and Level
        When Select menu Insert-)Indexes and Tables-)Indexes and Tables-)Index/Table tab
        Then Indexes and Tables dialog pops up
        When Check off Index marks, OK
        Then TOC is inserted, paragraph 1*3 are not in the TOC
        When Reopen Indexes and Tables dialog by editing the TOC, check on Index marks, OK
        Then TOC is inserted, paragraph 1*3 are in the TOC

# Source: AOOTest-664_TOC_-_Create_from_-_Outline.html
    Scenario: AOOTest-664 TOC - Create from - Outline
        Given New a Text Document
        When Input 3 paragraphs, apply Heading 1-3 style to them for each paragraph.
        When Select menu Insert-)Indexes and Tables-)Indexes and Tables in Index/Table tab
        Then Indexes and Tables dialog pops up
        When Check off Outline, OK
        Then TOC is inserted, 3 paragraphs are not in the TOC
        When Reopen Indexes and Tables dialog by editing the TOC, check on Outline, OK
        Then TOC is inserted, 3 paragraphs are in the TOC
