# Cluster: 112
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 112
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-679_Change_numbering_type_contain_outline_style_number.html
Feature: Change numbering type containing outline style number

Scenario: Apply a new numbering type to a range of paragraphs with existing numbering
  Given a new writer document is created
  And 10 paragraphs are input
  And paragraph1-5 have a numbering
  And paragraph6-10 have another numbering
  When paragraph 5-7 are selected
  And from the context menu 'Numbering/Bullets...' is selected again
  Then the 'Bullets and Numbering' dialog opens
  When the Numbering Type tab is switched to
  And a new numbering type different from the applied two in step 1 is selected
  And the 'OK' button is clicked to apply
  Then paragraph 1-4 should have a numbering type set in step 1
  And paragraph 8-10 should have another numbering type set in step 1
  And paragraph 5-7 should have a new numbering type set in step 2

Scenario: Manual
  Given the test importance is noted

