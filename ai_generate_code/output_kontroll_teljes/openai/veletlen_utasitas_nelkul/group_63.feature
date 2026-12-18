# Csoport: 63
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-339_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-2002_Animation-Extrance-Fly_In_From_Top_Effect.html

Feature: Sort Criteria and Animation Effect Testing

Background: 
  Given the application is launched
  And a sc document is created

Scenario: Sorting data by multiple criteria
  When input some data 
  And click Data-)Sort in main menu
  Then the sort dialog pops up
  When select an item in 'Sort by' list and choose 'Ascending' then click OK
  Then verify data is sorted by the selected item ascending
  When undo and redo for several times
  Then it works correctly
  When save and close the document
  When re-open the document and select the data and click Data-)Sort again
  Then 
  When in Sort dialog, change another item in 'Then by' list and choose 'Descending' and click OK
  Then verify data is sorted first by the selected item ascending then sorted by selected item in step 7 descending
  When click Data-)Sort
  Then verify data is sorted first by the selected item in step 3 ascending then sorted by selected item in step 7 descending then sorted by selected item in step 8 descending
  When undo and redo
  Then it works correctly
  When save and close the document
  When reopen the document
  Then verify data sort is not lost

Scenario: Check OOXML support with Fly In From Top Effect
  Given the sample document is available
  When open the sample document FFCMS2007FFCSD_Animation_Fly0040.pptx in MS PowerPoint 2007
  And play it by main menu or press F5
  Then see the animation effect
  When open it in AOO
  Then it can be opened successfully
  When play it by main menu or press F5
  Then it displays the same between MS PowerPoint and AOO Impress
