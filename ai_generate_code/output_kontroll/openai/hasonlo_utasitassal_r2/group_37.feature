# Csoport: 37
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
# Teszt: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html

Feature: TOC Modification and Insertion

  Background:
    Given a New Text Document
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style
    And I assign the second paragraph to Heading 2 style

  Scenario Outline: Modify the TOC
    When I click 'Insert-)Index and Tables-)Indexes and Tables...'
    Then the Insert Index/Table dialog pops up
    When I click the OK button
    Then a default Index and Table is inserted correctly
    When I change the second paragraph style to Heading 3
    And I right click on the TOC and select Update menu item
    Then the TOC updates correctly with Heading 2 changed to Heading 3 in TOC item

  Examples:
    | Test Case              |
    | AOOTest-657           |

  Scenario Outline: Insert TOC with default settings
    When I click 'Insert-)Index and Tables-)Indexes and Tables...'
    Then the Insert Index/Table dialog pops up
    When I click the OK button
    Then a default Index and Table is inserted correctly

  Examples:
    | Test Case              |
    | AOOTest-672           |
