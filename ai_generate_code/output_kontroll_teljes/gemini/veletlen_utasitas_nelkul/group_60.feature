# Csoport: 60
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1999_Animation-Extrance-Fly_In_From_Bottom_Effect.html
# Teszt: AOOTest-1946_Cross_reference_figure.html

Feature: OOXML Support for Animation and Cross-Reference Features

  Scenario: AOOTest-1999 Check OOXML PowerPoint support with Fly In From Bottom entrance animation
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Fly0010.pptx from the Apache SVN repository
    When I open the document in AOO Impress
    Then it should open successfully
    And playing the animation by pressing F5 should display the same effect as seen in MS PowerPoint 2007

  Scenario: AOOTest-1946 Check OOXML Word support with cross-reference feature for figures
    Given I have access to the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the Apache SVN repository
    When I open the document in AOO Writer
    Then it should open successfully
    And the bookmark cross-reference displayed in AOO Writer should be the same as displayed in MS Word 2007
