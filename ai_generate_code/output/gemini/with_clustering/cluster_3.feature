# Cluster: 3
# AI: GEMINI
# Tesztesetek száma: 6

Feature: OOXML MS PowerPoint Basic Emphasis Animation Support in AOO

  Background:
    Given I have access to the Apache SVN repository for OOXML test documents

  Scenario Outline: Check OOXML animation support in AOO Impress
    Given I have the document "<document_name>" from the SVN path "<svn_path>"
    When I open the document in MS PowerPoint 2007 and play the animation
    And I open the same document in AOO Impress
    Then the document should open successfully
    And playing the animation in AOO Impress should display the same effect as in MS PowerPoint

    Examples:
      | document_name                         | svn_path                                                                                         |
      | FFCMS2007FFCSD_Animation_Transparency0030.pptx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Transparency0040.pptx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Transparency0020.pptx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Transparency0010.pptx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Teeter0020.pptx       | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |