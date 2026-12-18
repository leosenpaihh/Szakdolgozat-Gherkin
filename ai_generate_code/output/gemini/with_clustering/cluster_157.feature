# Cluster: 157
# AI: GEMINI
# Tesztesetek száma: 10

Feature: OOXML PowerPoint Emphasis Spin Animation Support

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Verify Spin animation effect compatibility in AOO Impress
    Given I have the sample document "<filename>" from the SVN repository
    When I open the document in AOO
    Then the document should open successfully
    And I play the presentation
    Then the animation effect should be displayed the same as in MS PowerPoint 2007

    Examples:
      | filename                          |
      | FFCMS2007FFCSD_Animation_Spin0060 |
      | FFCMS2007FFCSD_Animation_Spin0100 |
      | FFCMS2007FFCSD_Animation_Spin0050 |
      | FFCMS2007FFCSD_Animation_Spin0040 |
      | FFCMS2007FFCSD_Animation_Spin0010 |
      | FFCMS2007FFCSD_Animation_Spin0030 |
      | FFCMS2007FFCSD_Animation_Spin0020 |
      | FFCMS2007FFCSD_Animation_Spin0070 |
      | FFCMS2007FFCSD_Animation_Spin0080 |
      | FFCMS2007FFCSD_Animation_Spin0090 |