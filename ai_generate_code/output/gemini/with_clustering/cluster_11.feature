# Cluster: 11
# AI: GEMINI
# Tesztesetek száma: 7

Feature: Verify Built-in Table of Contents (TOC) styles compatibility

  Scenario Outline: Verify Built-in TOC styles match MS Word 2003
    Given I have a document with "<style>" TOC style
    And the sample file is loaded from "<url>"
    When I check the TOC in the first page
    Then the TOC should look the same as the MS Word 2003 reference
    And Ctrl+Click on a TOC entry should navigate to the corresponding content
    When I update the TOC
    Then the TOC format should remain the same as before the update

    Examples:
      | style        | url                                                                                      |
      | Fancy        | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=5        |
      | Modern       | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=8        |
      | Formal       | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=6        |
      | FromTemplate | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=7        |
      | Simple       | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=9        |
      | Classic      |                                                                                          |
      | Distinctive  | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=4        |