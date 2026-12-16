# Cluster: 38
# AI: DEEPSEEK
# Tesztesetek száma: 7

# Source: AOOTest-1954_Animation-Extrance-Checkerboard_Down_Direction_Effect.html
Feature: Checkerboard Down Direction Entrance Animation Effect

Scenario: Verify Checkerboard Down Direction entrance animation effect in AOO Impress
Given the user has an apache.org account to obtain the sample document
And the sample document FFCMS2007FFCSD_Animation_Checkerboard0020.pptx is retrieved from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
When the user opens the sample document in MS PowerPoint 2007
And the user plays it by main menu or presses F5
Then the animation effect is displayed as shown in the attached FFCMS2007FFCSD_Animation_Checkerboard0020.avi
When the user opens the sample document in AOO
Then it can be opened successfully
When the user plays it by main menu or presses F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1936_Animation-Extrance-Float_in_Float_Up_Direction_Effect.html
Feature: Animation Entrance Float in Float Up Direction Effect

  Scenario: Verify OOXML support for Float in Float Up Direction entrance animation effect in AOO
    Given an apache.org account is available to get the sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Ascend0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And Play it by main menu or press F5 and See animation effect
    And Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1980_Animation-Extrance-Float_In_Float_Down_Direction_Effect.html
Feature: Animation Entrance Float In Float Down Direction Effect

Scenario: Check OOXML support with Float In Float Down Direction Effect Entrance Animation Effect in AOO
Given an apache.org account to get sample document
When Open the sample document FFCMS2007FFCSD_Animation_Descend0010.pptx from svn in MS PowerPoint 2007, Play it by main menu (or press F5) and See animation effect
And Open it in AOO
Then It can be opened successfully
When Play it by main menu (or press F5)
Then It displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1977_Animation-Extrance-Crawl_From_Top_Direction_Effect.html
Feature: Crawl From Top Direction Effect Entrance Animation Support

  Scenario: Verify Crawl From Top Direction Effect Entrance Animation with OOXML PowerPoint document
    Given an apache.org account is available to get sample document
    When I open the sample document FFFCMS2007FFCSD_Animation_Crawl0040.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And I play it by main menu or press F5
    Then I see the animation effect as shown in attached FFCMS2007FFCSD_Animation_Crawl0040.avi
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1937_Animation-Extrance-Blinds_Horizontal_Direction_Effect.html
Feature: Animation Entrance Blinds Horizontal Direction Effect

Scenario: Verify Blinds Horizontal Direction Effect Entrance Animation
Given an apache.org account is available to get the sample document
When the sample document FFCMS2007FFCSD_Animation_Blinds0010.pptx is opened from svn in MS PowerPoint 2007
And it is played by main menu or by pressing F5
Then the animation effect can be observed
When the document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1974_Animation-Extrance-Crawl_From_Bottom_Direction_Effect.html
Feature: Crawl From Bottom Direction Effect Entrance Animation in OOXML

Scenario: Verify Crawl From Bottom Direction Effect Entrance Animation support
Given an apache.org account is available to get sample document
When the sample document FFCMS2007FFCSD_Animation_Crawl0010.pptx is opened from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis in MS PowerPoint 2007
And it is played by main menu or by pressing F5
Then the animation effect is displayed as shown in attached FFCMS2007FFCSD_Animation_Crawl0010.avi
When the document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1938_Animation-Extrance-Blinds_Vertical_Direction_Effect.html
Feature: AOOTest-1938 Animation Entrance Blinds Vertical Direction Effect

  Scenario: Check OOXML MS PowerPoint support with feature Blinds Vertical Direction Effect Entrance Animation Effect in AOO
    Given Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Blinds0020.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007, Play it by main menu (or press F5) and See animation effect (see attached: FFCMS2007FFCSD_Animation_Blinds0020.avi)
    Then Open it in AOO
    And It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

