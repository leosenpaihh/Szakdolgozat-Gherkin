# Cluster: 38
# AI: GEMINI
# Tesztesetek száma: 7

Feature: OOXML PowerPoint entrance animation support in AOO Impress

  Scenario Outline: Verify entrance animation effects in AOO Impress
    Given I have an Apache account to access the test data repository
    When I open the sample document "<filename>" in AOO Impress
    Then the document should open successfully
    And playing the slideshow in AOO Impress should display the same animation effect as seen in MS PowerPoint 2007

    Examples:
      | filename                                |
      | FFCMS2007FFCSD_Animation_Checkerboard0020.pptx |
      | FFCMS2007FFCSD_Animation_Ascend0010.pptx       |
      | FFCMS2007FFCSD_Animation_Descend0010.pptx      |
      | FFFCMS2007FFCSD_Animation_Crawl0040.pptx       |
      | FFCMS2007FFCSD_Animation_Blinds0010.pptx       |
      | FFCMS2007FFCSD_Animation_Crawl0010.pptx        |
      | FFCMS2007FFCSD_Animation_Blinds0020.pptx       |