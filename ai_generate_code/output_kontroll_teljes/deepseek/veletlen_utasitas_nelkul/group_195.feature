# Csoport: 195
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-341_Sort_Options_Copy_sort_results_to.html
# Teszt: AOOTest-178_PureText-Bold,Italic.html

Feature: AOOTest-341 Sort Options Copy sort results to

Background:
  Given the application is launched and a sc document is created

Scenario: Verify sort functionality with undo, redo, named range, and save/reopen
  When input some data
  Then the Sort dialog pops up
  When select an item in 'Sort by' list and choose 'Ascending'
  Then verify data is sorted by the selected item ascending and case sensitively
  When undo and redo for several times
  Then it works correctly
  When move focus to another sheet then select a cell range
  Then a named range is created
  When set focus to the original data
  When select an item in 'Sort by' list and choose 'Ascending'
  Then verify data is sorted by the selected item ascending and case sensitively
  When undo and redo for several times
  Then it works correctly
  When save and close document
  When reopen document
  Then verify data sort is not lost

Feature: AOOTest-178 PureText Bold Italic
  Check OOXML (MS PowerPoint) support with feature Grow with Color Basic Emphasis Animation Effect in AOO

Scenario: Verify Grow with Color Basic Emphasis Animation Effect support
  Given the sample document FFCMS2007FFCSD_Animation_55.pptx from svn is available
  When open the sample document in MS PowerPoint 2007 and play it by main menu or press F5
  Then the animation effect is observed
  When open it in AOO
  Then it can be opened successfully
  When play it by main menu or press F5
  Then it displays the same between MS PowerPoint and AOO Impress
