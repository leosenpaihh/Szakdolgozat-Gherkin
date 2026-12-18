# Csoport: 195
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-341_Sort_Options_Copy_sort_results_to.html
# Teszt: AOOTest-178_PureText-Bold,Italic.html

Feature: Sort Options and Document Handling

  Background:
    Given the application is launched
    And a sc document is created

  Scenario: Sort data and verify results
    When input some data
    Then the sort dialog pops up
    When select an item in 'Sort by' list and choose 'Ascending'
    Then verify data is sorted by the selected item ascending and case sensitively
    When undo and redo several times
    Then it works correctly
    When move focus to another sheet then select a cell range
    Then a named range is created
    When set focus to the original data
    When select an item in 'Sort by' list and choose 'Ascending'
    Then verify data is sorted by the selected item ascending and case sensitively
    When undo and redo several times
    Then it works correctly
    When save and close the document
    When reopen the document
    Then verify data sort is not lost

  Scenario: Check OOXML support with animation
    Given the apache.org account is available to get sample document
    When open the sample document FFCMS2007FFCSD_Animation_55.pptx from svn in MS PowerPoint 2007
    And play it by main menu or press F5
    Then see the animation effect
    When open it in AOO
    Then it can be opened successfully
    When play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress
