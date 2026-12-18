# Csoport: 57
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-73_TOCSettings-TOCCrossPage.html
# Teszt: AOOTest-1811_Font_style.html
# Teszt: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal_00069.html

Feature: TOC Cross Page Functionality  
  Background:  
    Given Download sample file locally  

  Scenario: Verify TOC cross page can be loaded, exported to DOC and exported to ODT  
    Given Start AOO and open sample file  
    Then Sample file was opened successfully  
    When Check the TOC in first page, and compare it with that in MS Word 2003  
    Then TOC in AOO is same as that in MS Word 2003  
    When Save it as DOC format  
    Then Save as successfully  
    When Close the the new saved DOC file  
    And repeat step 1, 2 for the new saved DOC file in AOO  
    Then Same result as corresponding steps  
    When Reopen the new saved DOC file in MS Word 2003  
    Then TOC display well, same as original doc file in MS Word 2003  
    When Open original sample file in AOO writer  
    Then Sample file was opened successfully  
    When Save it as ODT format  
    And Close and reopen the new saved ODT file in AOO  
    Then TOC in AOO is same as that in MS Word 2003  

Feature: OOXML Font Style Support  
  Background:  
    Given Need apache.org account to get sample document  

  Scenario: Check OOXML(MS Word) support with feature Font style, in AOO  
    When Open the sample document FFCMS2007FFCSW_CharacterStyle_FontStyle0000.docx in MS Word 2007  
    Then It can be opened successfully  
    When Open it in AOO  
    Then It can be opened successfully  
    When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1  
    Then It displays same between MS Word and AOO Writer  

Feature: Data Validity Criteria for Whole Numbers  
  Background:  
    Given no specific initial context  

  Scenario: Validate Input for Whole Numbers  
    When New a sc, select a cell range and click menu 'Data -) Validity', select Criteria tab  
    Then Validity dialog is closed  
    When select 'Whole Numbers' from 'Allow'  
    When select 'Error Alert' tab, check 'Show error message when invalid values are entered', input some messages in 'Error message', click ok  
    Then Validity dialog is closed  
    When Input 99 in the range, press 'Enter'  
    Then No message dialog  
    When Input 100 in the range, press 'Enter'  
    Then No message dialog  
    When Input 101 in the range, press 'Enter'  
    Then A stop message dialog appears  
    When Press 'Enter'  
    Then The number you input in step 6 is not accepted  
    When Input 45.5 in the range, press 'Enter'  
    Then A stop message dialog appears  
    When Press 'Enter'  
    Then The number you input in step 8 is not accepted  
    When Input letters in the range, press 'Enter'  
    Then A stop message dialog appears  
    When Press 'Enter'  
    Then The letters you input in step 10 is not accepted  
    And Manual  
    And Importance:
