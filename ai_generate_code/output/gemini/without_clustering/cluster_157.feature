# Cluster: 157
# AI: GEMINI
# Tesztesetek száma: 10

# Source: AOOTest-1878_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Quarter_Spin_Amount_Effect.html
Feature: OOXML MS PowerPoint support for Basic Spin CounterClockwise Quarter Spin Emphasis Animation

Scenario: Verify Basic Spin CounterClockwise Quarter Spin Emphasis Animation in AOO
Given I have access to the sample document FFCMS2007FFCSD_Animation_Spin0060.pptx from the Apache SVN repository
When I open the document in MS PowerPoint 2007
And I play the animation by pressing F5
And I open the document in AOO Impress
And I play the animation by pressing F5
Then the animation displayed in AOO Impress should be the same as the animation displayed in MS PowerPoint 2007

# Source: AOOTest-1882_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Effect.html
Feature: OOXML MS PowerPoint support for Spin CounterClockwise Basic Emphasis Animation Effect

  Scenario: Verify Spin CounterClockwise Basic Emphasis Animation Effect in AOO
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Spin0100.pptx from the Apache SVN repository
    When I open the sample document in MS PowerPoint 2007
    And I play the presentation
    Then I observe the animation effect
    And I open the same document in AOO Impress
    And the document opens successfully
    When I play the presentation in AOO Impress
    Then the animation effect displayed in AOO Impress matches the animation effect in MS PowerPoint

# Source: AOOTest-1877_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Effect.html
Feature: Animation Emphasis Basic Spin Clockwise Direction Effect

  Background:
    Given I have an apache.org account to access the test data repository

  Scenario: Check OOXML MS PowerPoint support with feature Spin Clockwise Direction Basic Emphasis Animation Effect in AOO
    Given the sample document FFCMS2007FFCSD_Animation_Spin0050.pptx is downloaded from the svn repository
    When I open the document in AOO
    Then the document should open successfully
    And playing the animation by pressing F5 should display the same effect in AOO Impress as in MS PowerPoint 2007

# Source: AOOTest-1876_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Two_Spins_Amout_Effect.html
Feature: OOXML MS PowerPoint support for Animation Emphasis Basic Spin Clockwise Two Spins

  Background:
    Given I have an apache.org account to access the test data
    And I have the sample document FFCMS2007FFCSD_Animation_Spin0040.pptx from the SVN repository

  Scenario: Verify Animation Emphasis Basic Spin Clockwise Two Spins effect consistency
    Given I open the sample document FFCMS2007FFCSD_Animation_Spin0040.pptx in MS PowerPoint 2007
    When I play the presentation
    Then I observe the Animation Emphasis Basic Spin Clockwise Two Spins effect
    And I open the same document in AOO Impress
    And the document opens successfully
    When I play the presentation in AOO Impress
    Then the animation effect displayed in AOO Impress matches the effect seen in MS PowerPoint 2007

# Source: AOOTest-1852_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Quarter_Spin_Amount_Effect.html
Feature: AOOTest-1852 Animation Emphasis Basic Spin Clockwise Direction Quarter Spin Amount Effect

  Scenario: Check OOXML MS PowerPoint support with feature Spin Clockwise Direction Quarter Spin Amount Basic Emphasis Animation Effect in AOO
    Given I have an apache.org account to access the sample document
    And I have the sample document FFCMS2007FFCSD_Animation_Spin0010.pptx from svn
    When I open the sample document in MS PowerPoint 2007
    And I play the animation in MS PowerPoint 2007
    And I open the sample document in AOO Impress
    Then it should open successfully
    When I play the animation in AOO Impress
    Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1875_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Full_Spin_Amount_Effect.html
Feature: OOXML MS PowerPoint support for Spin Clockwise Basic Emphasis Animation Effect

Scenario: Verify Spin Clockwise Full Spin Amount Animation Effect in AOO
Given I have an Apache account to access the sample document
And I have the sample document FFCMS2007FFCSD_Animation_Spin0030.pptx from the SVN repository
When I open the document in MS PowerPoint 2007
And I play the presentation
Then I observe the Spin Clockwise animation effect
When I open the document in AOO Impress
Then it opens successfully
When I play the presentation in AOO Impress
Then the animation effect displays the same as in MS PowerPoint

# Source: AOOTest-1853_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Half_Spin_Amount_Effect.html
Feature: Animation Emphasis Basic Spin Clockwise Direction Half Spin Amount

  Scenario: Check OOXML(MS PowerPoint) support with feature Spin Clockwise Direction Half Spin Amount Basic Emphasis Animation Effect in AOO
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Spin0020.pptx from the Apache SVN repository
    When I open the document in MS PowerPoint 2007
    And I play the animation effect
    Then the animation should display as expected according to the reference video
    And I open the document in AOO
    Then it should be opened successfully
    When I play the animation in AOO Impress
    Then the animation effect should be consistent with MS PowerPoint

# Source: AOOTest-1879_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Half_Spin_Amount_Effect.html
Feature: OOXML MS PowerPoint support for Spin CounterClockwise Half Spin Basic Emphasis Animation

Background:
Given I have an apache.org account to access the sample documents

Scenario: Verify Spin CounterClockwise Half Spin Basic Emphasis Animation Effect in AOO
Given I have the sample document FFCMS2007FFCSD_Animation_Spin0070.pptx from the SVN repository
When I open the document in MS PowerPoint 2007
And I play the animation by pressing F5
And I observe the animation effect as shown in FFCMS2007FFCSD_Animation_Spin0070.avi
And I open the same document in AOO Impress
Then it should open successfully
And I play the animation by pressing F5 in AOO Impress
Then the animation effect should be the same as displayed in MS PowerPoint 2007

# Source: AOOTest-1880_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Full_Spin_Amount_Effect.html
Feature: Basic Spin CounterClockwise Emphasis Animation Effect Support

Scenario: Verify OOXML Spin CounterClockwise Full Spin Amount animation effect compatibility
Given the sample document FFCMS2007FFCSD_Animation_Spin0080.pptx is retrieved from the Apache SVN repository
When the document is opened in MS PowerPoint 2007
And the animation effect is played
Then the document is opened successfully in AOO Impress
And the animation effect displayed in AOO Impress matches the animation effect in MS PowerPoint 2007

# Source: AOOTest-1881_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Two_Spins_Amount_Effect.html
Feature: Animation Emphasis Basic Spin CounterClockwise Direction Two Spins Amount

Background:
Given I have an apache.org account to access the sample document
And I have the sample document FFCMS2007FFCSD_Animation_Spin0090.pptx from the svn repository

Scenario: Check OOXML MS PowerPoint support with feature Spin CounterClockwise Direction Two Spins Amount Basic Emphasis Animation Effect
Given I open the sample document FFCMS2007FFCSD_Animation_Spin0090.pptx in MS PowerPoint 2007
When I play the presentation
Then I observe the animation effect
And I open the document in AOO
Then it is opened successfully
When I play the presentation in AOO
Then it displays the same animation effect as in MS PowerPoint

