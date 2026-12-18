# Cluster: 189
# AI: DEEPSEEK
# Tesztesetek száma: 7

Feature: OOXML Emphasis Animation Effects Support in AOO

  Scenario Outline: Verify OOXML Emphasis Animation Effect support in AOO Impress
    Given the sample document "<document>" from svn is opened in MS PowerPoint 2007
    And the animation effect is played by main menu or pressing F5 in MS PowerPoint 2007
    When the sample document "<document>" is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5, it displays the same between MS PowerPoint and AOO Impress

    Examples:
      | document |
      | FFCMS2007FFCSD_Animation_VerticalGrow0010.pptx |
      | FFCMS2007FFCSD_Animation_GrowShrink0140.pptx |
      | FFCMS2007FFCSD_Animation_GrowShrink0130.pptx |
      | FFCMS2007FFCSD_Animation_GrowShrink0120.pptx |
      | FFCMS2007FFCSD_Animation_GrowShrink0110.pptx |
      | FFCMS2007FFCSD_Animation_GrowShrink0010.pptx |
      | FFCMS2007FFCSD_Animation_GrowShrink0150.pptx |