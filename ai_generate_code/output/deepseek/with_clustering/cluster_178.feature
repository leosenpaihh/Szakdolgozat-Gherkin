# Cluster: 178
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 178
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-681_Change_numbering_type_for_paragraphs_with_2_numbering_rule_-_with_restart_number.html
Feature: Change numbering type for paragraphs with 2 numbering rules with restart number

Scenario: Change numbering type for paragraphs and restart number
Given a new text document is created and 12 paragraphs are input
When paragraph 1 to paragraph 6 are selected and from context menu Bullets and Numbering is selected
And user switches to Numbering Type tab and selects a numbering type and clicks ok
And paragraph 7 to paragraph 10 are selected and from context menu Bullets and Numbering is selected
And user switches to Numbering Type tab and selects another numbering type
And in paragraph 4 from context menu user selects restart number
And paragraph 3 to paragraph 8 are selected and from context menu Bullets and Numbering is selected
And user switches to Numbering Type tab and selects another new numbering type and clicks ok
Then all the selected paragraphs are applied with the new numbering type and value is from 1
When user presses ctrl+z
Then undo is successful
When paragraph 3, paragraph 5, and paragraph 8 are selected with cursor in paragraph 8
And user switches to Numbering Type tab and selects another new numbering type and clicks ok
Then paragraph 3, paragraph 5, and paragraph 7 to paragraph 10 are applied with the new numbering type and value starts from 1 meaning paragraph 3 value is 1, paragraph 5 value is 2, paragraph 7 value is 3
When user presses ctrl+z
Then undo is successful
When paragraph 3, paragraph 5, and paragraph 8 are selected with cursor in paragraph 3
And user switches to Numbering Type tab and selects another new numbering type and clicks ok
Then number for paragraph 1 to paragraph 3 is changed using new numbering type and value starts from 1
When user presses ctrl+z
Then undo is successful
When paragraph 3, paragraph 5, and paragraph 8 are selected with cursor in paragraph 5
And user switches to Numbering Type tab and selects another new numbering type and clicks ok
Then number for paragraph 3 is changed using new numbering type and value is 1

