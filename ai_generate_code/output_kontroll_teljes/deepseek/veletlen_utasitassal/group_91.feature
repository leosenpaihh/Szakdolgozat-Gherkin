# Csoport: 91
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1966_Footnotes_Endnotes_graphic.html
# Teszt: AOOTest-80_TOCSettings-DeleteContent.html
# Teszt: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
# Teszt: AOOTest-1788_Animation-Emphasis-Basic-Color_Wave_Effect.html

Feature: OOXML and document interoperability in AOO

  Scenario: Check OOXML support for Footnotes and Endnotes graphic in AOO
    Given an apache.org account is available to get the sample document
    When the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
    And it is opened in AOO
    Then it can be opened successfully
    And the bookmark as cross reference displays the same between MS Word and AOO Writer

  Scenario: TOC settings and content deletion handling
    Given the sample file is downloaded locally
    When AOO is started and the sample file is opened
    Then the sample file is opened successfully
    And the TOC on the first page is the same as that in MS Word 2003
    When it is saved as DOC format
    Then it is saved successfully
    When the new saved DOC file is closed and reopened in AOO
    Then the same result as the corresponding steps is shown
    When the new saved DOC file is reopened in MS Word 2003
    Then the TOC displays well, same as the original doc file in MS Word 2003
    When the original sample file is opened in AOO Writer
    Then the sample file is opened successfully
    When it is saved as ODT format, closed, and reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

  Scenario: Subtotals result can be refreshed automatically
    Given the application is launched
    And a new spreadsheet document is created
    And data is inserted for Subtotals with columns Level, Code No., Team Name, and BS 20 4 B Elle, BS 20 6 C Sweet, BS 20 2 A Chcomic, CS 30 5 A Ally, MS 10 1 A Joker, MS 10 3 B Kevin
    When the cell range to calculate subtotals for is selected, with the contents in the first row regarded as column labels
    And 'Data - Subtotals' is clicked
    Then the 'Subtotal' dialog appears with the current tab page '1st Group' and the 'Group by' combo box using the first column label as its default value
    When a column label is selected in the 'Group by' combo box
    And a check box of the column labels containing numbers to subtotal is selected in the 'Calculate subtotals for' box
    And a function is selected in the 'Use function' box
    And 'OK' is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When the source data is modified
    Then the results of subtotals are refreshed automatically and are correct

  Scenario: Check OOXML support for Color Wave Basic Emphasis Animation Effect in AOO
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSD_Animation_50.pptx is opened in MS PowerPoint 2007
    And it is played by main menu or F5 to see the animation effect
    And it is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress
