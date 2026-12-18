# Csoport: 7
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-344_Sort_Options_Direction_Sort_columns.html
# Teszt: AOOTest-624_AutoText_-_Insert_AutoText_by_button.html

Feature: Sort Options and AutoText Insertion

  Background:
    Given Launch application

  Scenario: Sort columns in a document
    When create a sc document
    And input some data in one row
    Then sort dialog pops up
    When select "Left to right (sort columns)" in options
    And check range contains row labels
    Then verify data is sorted by the selected item ascending from left to right
    When undo * redo for several times
    Then work correctly
    When save and close document
    And reopen document
    Then sort is not lost

  Scenario: Insert AutoText by button
    Given new a Text Document
    When select menu Edit -> Auto Text
    Then the Auto Text dialog pops up
    When select an AutoText entry and click insert button
    Then the auto text is inserted to the document
