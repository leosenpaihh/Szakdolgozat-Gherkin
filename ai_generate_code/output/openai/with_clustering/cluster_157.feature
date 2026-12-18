# Cluster: 157
# AI: OPENAI
# Tesztesetek száma: 10

Feature: OOXML MS PowerPoint Support for Basic Emphasis Animation Effects

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML support with Spin Animation Effects
    Given I open the sample document <document> in MS PowerPoint 2007
    When I play it by the main menu (or press F5)
    Then I see the animation effect as shown in <video>
    And I open it in AOO
    Then it can be opened successfully
    When I play it by the main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Examples:
    | document                                         | video                                                |
    | FFCMS2007FFCSD_Animation_Spin0060.pptx         | FFCMS2007FFCSD_Animation_Spin0060.avi              |
    | FFCMS2007FFCSD_Animation_Spin0100.pptx         | FFCMS2007FFCSD_Animation_Spin0100.avi              |
    | FFCMS2007FFCSD_Animation_Spin0050.pptx         | FFCMS2007FFCSD_Animation_Spin0050.avi              |
    | FFCMS2007FFCSD_Animation_Spin0040.pptx         | FFCMS2007FFCSD_Animation_Spin0040.avi              |
    | FFCMS2007FFCSD_Animation_Spin0010.pptx         | FFCMS2007FFCSD_Animation_Spin0010.avi              |
    | FFCMS2007FFCSD_Animation_Spin0030.pptx         | FFCMS2007FFCSD_Animation_Spin0030.avi              |
    | FFCMS2007FFCSD_Animation_Spin0020.pptx         | FFCMS2007FFCSD_Animation_Spin0020.avi              |
    | FFCMS2007FFCSD_Animation_Spin0070.pptx         | FFCMS2007FFCSD_Animation_Spin0070.avi              |
    | FFCMS2007FFCSD_Animation_Spin0080.pptx         | FFCMS2007FFCSD_Animation_Spin0080.avi              |
    | FFCMS2007FFCSD_Animation_Spin0090.pptx         | FFCMS2007FFCSD_Animation_Spin0090.avi              |