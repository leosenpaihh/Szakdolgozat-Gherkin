# Cluster: 165
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 165

# Source: AOOTest-662_TOC_-_Create_from_-_Additional_Styles.html
    Scenario: AOOTest-662 TOC - Create from - Additional Styles
        Given New a Text Document, create 3 paragraph style from Style list panel, named A,B,C.
        When Select menu Insert-)Indexes and Tables-)Indexes and Tables-)Index/Table tab
        When Check on Additional Styles,
        When Click Additional Style button
        When Assign A,B,C to Level 1,2,3 separately by Left/Right button, OK
        When OK
        When Reopen Indexes and Tables dialog, check off Additional Styles, OK
        Then the paragraph 1,2,3 are not in TOC
