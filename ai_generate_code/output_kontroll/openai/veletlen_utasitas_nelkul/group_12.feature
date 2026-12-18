# Csoport: 12
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html
# Teszt: AOOTest-1950_Cross_reference_table.html

Feature: Text Cell Properties and Cross Reference Support

  Background:
    Given AOO is installed under certain locale
    And AOO is launched
  
  Scenario: Verify text cell properties can be applied/modified properly - alignment - text direction
    When I check on 'Enable for complex texts layout(CTL)' in 'Tools -> Options -> Language Settings -> Languages'
    Then CTL font properties should be shown in Text and Cell Properties dialog
    When I create a new spreadsheet
    Then a new spreadsheet is created
    When I input texts into a cell, then select the cell
    When I enter Text and Cell Properties dialog then active Alignment tab page
    When I select an option from Text direction list, then click OK button
    Then specific text direction should be applied properly
    When I repeat these steps several times with different options
    Then the same result should occur
    When I select a cell range which covers the cell mentioned earlier
    Then cells are selected
    When I check Text direction in Text and Cell Properties dialog
    Then Text direction is blank if there are more than one direction options in selected range
    When I select an option from Text direction, then click OK button
    Then specific text direction should be applied properly to contents in all selected cells
    When I undo several times, then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    Then the file should be saved properly
    When I re-open the file and check
    Then the file should be saved properly

  Scenario: Check OOXML(MS Word) support with feature Cross reference(table) in AOO
    Given I have an apache.org account to get the sample document
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn in MS Word 2007
    Then the document is opened successfully
    When I open it in AOO
    Then it can be opened successfully
    When I check the bookmark as a cross reference in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer
