# Cluster: 11
# AI: DEEPSEEK
# Tesztesetek száma: 7

Feature: TOC Settings Built-in Format Verification

  Scenario Outline: Verify built-in TOC style matches MS Word 2003
    Given a document with a Table of Contents using the "<style>" built-in format
    When I open the document in AOO
    Then the TOC on the first page should look the same as in MS Word 2003
    And Ctrl+Click on a TOC entry should jump to the corresponding main content
    When I update the TOC
    Then the TOC after update should be the same as before update

    Examples:
      | style         |
      | Fancy         |
      | Modern        |
      | Formal        |
      | From Template |
      | Simple        |
      | Classic       |
      | Distinctive   |