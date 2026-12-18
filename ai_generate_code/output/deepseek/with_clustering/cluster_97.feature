# Cluster: 97
# AI: DEEPSEEK
# Tesztesetek száma: 6

Feature: TOC Settings Compatibility

  Background:
    Given a sample file is downloaded locally

  Scenario Outline: Verify TOC can be loaded, exported to DOC, and exported to ODT
    Given AOO is started and the sample file "<sampleFile>" is opened
    Then the sample file is opened successfully
    When the TOC on the first page is checked and compared with that in "<referenceApp>"
    Then the TOC in AOO is the same as that in "<referenceApp>"
    When the file is saved as DOC format
    Then the file is saved successfully
    When the newly saved DOC file is closed and reopened in AOO
    Then the TOC in AOO is the same as that in "<referenceApp>"
    When the newly saved DOC file is reopened in "<referenceApp>"
    Then the TOC displays well and is the same as the original doc file in "<referenceApp>"
    When the original sample file is opened in AOO Writer
    Then the sample file is opened successfully
    When the file is saved as ODT format, closed, and reopened in AOO
    Then the TOC in AOO is the same as that in "<referenceApp>"

    Examples:
      | sampleFile | referenceApp |
      | AOOTest-76_TOCSettings-MaxOutlineLevels.html | MS Word 2003 |
      | AOOTest-73_TOCSettings-TOCCrossPage.html | MS Word 2003 |
      | AOOTest-74_TOCSettings-TOCCrossColumn.html | MS Word 2003 |
      | AOOTest-75_TOCSettings-OneTOCEntry.html | MS Word 2003 |
      | AOOTest-181_TOC-Compatibility-MS2010.html | MS Word 2010 |
      | AOOTest-182_TOC-Compatibility-OldOpenOffice.html | MS Word 2003 |