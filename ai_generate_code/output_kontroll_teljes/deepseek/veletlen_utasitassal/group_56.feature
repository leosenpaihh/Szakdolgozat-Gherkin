# Csoport: 56
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-101_Table-TableBorderSpacingtoContent.html
# Teszt: AOOTest-1976_Animation-Extrance-Crawl_From_Right_Direction_Effect.html

Feature: Table border spacing and animation support

  Scenario: Table border spacing to content
    Given a new writer document
    When I insert a table and set all table cell border spacing to content
    And I save to odt, close and reopen to check the table cell border spacing to content
    And I save to doc, close and reopen to check the table cell border spacing to content
    Then the setting should be preserved as step 2

  Scenario: Crawl From Right Direction Effect entrance animation
    Given the sample document FFCMS2007FFCSD_Animation_Crawl0030.pptx from svn in MS PowerPoint 2007
    When I open it in AOO
    And I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress
