# Cluster: 37
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 37

# Source: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
    Scenario: AOOTest-657 Default jumping TOC--Modify the TOC
        Given New Text Document
        When Input two paragraphs.
        When Assign the first paragraph to Heading 1 style and the second Heading 2 style.
        Then Assign correctly.
        When Click 'Insert-)Index and Tables-)Indexes and Tables...'
        Then Insert Index/Table dialog pop up.
        When Click OK button
        Then A default Index and Table was inserted correctly.
        When Change the second paragraph style to Heading 3.
        When Right click on the TOC and select Update menu item
        Then The TOC update correctly. The Heading 2 change to Heading 3 in TOC item.

# Source: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html
    Scenario: AOOTest-672 Default jumping TOC--Insert TOC with default settings
        Given New Text Document
        When Input two paragraphs.
        When Assign the first paragraph to Heading 1 style and the second Heading 2 style.
        Then Assign correctly.
        When Click 'Insert-)Index and Tables-)Indexes and Tables...'
        Then Insert Index/Table dialog pop up.
        When Click OK button
        Then A default Index and Table was inserted correctly.
