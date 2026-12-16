# Cluster: 2
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 2
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-719_Extend_Text__Cell_Properties_Alignment_Indent.html
Feature: Text Cell Properties Alignment Indent

  Background:
    Given a new spreadsheet is created

  Scenario: Modify text cell properties for alignment indent
    When I input texts into a cell, then select the cell
    And I enter Text and Cell Properties dialog then active Alignment tab page
    Then indent is disabled if horizontal alignment is not 'Left'
    
    When I set horizontal alignment as 'Left'
    Then indent is enabled
    
    When I change indent value, then click OK button
    Then alignment and indent should be applied properly
    
    When I repeat the previous steps several times with different indent values
    Then alignment and indent should be applied properly each time

    When I select a cell range that covers the cell mentioned
    Then cells are selected
    
    When I check indent in Text and Cell Properties dialog
    Then indent is disabled since horizontal alignment is blank
    
    When I set horizontal alignment as 'Left'
    Then indent is enabled
    
    When I change indent value, then click OK button
    Then alignment and indent should be properly applied to all cells in the selected range
    
    When I undo several times, then redo several times
    Then undo and redo should perform properly

    When I save and close the file
    And I re-open the file and check
    Then applied indents should be saved properly

