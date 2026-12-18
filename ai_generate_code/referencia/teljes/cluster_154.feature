# Cluster: 154
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 154

# Source: AOOTest-656_Default_jumping_TOC--Insert_index_and_Table_dialog_-_UI.html
    Scenario: AOOTest-656 Default jumping TOC--Insert index and Table dialog - UI
        Given New Text Document
        When Input two paragraphs.
        When Assign the first paragraph to Heading 1 style and the second Heading 2 style.
        Then Assign correctly.
        When Click 'Insert-)Index and Tables-)Indexes and Tables...' and check off the preview check box
        Then Insert Index/Table dialog pop up.
        When Check on the Preview check box
        Then It should be:
        When Check the Level 2-10
        Then It should same as step 4.

# Source: AOOTest-655_Default_jumping_TOC--default_Character_style.html
    Scenario: AOOTest-655 Default jumping TOC--default Character style
        Given New Text Document
        When Input two paragraphs.
        When Assign the first paragraph to Heading 1 style and the second Heading 2 style.
        Then Assign correctly.
        When Click 'Insert-)Indexes and Tables-)Indexes and Tables...'
        Then Insert Index/Table dialog pop up.
        When Check the 'LS' and 'LE' tokes in the Structure of TOC
        Then Character Style's default value should be:
        When Check Level 2-10
        Then It should same as step 5.
