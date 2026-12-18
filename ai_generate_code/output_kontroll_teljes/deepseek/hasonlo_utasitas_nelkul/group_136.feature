# Csoport: 136
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-659_Default_jumping_TOC--Save_and_open_for_TOC.html
# Teszt: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html

Feature: Default jumping TOC

Scenario: Save and open for TOC
Given a new Text Document with two pages
And two paragraphs are input in page 1 and then two paragraphs in page 2
And the first paragraph is assigned to Heading 1 style and the second to Heading 2 style for both page 1 and page 2
When the user clicks Insert-Indexes and Tables-Indexes and Tables...
Then the Insert Index/Table dialog pops up
When the user clicks the OK button
Then a default Index and Table is inserted correctly
When the user saves the document
Then the document is saved correctly
When the user reopens the document
Then the document opens correctly
When the user moves the mouse on the third TOC item
And presses Ctrl key and then clicks any part of the third item
Then it jumps to the first paragraph of page 2

Scenario: CtrlClick will do jumping in multi-pages
Given a new Text Document with two pages
And two paragraphs are input in page 1 and then two paragraphs in page 2
And the first paragraph is assigned to Heading 1 style and the second to Heading 2 style for both page 1 and page 2
When the user clicks Insert-Indexes and Table-Indexes and Tables...
Then the Insert Index/Table dialog pops up
When the user clicks the OK button
Then a default Index and Table is inserted correctly
When the user moves the mouse on the third TOC item
And presses Ctrl key and then clicks any part of the third item
Then it jumps to the first paragraph of page 2
When the user moves the mouse on the fourth TOC item
And clicks any part of the item
Then no jumping happens
When the user presses Ctrl key and then clicks any part of the fourth item
Then it jumps to the second paragraph of page 2
