# Csoport: 9
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF_2.html
# Teszt: AOOTest-795_AutoText_-_Auto_Text_button_context_menu.html
# Teszt: AOOTest-252_Graphic_bullet-Export-Option-Alignment-Baseline.html
# Teszt: AOOTest-175_PureText-Font_Size.html
# Teszt: AOOTest-340_Sort_Options_Case_sensitive.html
# Teszt: AOOTest-1847_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Tiny_Amount_Effect.html
# Teszt: AOOTest-1935_Animation-Extrance-Appear_Effect.html
# Teszt: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html

Feature: Excel wildcard COUNTIF support
  Scenario: Verify Excel wildcard COUNTIF functionality
    Given I launch the application
    When I open the Excel sample file 'wildcard_countif.xls' with AOO
    Then formulas with wildcards '*', '?', and '~' should work as expected
    And I edit and save as an Excel file then open it in Excel
    And I open this Excel file in AOO and save as an ODS file then load it in Symphony
    Then the ODS format should not be supported for now
    And I open this ODS file in AOO and save as an Excel file again then load it in Excel
    Then the file should be saved successfully and have no changes

Feature: Auto Text button context menu
  Scenario: Verify basic function of Auto Text
    Given I create a new SW document
    When I select menu Edit, Auto Text
    Then the Auto Text dialog pops up
    When I select a Category in the list and click the Auto Text button
    Then the context menu should be displayed
    When I select an Auto Text entry in the list and click the Auto Text button
    Then the context menu should be displayed
    And the context menu should be correct when switching between Category and Auto Text entry

Feature: Graphic bullet export alignment and baseline
  Scenario: Export AOO text document with graphic bullets to MS Word 2003
    Given I create a new writer document with several paragraphs
    And I apply bullets and promote them to at least 4 levels
    When I change default bullets to different graphic bullets using right-click Numbering/Bullets
    Then different graphic bullets should be correctly applied to paragraphs
    When I insert a new paragraph between two paragraphs with level 2 graphic bullets
    Then a bullet should be added automatically
    When I modify level 3 and delete level 4 graphic bullets
    Then the modifications should be successful
    When I promote level 2 and demote level 4 graphic bullets
    Then the bullet levels should be correctly swapped
    And undo and redo operations should work correctly
    When I save to .odt, reload, and save to .doc
    Then the graphic bullets should display well in both formats
    When I reopen with MS Word 2003
    Then all graphic bullets should display well

Feature: Pure text font size
  Background:
    Given I open AOO

  Scenario: Test setting and saving font size
    When I create a new writer document
    And I input text and set the font size
    Then the setting should be successful
    When I save to odt, close, and reopen
    Then the font size should be the same as set
    When I save to doc, close, and reopen
    Then the font size should be the same as set
    And I close AOO

Feature: Sort options case sensitive
  Scenario: Verify case sensitive sorting
    Given I launch the application and create a sc document
    When I input words with upper and lower case letters in a column
    And I open the Sort dialog
    And I select an item in Sort by and choose Ascending
    Then data is sorted by the selected item ascending and case sensitively
    And undo and redo should work correctly
    When I save, close, and reopen the document
    Then data sort should not be lost

Feature: Animation emphasis Grow/Shrink
  Scenario: Check OOXML support for Grow/Shrink animation
    Given I open the sample document FFCMS2007FFCSD_Animation_GrowShrink0120.pptx in MS PowerPoint 2007
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu
    Then it should display the same as in MS PowerPoint

Feature: Animation entrance appear effect
  Scenario: Check OOXML support for Appear animation
    Given I open the sample document FFCMS2007FFCSD_Animation_Appear0010.pptx in MS PowerPoint 2007
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu
    Then it should display the same as in MS PowerPoint

Feature: 1M Rows Sort Criteria Sort third by
  Scenario: Verify sorting criteria and third level sort
    Given I launch the application and create a sc document
    When I input data and click Data, Sort
    Then the Sort dialog pops up
    When I select an item in Sort by and choose Ascending
    Then data is sorted by the selected item ascending
    And undo and redo should work correctly
    When I save and close the document
    And I reopen and click Data, Sort again
    And I change an item in Then by to Descending
    Then data is sorted first by the first item ascending and then by the second item descending
    When I click Data, Sort again
    Then data is sorted by the first item ascending, the second descending, and the third descending
    And undo and redo should work correctly
    And I save, close, and reopen the document
    Then data sort should not be lost
