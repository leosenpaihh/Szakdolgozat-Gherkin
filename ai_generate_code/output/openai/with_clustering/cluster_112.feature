# Cluster: 112
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 112
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-679_Change_numbering_type_contain_outline_style_number.html
Feature: Change numbering type contain outline style number

  Background:
    Given a new writer document is created
    And 10 paragraphs are inputted
    And paragraph 1-5 have a numbering
    And paragraph 6-10 have another numbering

  Scenario: Change numbering type for selected paragraphs
    When paragraphs 5-7 are selected
    And from the context menu "Numbering/Bullets..." is selected again
    Then the "Bullets and Numbering" dialog should open
    When I switch to the Numbering Type tab
    And I select a new numbering type different from the applied two
    And I click the "OK" button to apply
    Then paragraph 1-4 should have a numbering type set in step 1
    And paragraph 8-10 should have another numbering type set in step 1
    And paragraph 5-7 should have a new numbering type set in step 2

