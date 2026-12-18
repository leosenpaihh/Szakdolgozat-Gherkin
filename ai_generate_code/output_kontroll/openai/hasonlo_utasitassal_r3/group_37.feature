# Csoport: 37
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
# Teszt: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html

Feature: Table of Contents Functionality

  Background:
    Given a new text document

  Scenario Outline: Modify the Table of Contents
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style and the second to Heading 2 style
    Then I should see the assignments done correctly
    When I click "Insert-)Index and Tables-)Indexes and Tables..."
    Then the Insert Index/Table dialog should pop up
    When I click the OK button
    Then a default Index and Table should be inserted correctly
    When I change the second paragraph style to Heading 3
    When I right click on the TOC and select update
    Then the TOC should update correctly with the Heading 2 change to Heading 3 in TOC item

  Examples:
    | Test Case          |
    | AOOTest-657       |

  Scenario Outline: Insert Table of Contents with Default Settings
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style and the second to Heading 2 style
    Then I should see the assignments done correctly
    When I click "Insert-)Index and Tables-)Indexes and Tables..."
    Then the Insert Index/Table dialog should pop up
    When I click the OK button
    Then a default Index and Table should be inserted correctly

  Examples:
    | Test Case          |
    | AOOTest-672       |
