# Csoport: 91
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1966_Footnotes_Endnotes_graphic.html
# Teszt: AOOTest-80_TOCSettings-DeleteContent.html
# Teszt: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
# Teszt: AOOTest-1788_Animation-Emphasis-Basic-Color_Wave_Effect.html

Feature: OOXML Support in AOO

  Background: 
    Given Need apache.org account to get sample document

  Scenario: Footnotes and Endnotes graphic support
    Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the bookmark as cross reference in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

  Scenario: TOC settings after content deletion
    Given Download sample file locally
    When Start AOO and open sample file 
    Then Sample file was opened successfully
    And Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    And Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    And Save it as ODT format
    And Close and reopen the new saved ODT file in AOO
    Then - TOC in AOO is same as that in MS Word 2003

  Scenario: Data subtotals refresh
    Given Launch application
    And Create a new spreadsheet document
    And Insert some data for Subtotals
    When Select the cell range that you want to calculate subtotals for
    Then The contents in the first row will be regarded as column labels
    When Click 'Data-) Subtotals'
    Then The 'Subtotal' dialog appears. The current tab page is '1st Group'. The combo box 'Group by' use the first column label as its default value
    When In the 'Group by' combo box select a column label which will be used to group the data
    And In the 'Calculate subtotals for' box, select a check box of the column labels which contains numbers that you want to subtotal
    And In the 'Use function' box, select a function
    When Click 'OK' button
    Then The subtotal result is displayed in hierarchy according to the 1st group option specified
    When Modify the source data, and check the results of subtotals
    Then The results will be refreshed automatically. They are correct

  Scenario: Animation Emphasis Color Wave Effect support
    Given Open the sample document FFCMS2007FFCSD_Animation_50.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect 
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress
