# Cluster: 38
# AI: OPENAI
# Tesztesetek száma: 7

Feature: OOXML Animation Effects Support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML(MS PowerPoint) support with feature <Effect> Extrance Animation Effect in AOO
    When I open the sample document <Document> in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

    Examples:
      | Effect                                        | Document                                            |
      | Checkerboard Down Direction Effect            | FFCMS2007FFCSD_Animation_Checkerboard0020.pptx   |
      | Float in Float Up Direction Effect            | FFCMS2007FFCSD_Animation_Ascend0010.pptx          |
      | Float In Float Down Direction Effect          | FFCMS2007FFCSD_Animation_Descend0010.pptx         |
      | Crawl From Top Direction Effect               | FFFCMS2007FFCSD_Animation_Crawl0040.pptx          |
      | Blinds Horizontal Direction Effect             | FFCMS2007FFCSD_Animation_Blinds0010.pptx          |
      | Crawl From Bottom Direction Effect             | FFCMS2007FFCSD_Animation_Crawl0010.pptx           |
      | Blinds Vertical Direction Effect               | FFCMS2007FFCSD_Animation_Blinds0020.pptx          |