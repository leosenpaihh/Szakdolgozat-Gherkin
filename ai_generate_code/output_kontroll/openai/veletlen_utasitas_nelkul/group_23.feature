# Csoport: 23
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1777_Animation-Emphasis-Basic-Font_Color_Effect.html
# Teszt: AOOTest-1822_Animation-Emphasis-Basic-Fill_Color_Effect.html
# Teszt: AOOTest-109_PureText-Emphasis.html
# Teszt: AOOTest-174_PureText-Shadow.html
# Teszt: AOOTest-83_TOC-MarkText-TCField.html
# Teszt: AOOTest-172_PureText-Relief_Effect.html

Feature: Check OOXML support with animation effects in AOO

  Background:
    Given Need apache.org account to get sample document

  Scenario: Font Color Basic Emphasis Animation Effect
    Given Open the sample document FFCMS2007FFCSD_Animation_15.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    And Open it in AOO
    Then It can be opened successfully
    When Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Fill Color Basic Emphasis Animation Effect
    Given Open the sample document FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    And Open it in AOO
    Then It can be opened successfully
    When Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

Feature: Test text emphasis and shadow effects in AOO

  Scenario: Pure text emphasis effect
    Given Open AOO
    When new a text document
    Then new successfully
    And insert some text and set emphasis effect as ACCENT_ABOVE
    Then setting successfully
    And repeat step 2 for 8 times, and set emphasis effect as ACCENT_BELOW, CIRCLE_ABOVE, CIRCLE_BELOW, DISK_ABOVE
    Then setting successfully
    When save to odt, close and reopen to check the emphasis effect
    Then same with setting in step 2 & 3
    When save to doc, close and reopen to check the emphasis effect
    Then same with setting in step 2 & 3
    When close AOO
    Then 

  Scenario: Pure text shadow
    Given open AOO
    When new a writer document
    Then new successfully
    And input some text, and set shadow
    Then setting successfully
    When save to odt, close and reopen to check the shadow setting
    Then same with setting in step 2
    When save to doc, close and reopen to check the shadow setting
    Then same with setting in step 2
    When close AOO
    Then close successfully

Feature: Test Table of Contents (TOC) with TC fields in AOO

  Scenario: Verify TC field in TOC
    Given Download sample file locally
    When Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format
    And Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

Feature: Test pure text relief effect in AOO

  Scenario: Pure text relief effect
    Given open AOO
    When new a writer document
    Then new successfully
    And input some text, and set relief effect
    Then setting successfully
    When save to odt, close and reopen to check the pure text relief effect
    Then same with setting in step 2
    When save to doc, close and reopen to check the pure text relief effect
    Then same with setting in step 2
    When close AOO
    Then close successfully
