# Cluster: 5
# AI: GEMINI
# Tesztesetek száma: 4

Feature: Table of Contents Compatibility

  Background:
    Given the user has downloaded the required sample files locally

  Scenario Outline: Verify TOC consistency between AOO and MS Word 2003
    Given the AOO application is started
    When the user opens the "<SampleFile>" sample file
    Then the TOC in the first page should match the TOC in MS Word 2003
    When the user saves the file as DOC format
    And closes the saved DOC file
    And reopens the saved DOC file in AOO
    Then the TOC should match the original TOC
    When the user opens the saved DOC file in MS Word 2003
    Then the TOC should display correctly as in the original file
    When the user opens the original sample file in AOO writer
    And saves it as ODT format
    And closes and reopens the new ODT file in AOO
    Then the TOC in AOO should be the same as in MS Word 2003

    Examples:
      | SampleFile                               |
      | AOOTest-83_TOC-MarkText-TCField          |
      | AOOTest-81_TOCSettings-CustomTOCStyle    |
      | AOOTest-84_TOC-MarkText-OutlineLevel     |
      | AOOTest-85_TOC-MarkText-HeadingStyles    |