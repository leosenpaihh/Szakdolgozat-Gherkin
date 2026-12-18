# Cluster: 178
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 178
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-681_Change_numbering_type_for_paragraphs_with_2_numbering_rule_-_with_restart_number.html
Feature: Change numbering type for paragraphs with 2 numbering rule with restart number

Scenario: Verify changing numbering types with restarts and undo operations
Given I have created a new text document with 12 paragraphs
When I select paragraphs 1 to 6 and apply a numbering type
And I select paragraphs 7 to 10 and apply a different numbering type
And I select paragraph 4 and choose restart number
And I select paragraphs 3 to 8 and apply a new numbering type
Then all selected paragraphs should be applied with the new numbering type starting from 1
When I press ctrl+z
Then the action is undone successfully
When I select paragraphs 3, 5, and 8 with the cursor in paragraph 8
And I apply a new numbering type
Then paragraphs 3, 5, and 7 to 10 are applied with the new numbering type starting from 1
When I press ctrl+z
Then the action is undone successfully
When I select paragraphs 3, 5, and 8 with the cursor in paragraph 3
And I apply a new numbering type
Then paragraphs 1 to 3 are changed to the new numbering type starting from 1
When I press ctrl+z
Then the action is undone successfully
When I select paragraphs 3, 5, and 8 with the cursor in paragraph 5
And I apply a new numbering type
Then paragraph 3 is changed to the new numbering type with value 1

