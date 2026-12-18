# Csoport: 65
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1959_Animation-Extrance-Color_Typewriter_Effect.html
# Teszt: AOOTest-345_Sort_Options_Include_formats.html
# Teszt: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html

Feature: OOXML Support and Document Management

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Verify Color Typewriter Effect Extrance Animation in AOO
    Given I open the sample document "FFCMS2007FFCSD_Animation_ColorTypewriter0010.pptx" from svn
    When I play the document in MS PowerPoint 2007
    Then I should see the animation effect
    When I open the document in AOO
    Then it should be opened successfully
    When I play the document in AOO
    Then it should display the same between MS PowerPoint and AOO Impress

  Scenario: Test Sort Options Include Formats
    Given I launch the application and create a spreadsheet document
    When I input some data including different currency formats
    Then the sort dialog should pop up
    When I select "Units" in the 'Sort by' list and choose 'Ascending'
    Then the data should be sorted by the selected item ascending and include its format
    When I undo and redo several times
    Then it should work correctly
    When I copy the original data to another sheet
    When I select "Units" in the 'Sort first by' list and choose 'Ascending'
    Then the data should be sorted by the selected item ascending and without its format
    When I undo and redo several times
    Then it should work correctly
    When I save and close the document
    When I reopen the document
    Then the data sort should not be lost

  Scenario: Verify Built-in TOC Styles are Consistent with MS Word 2003
    Given I have a sample file with built-in TOC styles
    When I check the TOC on the first page and compare it with the one in MS Word 2003
    Then the TOC in AOO should be the same as that in MS Word 2003
    And the jump function should work well 
    When I update the TOC
    Then the TOC after update should be the same as before the update
