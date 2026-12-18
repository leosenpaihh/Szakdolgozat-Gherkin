# Csoport: 60
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1999_Animation-Extrance-Fly_In_From_Bottom_Effect.html
# Teszt: AOOTest-1946_Cross_reference_figure.html

Feature: OOXML Support in AOO

  Background:
    Given the user has an apache.org account to access sample documents

  Scenario: Check Fly In From Bottom Effect Extrance Animation Effect in AOO
    Given the user opens the sample document FFCMS2007FFCSD_Animation_Fly0010.pptx in MS PowerPoint 2007
    When the user plays the presentation by main menu or presses F5
    Then the animation effect should be displayed
    And the user opens the sample document in AOO
    Then it can be opened successfully
    When the user plays the presentation by main menu or presses F5 in AOO
    Then it displays the same animation effect as in MS PowerPoint

  Scenario: Check Cross Reference (figure) in AOO
    Given the user opens the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    When the user checks the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same with display in step 1
    And the user opens the sample document in AOO
    Then it can be opened successfully
    And it displays the same result between MS Word and AOO Writer
