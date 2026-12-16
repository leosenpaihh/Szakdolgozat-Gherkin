# Cluster: 37
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
Feature: Modify the Table of Contents

  Background:
    Given I have a document with two paragraphs

  Scenario: Update Table of Contents after modifying paragraph styles
    When I assign the first paragraph to Heading 1 style
    And I assign the second paragraph to Heading 2 style
    Then I should assign correctly

    When I click 'Insert > Index and Tables > Indexes and Tables...'
    Then the Insert Index/Table dialog should pop up

    When I click the OK button
    Then a default Index and Table should be inserted correctly

    When I change the second paragraph style to Heading 3
    And I right click on the TOC and select Update
    Then the TOC should update correctly
    And the Heading 2 should change to Heading 3 in the TOC item

# Source: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html
Feature: Insert Table of Contents with Default Settings

  Background:
    Given a document is open

  Scenario: Inserting a Table of Contents
    When the user inputs two paragraphs
    And assigns the first paragraph to Heading 1 style
    And assigns the second paragraph to Heading 2 style
    And clicks 'Insert' and selects 'Index and Tables...'
    And clicks the OK button
    Then a default Table of Contents should be inserted correctly

