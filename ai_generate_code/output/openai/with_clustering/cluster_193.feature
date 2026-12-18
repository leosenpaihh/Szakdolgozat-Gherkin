# Cluster: 193
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 193
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-276_Extend_Text__Cell_Properties_Alignment_Text_degree.html
Feature: Verify text cell properties alignment for text degree

  Background:
    Given a new spreadsheet is created

  Scenario: Modify text degree in cell properties
    When input texts into a cell, then select the cell
    And enter 'Format Cells' dialog then Alignment tab page
    Then type some characters into degrees field
    And expect characters won't be accepted
    When type a whole number that larger than 359 into degrees field
    Then expect degrees value will be 359
    When type a decimal which is between 0 and 359 into degrees field
    Then expect only whole number is input
    When type a whole number that is between 0 and 359 into degrees field
    Then expect value is input, and knob should be updated properly
    When click OK button
    Then expect specific degrees should be applied to the texts
    When repeat steps 2, 3, 7 and 8 several times, try different values
    Then expect ditto
    When select a cell range which covers the cell mentioned in step 2
    Then expect cells are selected
    When check degrees in Text and Cell Properties dialog
    Then expect degrees is blank if there are more than one degree values in selected range
    When set degrees value, then click OK button
    Then expect specific degrees should be applied to the selected texts
    When undo several times, then redo several times
    Then expect undo and redo should perform properly
    When save and close file
    When re-open the file and check
    Then expect file should be saved properly

