# Csoport: 12
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html
# Teszt: AOOTest-1950_Cross_reference_table.html

Feature: Text Cell Properties and Cross Reference Support

  Background:
    Given AOO is installed under a certain locale
    When I launch AOO
    And I check on 'Enable for complex texts layout(CTL)' in 'Tools - Options - Language Settings - Languages'

  Scenario Outline: Verify text cell properties alignment and text direction
    Given I create a new spreadsheet
    Then a new spreadsheet is created
    When I input texts into a cell, then select the cell
    And I enter Text and Cell Properties dialog then activate the Alignment tab
    And I select an option from the Text direction list, then click OK button
    Then specific text direction should be applied properly
    And I repeat these steps several times, trying different options
    When I select a cell range that covers the previously mentioned cell
    Then cells are selected
    And I check Text direction in Text and Cell Properties dialog
    Then text direction is blank if there are more than one direction options in the selected range
    When I select an option from Text direction, then click OK button
    Then specific text direction should be applied properly to contents in all selected cells
    When I undo several times, then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file and check
    Then the file should be saved properly

  Scenario: Check OOXML (MS Word) support with feature Cross reference
    Given I need an apache.org account to get the sample document
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it can be opened successfully
    When I check the bookmark as cross reference in both documents
    Then it displays the same between MS Word and AOO Writer
