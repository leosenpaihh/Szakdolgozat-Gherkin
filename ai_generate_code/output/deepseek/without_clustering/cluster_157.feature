# Cluster: 157
# AI: DEEPSEEK
# Tesztesetek száma: 10

# Source: AOOTest-1878_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Quarter_Spin_Amount_Effect.html
Feature: AOOTest-1878 Animation Emphasis Basic Spin CounterClockwise Direction Quarter Spin Amount Effect

Scenario: Verify OOXML MS PowerPoint support for Spin CounterClockwise Direction Quarter Spin Amount Basic Emphasis Animation Effect in AOO
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSD_Animation_Spin0060.pptx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis in MS PowerPoint 2007
And I play it by main menu or press F5
Then I see the animation effect as shown in FFCMS2007FFCSD_Animation_Spin0060.avi
When I open the sample document in AOO
Then it can be opened successfully
When I play it by main menu or press F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1882_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Effect.html
Feature: Animation Emphasis Basic Spin CounterClockwise Direction Effect
  Scenario: Check OOXML MS PowerPoint support with Spin CounterClockwise Direction Basic Emphasis Animation Effect in AOO
    Given apache.org account is needed to get sample document
    When open the sample document FFCMS2007FFCSD_Animation_Spin0100.pptx from svn https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis in MS PowerPoint 2007 and play it by main menu or press F5 and see animation effect
    Then open it in AOO
    And it can be opened successfully
    When play it by main menu or press F5
    Then it displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1877_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Effect.html
Feature: AOOTest-1877 Animation Emphasis Basic Spin Clockwise Direction Effect

Scenario: Verify OOXML MS PowerPoint support for Spin Clockwise Direction Basic Emphasis Animation Effect in AOO
Given an apache.org account is available to get the sample document
And the sample document FFCMS2007FFCSD_Animation_Spin0050.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) is opened in MS PowerPoint 2007
And it is played by main menu or by pressing F5
And the animation effect is observed as shown in the attached FFCMS2007FFCSD_Animation_Spin0050.avi
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1876_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Two_Spins_Amout_Effect.html
Feature: AOOTest-1876 Animation Emphasis Basic Spin Clockwise Direction Two Spins Amount Effect

  Scenario: Check OOXML MS PowerPoint support for Basic Emphasis Spin animation effect
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSD_Animation_Spin0040.pptx is opened from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis in MS PowerPoint 2007
    And playback is started by main menu or by pressing F5
    Then the animation effect is shown as in the attached FFCMS2007FFCSD_Animation_Spin0040.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When playback is started by main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1852_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Quarter_Spin_Amount_Effect.html
Feature: Animation Emphasis Basic Spin Clockwise Direction Quarter Spin Amount Effect

Scenario: Check OOXML support with Spin Clockwise Direction Quarter Spin Amount Basic Emphasis Animation Effect in AOO
Given an apache.org account to get the sample document
When I open the sample document FFCMS2007FFCSD_Animation_Spin0010.pptx from svn in MS PowerPoint 2007
And I play it by main menu or press F5
Then I see the animation effect
When I open it in AOO
Then it can be opened successfully
When I play it by main menu or press F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1875_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Full_Spin_Amount_Effect.html
Feature: AOOTest-1875 Animation Emphasis Basic Spin Clockwise Direction Full Spin Amount Effect

  Scenario: Check OOXML MS PowerPoint support with Spin Clockwise Direction Full Spin Amount Basic Emphasis Animation Effect in AOO
    Given the sample document FFCMS2007FFCSD_Animation_Spin0030.pptx from svn is opened in MS PowerPoint 2007
    And the animation is played by main menu or by pressing F5
    When the animation effect is observed in MS PowerPoint 2007
    Then the animation effect is displayed as expected
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played by main menu or by pressing F5 in AOO
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1853_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Half_Spin_Amount_Effect.html
Feature: AOOTest-1853 Animation Emphasis Basic Spin Clockwise Direction Half Spin Amount Effect

  Scenario: Check OOXML MS PowerPoint support with feature Spin Clockwise Direction Half Spin Amount Basic Emphasis Animation Effect in AOO
    Given an apache.org account is available to get the sample document
    When open the sample document FFCMS2007FFCSD_Animation_Spin0020.pptx from svn in MS PowerPoint 2007
    And play it by main menu or press F5
    Then it shows the animation effect
    When open it in AOO
    Then it can be opened successfully
    When play it by main menu or press F5
    Then it displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1879_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Half_Spin_Amount_Effect.html
Feature: Animation Emphasis Basic Spin CounterClockwise Direction Half Spin Amount Effect

  Scenario: Verify OOXML MS PowerPoint support for Spin CounterClockwise Direction Half Spin Amount Basic Emphasis Animation Effect in AOO
    Given an apache.org account is available to get the sample document
    When open the sample document FFCMS2007FFCSD_Animation_Spin0070.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And play it by main menu or press F5 and see animation effect (see attached : FFCMS2007FFCSD_Animation_Spin0070.avi)
    Then the animation effect is observed in MS PowerPoint 2007

  Scenario: Open the sample document in AOO
    Given the sample document FFCMS2007FFCSD_Animation_Spin0070.pptx
    When open it in AOO
    Then it can be opened successfully

  Scenario: Play the animation in AOO and compare with MS PowerPoint
    Given the sample document FFCMS2007FFCSD_Animation_Spin0070.pptx is opened in AOO
    When play it by main menu or press F5
    Then it displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1880_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Full_Spin_Amount_Effect.html
Feature: AOOTest-1880 Animation Emphasis Basic Spin CounterClockwise Direction Full Spin Amount Effect

  Scenario Outline: Check OOXML MS PowerPoint support with Spin CounterClockwise Direction Full Spin Amount Basic Emphasis Animation Effect in AOO
    Given apache.org account is available to get sample document
    When <action>
    Then <expected_result>

    Examples:
      | action | expected_result |
      | Open the sample document FFCMS2007FFCSD_Animation_Spin0080.pptx from svn https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis in MS PowerPoint 2007, play it by main menu or press F5 and see animation effect | Animation effect is observed in MS PowerPoint 2007 |
      | Open it in AOO | It can be opened successfully |
      | Play it by main menu or press F5 | It displays same between MS PowerPoint and AOO Impress |

# Source: AOOTest-1881_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Two_Spins_Amount_Effect.html
Feature: AOOTest-1881 Animation Emphasis Basic Spin CounterClockwise Direction Two Spins Amount Effect
  Scenario: Verify OOXML MS PowerPoint support for Spin CounterClockwise Direction Two Spins Amount Basic Emphasis Animation Effect in AOO
    Given need apache.org account to get sample document
    When open the sample document FFCMS2007FFCSD_Animation_Spin0090.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007, Play it by main menu (or press F5) and See animation effect (see attached : FFCMS2007FFCSD_Animation_Spin0090.avi)
    And open it in AOO
    Then it can be opened successfully
    When play it by main menu(or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

