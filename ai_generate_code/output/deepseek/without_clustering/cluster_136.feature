# Cluster: 136
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-659_Default_jumping_TOC--Save_and_open_for_TOC.html
Feature: Default jumping TOC - Save and open for TOC.html

  Scenario: Default jumping TOC after saving and reopening
    Given a new text document with two pages
    When the user inputs two paragraphs in page 1 and then two paragraphs in page 2
    And assigns the first paragraph to Heading 1 style and the second to Heading 2 style for page 1 and page 2
    Then the styles are assigned correctly
    When the user clicks Insert > Indexes and Tables > Indexes and Tables
    Then the Insert Index/Table dialog pops up
    When the user clicks the OK button
    Then a default Index and Table is inserted correctly
    When the user saves the document
    Then the document is saved correctly
    When the user reopens the document
    Then the document opens correctly
    When the user moves the mouse over the third TOC item
    And presses the Ctrl key and clicks any part of the third item
    Then it jumps to the first paragraph of page 2

# Source: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html
Feature: Default jumping TOC with CtrlClick in multi-pages

  Scenario: CtrlClick on TOC items in a multi-page document
    Given New Text Document and new two pages
    And Input two paragraphs in page 1 and then two pages in page 2
    When Assign the first paragraph to Heading 1 style and the second Heading 2 style for page 1 and page 2
    Then Assign correctly
    When Click 'Insert-)Indexes and Table-)Indexes and Tables...'
    Then Insert Index/Table dialog pop up
    When Click OK button
    Then A default Index and Table was inserted correctly
    When Move Mouse on the third TOC item
    And Press Ctrl key and then click any part of the third item
    Then It will jumping to the first paragraph of page 2
    When Move Mouse on the fourth TOC item
    And Click any part of the item
    Then There no jumping happened
    When Press Ctrl key and then click any part of the fourth item
    Then It will jumping to the second paragraph of page 2

