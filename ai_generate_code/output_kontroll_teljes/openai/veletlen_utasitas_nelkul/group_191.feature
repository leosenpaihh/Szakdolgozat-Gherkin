# Csoport: 191
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
# Teszt: AOOTest-1978_Animation-Extrance-Credits_Effect.html
# Teszt: AOOTest-1821_Animation-Emphasis-Basic-Complementary_Color_Effect.html

Feature: AOO Test Cases

  Background:
    Given I have an apache.org account to get sample documents

  Scenario: Test Case 1 - Core Function Filter: Standard Filter Case sensitive
    Given I create a spreadsheet document
    And I input the following data in A1:C24: 
      | Month | 
      | Sales | Jan | 
      | 1200 | Jan | 
      | 1500 | Jan | 
      | 1800 | Jan | 
      | 1600 | Jan | 
      | 1200 | Jan | 
      | 1500 | Jan | 
      | 1800 | Feb |

  Scenario: Test Case 2 - Animation Entrance: Credits Effect
    Given I open the sample document FFCMS2007FFCSD_Animation_Credits0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When I play it by main menu (or press F5)
    Then I see the animation effect
    And I open it in AOO
    And it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Test Case 3 - Animation Emphasis: Complementary Color Effect
    Given I open the sample document FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When I play it by main menu (or press F5)
    Then I see the animation effect
    And I open it in AOO
    And it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress
