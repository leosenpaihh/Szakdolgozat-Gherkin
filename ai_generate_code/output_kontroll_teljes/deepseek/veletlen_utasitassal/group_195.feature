# Csoport: 195
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-341_Sort_Options_Copy_sort_results_to.html
# Teszt: AOOTest-178_PureText-Bold,Italic.html

Feature: Sort Options Copy Sort Results
  Scenario: Verify sort functionality and persistence
    Given Launch application then create a sc document
    When Input some data
    Then Sort dialog pops up
    When Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending and case sensitively
    When Undo and Redo for several times
    Then Work correctly
    When Move focus to another sheet then select a cell range
    Then A named range is created
    When Set focus to the original data
    And Select an item in 'Sort by' list and choose 'Ascending'
    Then Verify data is sorted by the selected item ascending and case sensitively
    When Undo and Redo for several times
    Then Work correctly
    When Save and close document
    And Reopen document
    Then Verify data sort is not lost

Feature: OOXML PowerPoint Animation Support
  Scenario: Verify Grow with Color Basic Emphasis Animation Effect
    Given Open the sample document FFCMS2007FFCSD_Animation_55.pptx in MS PowerPoint 2007
    When Play it by main menu or press F5
    Then See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress
