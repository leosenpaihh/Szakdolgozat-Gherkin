# Csoport: 153
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1838_Animation-Emphasis-Basic-Pluse_Effect.html
# Teszt: AOOTest-1776_Text_Direction.html
# Teszt: AOOTest-169_PureText-Hyperlink.html

Feature: AOO Test Cases for OOXML Support and Text Direction

  Background:
    Given I am logged in with an apache.org account

  Scenario: Verify Pluse Basic Emphasis Animation Effect in AOO
    Given I open the sample document FFCMS2007FFCSD_Animation_FlashBulb0010.pptx from svn in MS PowerPoint 2007
    When I play it by the main menu
    Then I should see the animation effect
    And I open it in AOO
    Then it can be opened successfully
    When I play it by the main menu in AOO
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Verify Text Direction in Cell Style in AOO
    Given I open the sample document MS2007FFCSC_CellStyle_TextDirection.xlsx from svn in MS Excel 2007
    Then I should see the attached screenshot
    And I open it in AOO
    Then it can be opened successfully
    When I check the text direction attributes in step 1 and step 2
    Then it displays the same between MS Excel and AOO Calc

  Scenario: Test Pure Text Hyperlink in AOO
    Given I open AOO
    When I create a new writer document
    Then it should be new successfully
    When I save to odt and close
    And I reopen to check the locale
    Then the default language should be en
    When I save to doc and close
    And I reopen to check the locale
    Then the default language should be en
    When I close AOO
    Then it should be closed successfully
