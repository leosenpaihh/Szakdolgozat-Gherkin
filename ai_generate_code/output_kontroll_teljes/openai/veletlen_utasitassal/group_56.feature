# Csoport: 56
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-101_Table-TableBorderSpacingtoContent.html
# Teszt: AOOTest-1976_Animation-Extrance-Crawl_From_Right_Direction_Effect.html

Feature: Table Border Spacing and Animation Effects

  Background:
    Given I have the necessary accounts and permissions to access required documents

  Scenario Outline: Table border spacing to content check
    Given I open AOO
    When I <action>
    Then <result>

    Examples:
      | action                                                               | result                       |
      | New a writer document                                                | New successfully             |
      | insert a table, set all table cell border spacing to content         | setting successfully          |
      | save to odt, close and reopen to check the table cell border spacing | setting as step2            |
      | save to doc, close and reopen to check the table cell spacing        | setting as step 2           |
      | close AOO                                                           | close successfully            |

  Scenario: Check OOXML support for animation effect
    Given I need an apache.org account to get the sample document
    When I open the sample document FFCMS2007FFCSD_Animation_Crawl0030.pptx in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I see the animation effect
    And I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress
