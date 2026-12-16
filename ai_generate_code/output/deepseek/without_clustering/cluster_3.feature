# Cluster: 3
# AI: DEEPSEEK
# Tesztesetek száma: 6

# Source: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
Feature: Basic Emphasis Animation with 75% Amount Transparency

Scenario: Verify OOXML MS PowerPoint support for 75% Amount Transparency Basic Emphasis Animation Effect in AOO
Given the sample document FFCMS2007FFCSD_Animation_Transparency0030.pptx is available from svn
And an apache.org account is available to get the sample document
When the sample document is opened in MS PowerPoint 2007
And it is played by main menu or by pressing F5
Then the animation effect is observed as shown in the attached FFCMS2007FFCSD_Animation_Transparency0030.avi
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
Feature: AOOTest-1915 Animation Emphasis Basic 100 Amount Transparency Effect

  Scenario: Check OOXML MS PowerPoint support with 100% Amount Transparency Basic Emphasis Animation Effect in AOO
    Given apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSD_Animation_Transparency0040.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) is opened in MS PowerPoint 2007
    And it is played by main menu or by pressing F5
    Then the animation effect is seen as shown in the attached FFCMS2007FFCSD_Animation_Transparency0040.avi
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1909_Animation-Emphasis-Basic-Style_Emphasis_Effect.html
Feature: Test OOXML MS PowerPoint support for Style Emphasis Basic Emphasis Animation Effect in Apache OpenOffice Impress

Scenario: Verify Style Emphasis Basic Emphasis Animation Effect from PowerPoint 2007 document in Apache OpenOffice Impress
Given a user has an apache.org account to obtain the sample document
And the sample document FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx is available from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
When the user opens the sample document in MS PowerPoint 2007
And plays it by main menu or presses F5
Then the animation effect is displayed correctly as shown in the attached FFCMS2007FFCSD_Animation_StyleEmphasis0010.avi
When the user opens the same sample document in Apache OpenOffice Impress
Then the document can be opened successfully
When the user plays it by main menu or presses F5 in Apache OpenOffice Impress
Then it displays the same as between MS PowerPoint and Apache OpenOffice Impress

# Source: AOOTest-1913_Animation-Emphasis-Basic-50_Amount_Transparency_Effect.html
Feature: OOXML Basic Emphasis Animation with 50% Amount Transparency

  Scenario: Check OOXML MS PowerPoint support with 50% Amount Transparency Basic Emphasis Animation Effect in AOO
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSD_Animation_Transparency0020.pptx is opened from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis in MS PowerPoint 2007
    And it is played by main menu or by pressing F5
    Then the animation effect is shown as in the attached FFCMS2007FFCSD_Animation_Transparency0020.avi
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
Feature: OOXML MS PowerPoint support for 25% Amount Transparency Basic Emphasis Animation Effect

Scenario: Verify 25% Amount Transparency Basic Emphasis Animation Effect in AOO
Given an apache.org account is available to get the sample document
And the sample document FFCMS2007FFCSD_Animation_Transparency0010.pptx is downloaded from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
When the sample document is opened in MS PowerPoint 2007
And it is played by main menu or by pressing F5
Then the animation effect is observed as shown in the attached FFCMS2007FFCSD_Animation_Transparency0010.avi
When the same document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it displays the same animation effect between MS PowerPoint and AOO Impress

# Source: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html
Feature: OOXML MS PowerPoint Red Color Teeter Basic Emphasis Animation Effect

Scenario: Verify Red Color Teeter Basic Emphasis Animation Effect in AOO
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSD_Animation_Teeter0020.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
And I play it by main menu or press F5
And I see the animation effect as shown in the attached FFCMS2007FFCSD_Animation_Teeter0020.avi
When I open it in AOO
Then it can be opened successfully
When I play it by main menu or press F5
Then it displays the same between MS PowerPoint and AOO Impress

