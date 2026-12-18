# Csoport: 37
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
# Teszt: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html

Feature: TOC Functionality

Scenario: AOOTest-657 Default jumping TOC - Modify the TOC
  Given a new text document is created
  When input two paragraphs
  And assign the first paragraph to Heading 1 style and the second to Heading 2 style
  Then the styles are assigned correctly
  When click 'Insert->Index and Tables->Indexes and Tables...'
  Then the Insert Index/Table dialog pops up
  When click the OK button
  Then a default Index and Table is inserted correctly
  When change the second paragraph style to Heading 3
  And right click on the TOC and select the Update menu item
  Then the TOC updates correctly and the Heading 2 changes to Heading 3 in the TOC item

Scenario: AOOTest-672 Default jumping TOC - Insert TOC with default settings
  Given a new text document is created
  When input two paragraphs
  And assign the first paragraph to Heading 1 style and the second to Heading 2 style
  Then the styles are assigned correctly
  When click 'Insert->Index and Tables->Indexes and Tables...'
  Then the Insert Index/Table dialog pops up
  When click the OK button
  Then a default Index and Table is inserted correctly
