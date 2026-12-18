# Csoport: 38
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1954_Animation-Extrance-Checkerboard_Down_Direction_Effect.html
# Teszt: AOOTest-1936_Animation-Extrance-Float_in_Float_Up_Direction_Effect.html
# Teszt: AOOTest-1980_Animation-Extrance-Float_In_Float_Down_Direction_Effect.html
# Teszt: AOOTest-1977_Animation-Extrance-Crawl_From_Top_Direction_Effect.html
# Teszt: AOOTest-1937_Animation-Extrance-Blinds_Horizontal_Direction_Effect.html
# Teszt: AOOTest-1974_Animation-Extrance-Crawl_From_Bottom_Direction_Effect.html
# Teszt: AOOTest-1938_Animation-Extrance-Blinds_Vertical_Direction_Effect.html

Feature: Check OOXML (MS PowerPoint) Support with Animation Effects in AOO

  Background:
    Given I have an apache.org account to get sample documents

  Scenario: Checkerboard Down Direction Effect Extrance Animation Effect
    Given I open the sample document FFCMS2007FFCSD_Animation_Checkerboard0020.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When I play it by main menu (or press F5)
    Then I see the animation effect
    And I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Float in Float Up Direction Effect Extrance Animation Effect
    Given I open the sample document FFCMS2007FFCSD_Animation_Ascend0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When I play it by main menu (or press F5)
    Then I see the animation effect
    And I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Float In Float Down Direction Effect Extrance Animation Effect
    Given I open the sample document FFCMS2007FFCSD_Animation_Descend0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When I play it by main menu (or press F5)
    Then I see the animation effect
    And I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Crawl From Top Direction Effect Extrance Animation Effect
    Given I open the sample document FFFCMS2007FFCSD_Animation_Crawl0040.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When I play it by main menu (or press F5)
    Then I see the animation effect
    And I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Blinds Horizontal Direction Effect Extrance Animation Effect
    Given I open the sample document FFCMS2007FFCSD_Animation_Blinds0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When I play it by main menu (or press F5)
    Then I see the animation effect
    And I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Crawl From Bottom Direction Effect Extrance Animation Effect
    Given I open the sample document FFCMS2007FFCSD_Animation_Crawl0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When I play it by main menu (or press F5)
    Then I see the animation effect
    And I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Blinds Vertical Direction Effect Extrance Animation Effect
    Given I open the sample document FFCMS2007FFCSD_Animation_Blinds0020.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When I play it by main menu (or press F5)
    Then I see the animation effect
    And I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress
