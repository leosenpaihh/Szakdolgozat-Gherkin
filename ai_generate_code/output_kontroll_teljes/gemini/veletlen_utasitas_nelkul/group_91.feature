# Csoport: 91
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1966_Footnotes_Endnotes_graphic.html
# Teszt: AOOTest-80_TOCSettings-DeleteContent.html
# Teszt: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
# Teszt: AOOTest-1788_Animation-Emphasis-Basic-Color_Wave_Effect.html

Feature: Footnotes and Endnotes OOXML Support

Scenario: AOOTest-1966 Verify OOXML Footnotes and Endnotes support
  Given I have an apache.org account
  When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
  And I open the document in AOO
  Then the document is opened successfully
  And the bookmark as cross reference displays the same in AOO Writer as it does in MS Word 2007

Feature: TOC Settings and Content Deletion
  Background:
    Given I download the sample file locally

  Scenario: AOOTest-80 Verify TOC behavior after deleting content
    When I start AOO and open the sample file
    Then the sample file is opened successfully
    And the TOC in AOO matches the TOC in MS Word 2003
    When I save the file as DOC format
    Then the save is successful
    When I close and reopen the new DOC file in AOO
    Then the TOC result is the same as the original
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays correctly as in the original file
    When I open the original sample file in AOO writer
    And I save it as ODT format
    And I close and reopen the new ODT file in AOO
    Then the TOC in AOO matches the TOC in MS Word 2003

Feature: Data Subtotals Auto-refresh
  Scenario: AOOTest-373 Verify subtotal results refresh automatically
    Given I launch the application
    And I create a new spreadsheet document
    And I insert data for Subtotals
    When I select the cell range for subtotals
    And I click Data Subtotals
    Then the Subtotal dialog appears with the current tab page as 1st Group
    And the Group by combo box uses the first column label as default
    When I select a column label in the Group by box
    And I select a check box in the Calculate subtotals for box
    And I select a function in the Use function box
    And I click OK
    Then the subtotal result is displayed in hierarchy
    When I modify the source data
    Then the subtotal results are refreshed automatically and correctly

Feature: Animation Emphasis Color Wave Effect
  Scenario: AOOTest-1788 Verify OOXML Color Wave Basic Emphasis Animation in AOO
    Given I have an apache.org account
    When I open the sample document FFCMS2007FFCSD_Animation_50.pptx in MS PowerPoint 2007
    And I play the animation effect
    And I open the document in AOO
    Then it is opened successfully
    When I play the animation in AOO Impress
    Then it displays the same effect as in MS PowerPoint
