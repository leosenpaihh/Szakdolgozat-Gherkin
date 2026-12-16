# Cluster: 37
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
Feature: Modify the TOC

Scenario: Default jumping TOC - Modify the TOC
  Given New Text Document
  And Input two paragraphs
  When Assign the first paragraph to Heading 1 style and the second Heading 2 style
  Then Assign correctly
  When Click 'Insert->Index and Tables->Indexes and Tables...'
  Then Insert Index/Table dialog pop up
  When Click OK button
  Then A default Index and Table was inserted correctly
  When Change the second paragraph style to Heading 3
  And Right click on the TOC and select Update menu item
  Then The TOC update correctly
  And The Heading 2 change to Heading 3 in TOC item

# Source: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html
Feature: Default jumping TOC insertion

  Scenario: Insert TOC with default settings
    Given a new text document
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style
    And I assign the second paragraph to Heading 2 style
    Then the styles are assigned correctly
    When I click 'Insert -> Index and Tables -> Indexes and Tables...'
    Then the Insert Index/Table dialog pops up
    When I click the OK button
    Then a default Index and Table is inserted correctly

