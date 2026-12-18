# Csoport: 157
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1878_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Quarter_Spin_Amount_Effect.html
# Teszt: AOOTest-1882_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Effect.html
# Teszt: AOOTest-1877_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Effect.html
# Teszt: AOOTest-1876_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Two_Spins_Amout_Effect.html
# Teszt: AOOTest-1852_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Quarter_Spin_Amount_Effect.html
# Teszt: AOOTest-1875_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Full_Spin_Amount_Effect.html
# Teszt: AOOTest-1853_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Half_Spin_Amount_Effect.html
# Teszt: AOOTest-1879_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Half_Spin_Amount_Effect.html
# Teszt: AOOTest-1880_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Full_Spin_Amount_Effect.html
# Teszt: AOOTest-1881_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Two_Spins_Amount_Effect.html

Feature: OOXML Support in AOO for Animation Effects

  Background:
    Given the user has an apache.org account to get sample documents

  Scenario: Check Spin CounterClockwise Direction Quarter Spin Amount Basic Emphasis Animation Effect in AOO
    Given Open the sample document "FFCMS2007FFCSD_Animation_Spin0060.pptx" from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    And Open it in AOO
    Then It can be opened successfully
    And Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check Spin CounterClockwise Direction Basic Emphasis Animation Effect in AOO
    Given Open the sample document "FFCMS2007FFCSD_Animation_Spin0100.pptx" from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    And Open it in AOO
    Then It can be opened successfully
    And Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check Spin Clockwise Direction Basic Emphasis Animation Effect in AOO
    Given Open the sample document "FFCMS2007FFCSD_Animation_Spin0050.pptx" from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    And Open it in AOO
    Then It can be opened successfully
    And Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check Spin Clockwise Direction Two Spins Amount Basic Emphasis Animation Effect in AOO
    Given Open the sample document "FFCMS2007FFCSD_Animation_Spin0040.pptx" from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    And Open it in AOO
    Then It can be opened successfully
    And Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check Spin Clockwise Direction Quarter Spin Amount Basic Emphasis Animation Effect in AOO
    Given Open the sample document "FFCMS2007FFCSD_Animation_Spin0010.pptx" from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    And Open it in AOO
    Then It can be opened successfully
    And Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check Spin Clockwise Direction Full Spin Amount Basic Emphasis Animation Effect in AOO
    Given Open the sample document "FFCMS2007FFCSD_Animation_Spin0030.pptx" from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    And Open it in AOO
    Then It can be opened successfully
    And Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check Spin Clockwise Direction Half Spin Amount Basic Emphasis Animation Effect in AOO
    Given Open the sample document "FFCMS2007FFCSD_Animation_Spin0020.pptx" from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    And Open it in AOO
    Then It can be opened successfully
    And Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check Spin CounterClockwise Direction Half Spin Amount Basic Emphasis Animation Effect in AOO
    Given Open the sample document "FFCMS2007FFCSD_Animation_Spin0070.pptx" from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    And Open it in AOO
    Then It can be opened successfully
    And Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check Spin CounterClockwise Direction Full Spin Amount Basic Emphasis Animation Effect in AOO
    Given Open the sample document "FFCMS2007FFCSD_Animation_Spin0080.pptx" from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    And Open it in AOO
    Then It can be opened successfully
    And Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check Spin CounterClockwise Direction Two Spins Amount Basic Emphasis Animation Effect in AOO
    Given Open the sample document "FFCMS2007FFCSD_Animation_Spin0090.pptx" from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When Play it by main menu (or press F5)
    Then See animation effect
    And Open it in AOO
    Then It can be opened successfully
    And Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress
