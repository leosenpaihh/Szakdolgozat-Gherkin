# Cluster: 189
# AI: OPENAI
# Tesztesetek száma: 7

Feature: OOXML MS PowerPoint Animation Support in AOO

  Background:
    Given the user has an apache.org account to access sample documents

  Scenario Outline: Check OOXML support with various Basic Emphasis Animation Effects
    Given the user opens the sample document "<document>" in MS PowerPoint 2007
    When the user plays the presentation through the main menu or presses F5
    Then the animation effect should be visible

    Given the user opens the same sample document in AOO
    Then it can be opened successfully
    When the user plays it by main menu or presses F5
    Then it displays the same animation as MS PowerPoint and AOO Impress

  Examples:
    | document                                                        |
    | FFCMS2007FFCSD_Animation_VerticalGrow0010.pptx                |
    | FFCMS2007FFCSD_Animation_GrowShrink0140.pptx                  |
    | FFCMS2007FFCSD_Animation_GrowShrink0130.pptx                  |
    | FFCMS2007FFCSD_Animation_GrowShrink0120.pptx                  |
    | FFCMS2007FFCSD_Animation_GrowShrink0110.pptx                  |
    | FFCMS2007FFCSD_Animation_GrowShrink0010.pptx                  |
    | FFCMS2007FFCSD_Animation_GrowShrink0150.pptx                  |