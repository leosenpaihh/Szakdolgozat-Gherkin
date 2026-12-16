# Cluster: 11
# AI: OPENAI
# Tesztesetek száma: 7

Feature: Verify Built-in TOC styles

  Background:
    Given the sample file is available

  Scenario Outline: Verify TOC style matches MS Word 2003
    When I check the TOC in the first page
    Then it should match the TOC in MS Word 2003
    And the jump function should work well
    And after updating the TOC it should remain the same

    Examples:
      | Style                   | Sample File                                                                                     |
      | Fancy                   | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=5            |
      | Modern                  | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=8            |
      | Formal                  | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=6            |
      | From Template           | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=7            |
      | Simple                  | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=9            |
      | Classic                 | None                                                                                           |
      | Distinctive             | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=4            |