# Cluster: 107
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 107
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-20_Link_Sheet_from_other_file.html
Feature: Link sheet from other file

  Scenario: Link sheet from other file using different modes
    Given a new SpreadSheet document SC1 is created with values and formulas in every sheet
    And SC1 is saved and closed
    When a new SpreadSheet document SC2 is created
    And three new sheets are inserted into SC2 linked to SC1 sheets with modes NONE, VALUE, and NORMAL
    Then the linking is successful
    And the document is saved and reopened
    And the linking status remains the same as before saving
    When the formulas in SC1 are changed and the file is closed
    And the SC2 document is opened and the links are updated
    Then the results in SC2 should update correctly according to the link modes NONE, VALUE, and NORMAL

