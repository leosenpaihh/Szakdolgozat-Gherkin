# Cluster: 195
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Table of Contents Compatibility with MS Word

  Background:
    Given the user has downloaded the sample file locally

  Scenario Outline: Verify TOC consistency after document modifications
    Given the user starts AOO and opens the sample file
    Then the TOC in the first page matches the TOC in MS Word 2003
    When the user saves the document as "<format>"
    And the user closes and reopens the saved "<format>" file in AOO
    Then the TOC in AOO remains consistent with MS Word 2003
    And the user reopens the saved file in MS Word 2003 and the TOC displays correctly

    Examples:
      | format |
      | DOC    |
      | ODT    |

  Scenario: TOC validation after modifying headings
    Given the user starts AOO and opens the sample file
    When new paragraphs are applied with Heading styles
    Then the new headings do not appear in the TOC until update
    And the TOC matches MS Word 2003 behavior

  Scenario: TOC validation after deleting heading content
    Given the user starts AOO and opens the sample file
    When paragraphs with Heading styles are deleted or un-applied
    Then the TOC entries remain until the TOC is updated
    And the TOC matches MS Word 2003 behavior