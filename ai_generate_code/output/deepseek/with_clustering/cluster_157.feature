# Cluster: 157
# AI: DEEPSEEK
# Tesztesetek száma: 10

Feature: OOXML Basic Emphasis Spin Animation Support in AOO

  Background:
    Given an apache.org account is available to obtain sample documents

  Scenario Outline: Verify Spin animation with various directions and amounts
    Given the sample document "<document>" from svn in MS PowerPoint 2007
    When I play it by main menu or press F5 and see animation effect "<animation>"
    And I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

    Examples:
      | document                                          | animation                                  |
      | FFCMS2007FFCSD_Animation_Spin0060.pptx           | FFCMS2007FFCSD_Animation_Spin0060.avi      |
      | FFCMS2007FFCSD_Animation_Spin0100.pptx           | FFCMS2007FFCSD_Animation_Spin0100.avi      |
      | FFCMS2007FFCSD_Animation_Spin0050.pptx           | FFCMS2007FFCSD_Animation_Spin0050.avi      |
      | FFCMS2007FFCSD_Animation_Spin0040.pptx           | FFCMS2007FFCSD_Animation_Spin0040.avi      |
      | FFCMS2007FFCSD_Animation_Spin0010.pptx           | FFCMS2007FFCSD_Animation_Spin0010.avi      |
      | FFCMS2007FFCSD_Animation_Spin0030.pptx           | FFCMS2007FFCSD_Animation_Spin0030.avi      |
      | FFCMS2007FFCSD_Animation_Spin0020.pptx           | FFCMS2007FFCSD_Animation_Spin0020.avi      |
      | FFCMS2007FFCSD_Animation_Spin0070.pptx           | FFCMS2007FFCSD_Animation_Spin0070.avi      |
      | FFCMS2007FFCSD_Animation_Spin0080.pptx           | FFCMS2007FFCSD_Animation_Spin0080.avi      |
      | FFCMS2007FFCSD_Animation_Spin0090.pptx           | FFCMS2007FFCSD_Animation_Spin0090.avi      |