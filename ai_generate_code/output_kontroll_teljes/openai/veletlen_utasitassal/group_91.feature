# Csoport: 91
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1966_Footnotes_Endnotes_graphic.html
# Teszt: AOOTest-80_TOCSettings-DeleteContent.html
# Teszt: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
# Teszt: AOOTest-1788_Animation-Emphasis-Basic-Color_Wave_Effect.html

Feature: Check OOXML Support in AOO

  Background: 
    Given the user has an apache.org account to access sample documents

  Scenario Outline: Verify footnotes, endnotes, and animation effects in AOO
    When I open the sample document "<sample_document>" in "<application>"
    Then it can be opened successfully
    When I check the "<feature>" in "<application>" 
    Then it displays the same between "<application>" and "AOO"

    Examples:
      | sample_document                                              | application         | feature                                     |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx              | MS Word 2007       | bookmarks as cross reference                |
      | FFCMS2007FFCSD_Animation_50.pptx                            | MS PowerPoint 2007 | Color Wave Basic Emphasis Animation Effect  |

  Scenario: Ensure TOC consistency after editing in AOO
    Given I have downloaded the sample file locally
    When I start AOO and open the sample file
    Then the sample file was opened successfully
    And I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then save as successfully
    When I close the new saved DOC file and repeat the previous steps for the new saved DOC file in AOO
    Then same result as corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well, same as the original doc file in MS Word 2003
    When I open the original sample file in AOO writer
    Then the sample file was opened successfully
    When I save it as ODT format, close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

  Scenario: Refreshing subtotals automatically in AOO
    When I launch the application
    And I create a new spreadsheet document
    And I insert the following data for subtotals:
      | Level | Code | No | Team Name |
      | 20    | BS   | 4  | B Elle    |
      | 20    | BS   | 6  | C Sweet   |
      | 20    | BS   | 2  | A Chcomic |
      | 30    | CS   | 5  | A Ally    |
      | 10    | MS   | 1  | A Joker   |
      | 10    | MS   | 3  | B Kevin   |
    When I select the cell range that I want to calculate subtotals for 
    And I click 'Data -> Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select a column label to group the data
    And I select a checkbox for the column labels with numbers
    And I select a function in the 'Use function' box
    When I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When I modify the source data
    Then the results of subtotals will be refreshed automatically and they are correct
