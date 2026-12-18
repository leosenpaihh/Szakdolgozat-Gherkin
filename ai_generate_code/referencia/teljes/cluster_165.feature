# Cluster: 165
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 165

# Source: AOOTest-662_TOC_-_Create_from_-_Additional_Styles.html
    Scenario: AOOTest-662 TOC - Create from - Additional Styles
        Given New a Text Document, create 3 paragraph style from Style list panel, named A,B,C.
        When Select menu Insert-)Indexes and Tables-)Indexes and Tables-)Index/Table tab
        Then Indexes and Tables dialog pops up
        When Check on Additional Styles,
        Then Additional Style button is enabled
        When Click Additional Style button
        Then Assign Styles dialog pops up
        When Assign A,B,C to Level 1,2,3 separately by Left/Right button, OK
        Then Assign Styles dialog is closed
        When OK
        Then Indexes and Tables dialog is closed
        When Reopen Indexes and Tables dialog, check off Additional Styles, OK
        Then the paragraph 1,2,3 are not in TOC
