# Cluster: 107
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 107
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-20_Link_Sheet_from_other_file.html
Feature: Link sheet from other file

Scenario: Link sheets from another file using different link modes
  Given a new SpreadSheet document SC1 is created
  When some values and formulas are input in every sheet of SC1
  And SC1 is saved to a file and closed
  Then the save and close should succeed

  Given a new SpreadSheet document SC2 is created
  When 3 new sheets are inserted into SC2
  And they are linked to the sheets of SC1 using link modes NONE, VALUE, and NORMAL
  Then the link should succeed

  When the document SC2 is saved and reopened
  Then the linked sheets should be the same as in the previous link step

  When the formula in SC1 is changed and SC1 is closed
  And SC2 is opened and the link is updated
  Then the result in SC2 should update correctly

