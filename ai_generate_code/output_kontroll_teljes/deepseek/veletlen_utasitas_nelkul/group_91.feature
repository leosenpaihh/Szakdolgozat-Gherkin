# Csoport: 91
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1966_Footnotes_Endnotes_graphic.html
# Teszt: AOOTest-80_TOCSettings-DeleteContent.html
# Teszt: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
# Teszt: AOOTest-1788_Animation-Emphasis-Basic-Color_Wave_Effect.html

Feature: Footnote and endnote graphic support in OOXML documents

  Scenario: Check OOXML MS Word support with Footnotes and Endnotes graphic in AOO
    Given an apache.org account is available to get the sample document
    When the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened from svn in MS Word 2007
    And the sample document is opened in AOO
    Then it can be opened successfully
    When the bookmark as cross reference in step 1 and step 2 is checked
    Then it displays the same between MS Word and AOO Writer

Feature: TOC settings delete content behavior

  Scenario: TOC entries with deleted content still exist until TOC is updated
    Given the sample file is downloaded locally
    When AOO is started and the sample file is opened
    Then the sample file was opened successfully
    When the TOC in the first page is checked and compared with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When it is saved as DOC format
    Then save as successfully
    When the new saved DOC file is closed and steps 1 and 2 are repeated for the new saved DOC file in AOO
    Then the same result as corresponding steps
    When the new saved DOC file is reopened in MS Word 2003
    Then the TOC display well and is the same as the original doc file in MS Word 2003
    When the original sample file is opened in AOO writer
    Then the sample file was opened successfully
    When it is saved as ODT format and the new saved ODT file is closed and reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

Feature: Data subtotals result can be refreshed automatically

  Scenario: Subtotals results refresh automatically after source data modification
    Given the application is launched
    And a new spreadsheet document is created
    And data for subtotals is inserted as a reference
    When the cell range that you want to calculate subtotals for is selected with the contents in the first row regarded as column labels
    And Data -> Subtotals is clicked
    Then the Subtotal dialog appears with the current tab page as 1st Group and the Group by combo box using the first column label as its default value
    When a column label is selected in the Group by combo box to group the data
    And a check box of the column labels containing numbers to subtotal is selected in the Calculate subtotals for box
    And a function is selected in the Use function box
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When the source data is modified and the results of subtotals are checked
    Then the results will be refreshed automatically and they are correct

Feature: Animation emphasis basic color wave effect support in OOXML presentations

  Scenario: Check OOXML MS PowerPoint support with Color Wave Basic Emphasis Animation Effect in AOO
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSD_Animation_50.pptx is opened from svn in MS PowerPoint 2007 and played by main menu or F5 and animation effect is seen
    And it is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress
