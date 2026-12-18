# Csoport: 91
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1966_Footnotes_Endnotes_graphic.html
# Teszt: AOOTest-80_TOCSettings-DeleteContent.html
# Teszt: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
# Teszt: AOOTest-1788_Animation-Emphasis-Basic-Color_Wave_Effect.html

Feature: OOXML and AOO functionality testing

  Scenario: Footnotes and Endnotes graphic support in AOO
    Given an apache.org account to access test documents
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    And I open the same document in AOO
    Then the bookmark cross reference display is the same between MS Word and AOO Writer

  Scenario: TOC settings after content deletion
    Given a local sample file
    When I open the sample file in AOO
    Then the TOC in AOO matches the TOC in MS Word 2003
    When I save the file as DOC format
    And I close and reopen the new DOC file in AOO
    Then the results are the same as the original document
    When I reopen the new DOC file in MS Word 2003
    Then the TOC displays correctly as the original document
    When I open the original sample file in AOO writer
    And I save it as ODT format
    And I close and reopen the new ODT file in AOO
    Then the TOC in AOO matches the TOC in MS Word 2003

  Scenario Outline: Refreshing Subtotals automatically
    Given I have launched the spreadsheet application and created a new document
    And I have inserted the data: "<Level>" "<Code>" "<No>" "<TeamName>"
    When I select the cell range for subtotals
    And I click Data subtotal
    And I select the group by column "<GroupColumn>"
    And I select the column to calculate subtotals for "<CalculateColumn>"
    And I select the function "<Function>"
    And I click OK
    Then the subtotal result is displayed in hierarchy
    When I modify the source data
    Then the subtotal results are refreshed automatically and are correct

    Examples:
      | Level | Code | No | TeamName | GroupColumn | CalculateColumn | Function |
      | BS    | 20   | 4  | B Elle   | Level       | No              | Sum      |

  Scenario: Color Wave Basic Emphasis Animation Effect support in AOO
    Given an apache.org account to access test documents
    When I open the sample document FFCMS2007FFCSD_Animation_50.pptx in MS PowerPoint 2007
    And I play the animation effect
    And I open it in AOO
    And I play the animation in AOO
    Then the animation effect displays the same between MS PowerPoint and AOO Impress
