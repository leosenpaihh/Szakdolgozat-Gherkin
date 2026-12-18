# Csoport: 144
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-74_TOCSettings-TOCCrossColumn.html
# Teszt: AOOTest-1832_Column_with_table.html
# Teszt: AOOTest-107_PureText-Character_Color.html

Feature: TOC cross column can be loaded, exported to DOC and exported to ODT
  Scenario: Verify TOC cross column can be loaded, exported to DOC and exported to ODT
    Given Download sample file locally.
    When Start AOO and open sample file
    Then Sample file was opened successfully.
    When Check the TOC in first page, and compare it with that in MS Word 2003.
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully.
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003.
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer,
    Then Sample file was opened successfully.
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO.
    Then TOC in AOO is same as that in MS Word 2003

Feature: Check OOXML(MS Word) support with feature Underline style, in AOO
  Scenario: Check OOXML(MS Word) support with feature Underline style, in AOO
    Given Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg)
    When Open it in AOO
    Then It can be opened successfully
    When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

Feature: test set text character color, save to odt,close and reopen to check the character color, save to doc,close and reopen to check the character color
  Scenario: test set text character color
    Given Open AOO
    When new a writer document
    Then new successfuly
    When insert some text and set character color
    Then setting successfully
    When save to odt,close and reopen to check the character color
    Then same with step2
    When save to doc,close and reopen to check the character color
    Then same with step 2
    When close AOO
    Then close successfully
