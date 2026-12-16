# Cluster: 6
# AI: DEEPSEEK
# Tesztesetek száma: 29

Feature: OOXML Emphasis Animation Effects Support in Apache OpenOffice

  Background:
    Given an apache.org account is available to access sample documents from the OpenOffice test SVN repository

  Scenario Outline: Verify OOXML Emphasis animation effect support for <effect>
    Given the sample document "<document>" is opened in MS PowerPoint 2007
    When the animation effect is played in MS PowerPoint 2007
    Then the animation effect "<effect>" is observed in MS PowerPoint 2007
    When the same sample document "<document>" is opened in AOO
    Then it can be opened successfully
    When the animation is played in AOO by main menu or pressing F5
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

    Examples:
      | effect                          | document                                                    |
      | Desaturate Basic Emphasis       | FFCMS2007FFCSD_Animation_Desaturate0010.pptx                |
      | Darken Basic Emphasis           | FFCMS2007FFCSD_Animation_Darken0010.pptx                     |
      | Lighten Basic Emphasis          | FFCMS2007FFCSD_Animation_Lighten0010.pptx                    |
      | Pulse Basic Emphasis            | FFCMS2007FFCSD_Animation_FlashBulb0010.pptx                  |
      | Blast Basic Emphasis            | FFCMS2007FFCSD_Animation_Blast0010.pptx                      |
      | Blink Basic Emphasis            | FFCMS2007FFCSD_Animation_Blink0010.pptx                      |
      | Complementary Color Basic Emphasis | FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx     |
      | Fill Color Basic Emphasis       | FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx            |
      | Line Color Basic Emphasis       | FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx            |
      | Contrasting Color Basic Emphasis | FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx         |
      | Teeter Basic Emphasis           | FFCMS2007FFCSD_Animation_Teeter0010.pptx                     |
      | Style Emphasis Basic Emphasis   | FFCMS2007FFCSD_Animation_70.pptx                             |
      | Wave Basic Emphasis             | FFCMS2007FFCSD_Animation_75.pptx                             |
      | Bold Reveal Basic Emphasis      | FFCMS2007FFCSD_Animation_65.pptx                             |
      | Brush Color Basic Emphasis      | FFCMS2007FFCSD_Animation_35.pptx                             |
      | Change Font Style Basic Emphasis | FFCMS2007FFCSD_Animation_25.pptx                            |
      | Color Pulse Basic Emphasis      | FFCMS2007FFCSD_Animation_Flicker0010.pptx                   |
      | Fold Basic Emphasis             | FFCMS2007FFCSD_Animation_Fold0010.pptx                       |
      | Bold Flash Basic Emphasis       | FFCMS2007FFCSD_Animation_30.pptx                             |
      | Change Font Basic Emphasis      | FFCMS2007FFCSD_Animation_10.pptx                             |
      | Underline Basic Emphasis        | FFCMS2007FFCSD_Animation_40.pptx                             |
      | Object Color Basic Emphasis     | FFCMS2007FFCSD_Animation_45.pptx                             |
      | Font Color Basic Emphasis       | FFCMS2007FFCSD_Animation_15.pptx                             |
      | Change Font Size Basic Emphasis | FFCMS2007FFCSD_Animation_20.pptx                             |
      | Grow with Color Basic Emphasis  | FFCMS2007FFCSD_Animation_55.pptx                             |
      | Shimmer Basic Emphasis          | FFCMS2007FFCSD_Animation_60.pptx                             |
      | Color Wave Basic Emphasis       | FFCMS2007FFCSD_Animation_50.pptx                             |

  Scenario: Verify Advance Filter functionality in AOO Core Function Data
    Given the Advanced Filter feature is available in AOO Core Function Data
    When the Advanced Filter functionality is tested
    Then the feature works as expected
    And no specific requirements are needed