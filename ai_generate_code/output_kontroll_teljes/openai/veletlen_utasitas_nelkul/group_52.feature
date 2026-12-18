# Csoport: 52
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-2013_Form_CheckBoxFormField.html
# Teszt: AOOTest-1937_Animation-Extrance-Blinds_Horizontal_Direction_Effect.html
# Teszt: AOOTest-76_TOCSettings-MaxOutlineLevels.html

Feature: OOXML Support Verification

  Background:
    Given Need apache.org account to get sample document

  Scenario: Check OOXML(MS Word) support with feature Form(CheckBoxFormField) in AOO
    Given Open the sample document FFCMS2007FFCSW_Comments_Macro.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the comments for macro in step 1 and step 2, to see display and usage in step 2 is the same with display in step 1
    Then It displays and acts same between MS Word and AOO Writer

  Scenario: Check OOXML(MS PowerPoint) support with feature Blinds Horizontal Direction Effect Extrance Animation Effect in AOO
    Given Open the sample document FFCMS2007FFCSD_Animation_Blinds0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    And Open it in AOO
    Then It can be opened successfully
    When Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Verify TOC with max outline levels can be loaded, exported to DOC and exported to ODT
    Given Download sample file locally
    When Start AOO and open sample file
    Then Sample file was opened successfully
    And Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format
    And Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003
