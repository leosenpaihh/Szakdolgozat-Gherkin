# Csoport: 56
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-101_Table-TableBorderSpacingtoContent.html
# Teszt: AOOTest-1976_Animation-Extrance-Crawl_From_Right_Direction_Effect.html

Feature: Table Border Spacing and Animation Effects in AOO

  Background:
    Given Open Aoo

  Scenario: Test table border spacing to content
    When New a writer document
    Then New successfully
    When insert a table and set all table cell border spacing to content
    Then setting successfully
    When save to odt and close and reopen to check the table cell border spacing to content
    Then setting as step2
    When save to doc and close and reopen to check the table cell spacing to content
    Then setting as step 2
    When close AOO
    Then close successfully

  Scenario: Check OOXML support with Crawl From Right Direction Effect Animation
    Given Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Crawl0030.pptx from svn in MS PowerPoint 2007
    And Play it by main menu or press F5
    Then See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays the same between MS PowerPoint and AOO Impress
