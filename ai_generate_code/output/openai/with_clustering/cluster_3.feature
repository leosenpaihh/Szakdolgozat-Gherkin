# Cluster: 3
# AI: OPENAI
# Tesztesetek száma: 6

Feature: OOXML MS PowerPoint Support for Animation Effects

  Background:
    Given I have an apache.org account to access the sample documents

  Scenario Outline: Check OOXML MS PowerPoint support for different animation effects
    When I open the sample document "<document>" in MS PowerPoint 2007
    And I play the presentation by the main menu (or press F5)
    Then I should see the animation effect as per "<video>"
    When I open the same document in AOO
    Then it can be opened successfully
    When I play the presentation in AOO by the main menu (or press F5)
    Then it displays the same animation between MS PowerPoint and AOO Impress

  Examples:
    | document                                                                      | video                                                       |
    | FFCMS2007FFCSD_Animation_Transparency0030.pptx                               | FFCMS2007FFCSD_Animation_Transparency0030.avi            |
    | FFCMS2007FFCSD_Animation_Transparency0040.pptx                               | FFCMS2007FFCSD_Animation_Transparency0040.avi            |
    | FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx                              | FFCMS2007FFCSD_Animation_StyleEmphasis0010.avi           |
    | FFCMS2007FFCSD_Animation_Transparency0020.pptx                               | FFCMS2007FFCSD_Animation_Transparency0020.avi            |
    | FFCMS2007FFCSD_Animation_Transparency0010.pptx                               | FFCMS2007FFCSD_Animation_Transparency0010.avi            |
    | FFCMS2007FFCSD_Animation_Teeter0020.pptx                                     | FFCMS2007FFCSD_Animation_Teeter0020.avi                  |