# Csoport: 63
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-339_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-2002_Animation-Extrance-Fly_In_From_Top_Effect.html

Feature: Sort criteria and animation effect compatibility

  Scenario: Sort data with multiple criteria and persistence
    Given Launch application then create a sc document
    When Input some data then click Data->Sort in main menu
    Then Sort dialog pops up
    When Select an item in 'Sort by' list and choose 'Ascending' then click OK
    Then Verify data is sorted by the selected item ascending
    When Undo * Redo for several times
    Then Work correctly
    When Save and close document
    And Re-open document and select the data and click Data->Sort again
    When In Sort dialog, change another item in 'Then by' list and choose 'Descending' and click OK
    Then Verify data is sorted first by the selected item in step3 ascending then sorted by selected item in step7 descending
    When Click Data->Sort
    Then Verify data is sorted first by the selected item in step3 ascending then sorted by selected item in step7 descending then sorted by selected item in step8 descending
    When Undo * Redo
    Then Work correctly
    When Save and close document
    And Reopen document
    Then Verify data sort is not lost

  Scenario: Check OOXML Fly In From Top entrance animation effect
    Given Open the sample document FFCMS2007FFCSD_Animation_Fly0040.pptx from svn in MS PowerPoint 2007, play it by main menu or press F5 and see animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress
