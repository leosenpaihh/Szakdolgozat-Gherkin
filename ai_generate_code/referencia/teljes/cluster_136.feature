# Cluster: 136
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 136

# Source: AOOTest-659_Default_jumping_TOC--Save_and_open_for_TOC.html
    Scenario: AOOTest-659 Default jumping TOC--Save and open for TOC
        Given New Text Document new two pages
        When Input two paragraphs in page 1 and then two paragraphs in page 2.
        When Assign the first paragraph to Heading 1 style and the second Heading 2 style for page 1 and page 2.
        Then Assign correctly.
        When Click 'Insert-)Indexes and Tables-)Indexes and Tables...'
        Then Insert Index/Table dialog pop up.
        When Click OK button
        Then A default Index and Table was inserted correctly.
        When Save it
        Then Save correctly.
        When Reopen it.
        Then Open correctly.
        When Move Mouse on the third TOC item.
        When Press Ctrl key and then click any part of the third item.
        Then It will jumping to the first paragraph of page 2.

# Source: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html
    Scenario: AOOTest-654 Default jumping TOC--CtrlClick will do jumping in multi-pages
        Given New Text Document and new two pages
        When Input two paragraphs in page 1 and then two pages in page 2.
        When Assign the first paragraph to Heading 1 style and the second Heading 2 style for page 1 and page 2.
        Then Assign correctly.
        When Click 'Insert-)Indexes and Table-)Indexes and Tables...'
        Then Insert Index/Table dialog pop up.
        When Click OK button
        Then A default Index and Table was inserted correctly.
        When Move Mouse on the third TOC item.
        When Press Ctrl key and then click any part of the third item.
        Then It will jumping to the first paragraph of page 2.
        When Move Mouse on the fourth TOC item.
        When Click any part of the item.
        Then There no jumping happened.
        When Press Ctrl key and then click any part of the fourth item.
        Then It will jumping to the second paragraph of page 2.
