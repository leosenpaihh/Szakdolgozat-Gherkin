# Csoport: 37
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
# Teszt: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html

Feature: Table of Contents Management

  Background:
    Given a new text document

  Scenario Outline: Modify the Table of Contents
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style and the second to Heading 2 style
    Then it should assign correctly
    When I click 'Insert-)Index and Tables-)Indexes and Tables...'
    Then the Insert Index/Table dialog should pop up
    When I click the OK button
    Then a default Index and Table should be inserted correctly
    When I change the second paragraph style to Heading 3
    And I right click on the TOC and select Update
    Then the TOC should update correctly with the Heading 2 change to Heading 3 in the TOC item

  Examples:
    |                |
    | Expected Result |
    | ''             |
    | ''             |
    | ''             |
    | ''             |
    | ''             |
    | ''             |
    | ''             |

  Scenario: Insert Table of Contents with default settings
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style and the second to Heading 2 style
    Then it should assign correctly
    When I click 'Insert-)Index and Tables-)Indexes and Tables...'
    Then the Insert Index/Table dialog should pop up
    When I click the OK button
    Then a default Index and Table should be inserted correctly

  Examples:
    |                |
    | Expected Result |
    | ''             |
    | ''             |
    | ''             |
    | ''             |
    | ''             |
    | ''             |
    | ''             |
    | ''             |
    | ''             |
