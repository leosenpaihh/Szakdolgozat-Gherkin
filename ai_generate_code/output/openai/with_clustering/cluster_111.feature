# Cluster: 111
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 111
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-680_Change_numbering_type_for_paragraphs_created_by_MS_Office_2003.html
Feature: Change numbering type for paragraphs created by MS Office 2003

  Background:
    Given the sample file is opened

  Scenario: Change numbering type for multiple paragraphs
    When I select Paragraph3 to Paragraph7 and choose Bullets and Numbering from the context menu
    And I switch to the Numbering Type tab and select a different numbering type
    Then all the selected paragraphs should apply the new selected numbering type

    When I select Paragraph11 to Paragraph13 and choose Bullets and Numbering from the context menu
    And I switch to the Numbering Type tab and select a different numbering type
    Then all the selected paragraphs should apply the new selected numbering type

    When I select Paragraph16, Paragraph17 and empty lines after Paragraph17 and choose Bullets and Numbering from the context menu
    And I switch to the Numbering Type tab and select a different numbering type
    Then Paragraph16 and Paragraph17 should be applied with the new numbering type with values 1 and 2

    When I save the file and close it
    Then the file should save and close correctly

    When I reopen the saved file in Current AOO
    Then it should open correctly and all numbering should be correct

    When I reopen the new saved file in MS Office 2003
    Then it should open correctly

    When I open the original sample file in AOO again
    And I select Paragraph3 and Paragraph7 (using ctrl to select these 2 paragraphs) and choose Bullets and Numbering from the context menu
    And I switch to the Numbering Type tab and select a different numbering type
    Then Paragraph3 should change to the new selected numbering type with value 1

    When I select Paragraph17 and choose Bullets and Numbering from the context menu
    And I switch to the Numbering Type tab and select a different numbering type
    Then Paragraphs 16-20 should change to the new selected numbering type with values starting from 1

    When I save this file and close it
    Then the file should save and close correctly

    When I reopen the saved file in Current AOO
    Then it should open correctly and all numbering should be correct

    When I reopen the new saved file in MS Office 2003
    Then it should open correctly

    And I check for documentation importance
    Then the importance should be noted as "Importance:"

