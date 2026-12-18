# Csoport: 195
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-341_Sort_Options_Copy_sort_results_to.html
# Teszt: AOOTest-178_PureText-Bold,Italic.html

Feature: Spreadsheet sorting and presentation animation compatibility

  Scenario: Sort options functionality in spreadsheet document
    Given I launch the application and create a spreadsheet document
    And I input data into the document
    When I select an item in the Sort by list and choose Ascending
    Then the data is sorted by the selected item ascending and case sensitively
    And undo and redo operations work correctly for several times
    When I move focus to another sheet and select a cell range
    Then a named range is created
    When I set focus to the original data
    And I select an item in the Sort by list and choose Ascending
    Then the data is sorted by the selected item ascending and case sensitively
    And undo and redo operations work correctly for several times
    When I save and close the document
    And I reopen the document
    Then the data sort state is preserved

  Scenario: Verify OOXML PowerPoint animation effect compatibility
    Given I have a sample document FFCMS2007FFCSD_Animation_55.pptx from the Apache OpenOffice test repository
    When I open the document in OpenOffice
    Then the document can be opened successfully
    When I play the presentation via the main menu or F5
    Then the animation effect displays the same between MS PowerPoint and AOO Impress
