# Csoport: 56
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-101_Table-TableBorderSpacingtoContent.html
# Teszt: AOOTest-1976_Animation-Extrance-Crawl_From_Right_Direction_Effect.html

Feature: Table border spacing to content
  Scenario: Set table border spacing to content and verify after save and reopen
    Given Open Aoo
    When New a writer document
    Then New successfully
    When insert a table,set all table cell border spacing to content
    Then setting successfully
    When save to odt,close and reopen to check the table cell border spacing to content
    Then setting as step2
    When save to doc,close and reopen to check the table cell spacing to content
    Then setting as step 2
    When close AOO
    Then close successfully

Feature: OOXML Crawl From Right Direction Effect Extrance Animation
  Scenario: Check OOXML support with Crawl From Right Direction Effect Extrance Animation Effect
    Given Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Crawl0030.pptx from svn in MS PowerPoint 2007 ,Play it by main menu (or press F5) and See animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress
