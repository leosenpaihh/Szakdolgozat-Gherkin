# Csoport: 65
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1959_Animation-Extrance-Color_Typewriter_Effect.html
# Teszt: AOOTest-345_Sort_Options_Include_formats.html
# Teszt: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html

Feature: OpenOffice Test Cases

Scenario: AOOTest-1959_Animation-Extrance-Color_Typewriter_Effect
  Given I have an apache.org account
  When I open the sample document FFCMS2007FFCSD_Animation_ColorTypewriter0010.pptx in MS PowerPoint 2007
  And I play the animation
  And I open the document in AOO
  Then it should be opened successfully
  And playing it in AOO should display the same effect as in MS PowerPoint

Scenario: AOOTest-345_Sort_Options_Include_formats
  Given I launch the application and create a spreadsheet document
  When I input data with different currency settings
  And I select Units in Sort by list and choose Ascending
  Then the data is sorted by the selected item ascending including its format
  When I perform multiple Undo and Redo operations
  Then they work correctly
  When I copy the original data to another sheet
  And I select Units in Sort first by list and choose Ascending
  Then the data is sorted by the selected item ascending without its format
  When I perform multiple Undo and Redo operations
  Then they work correctly
  When I save and close the document
  And I reopen the document
  Then the data sort is not lost

Scenario: AOOTest-66_TOCSettings-BuiltInFormat-Modern
  Given a sample document with a TOC
  When I check the TOC in the first page and compare it with the MS Word 2003 reference
  Then the TOC in AOO is same with that in MS Word 2003
  And the jump function works where Ctrl+Click on TOC entry jumps to corresponding main content
  When I update the TOC
  Then the TOC after update is the same as before update
