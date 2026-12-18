# Csoport: 60
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1999_Animation-Extrance-Fly_In_From_Bottom_Effect.html
# Teszt: AOOTest-1946_Cross_reference_figure.html

Feature: OOXML Support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML support with specific features
    When I open the sample document "<document>" in "<application>"
    And I play it by the main menu (or press F5)
    Then I should see the same animation effect as in "<reference_application>"
    And I can open it successfully in AOO
    And I play it again by the main menu (or press F5)
    Then it displays the same between "<reference_application>" and AOO

  Examples:
    | document                                                        | application          | reference_application  |
    | FFCMS2007FFCSD_Animation_Fly0010.pptx                          | MS PowerPoint 2007   | MS PowerPoint          |
    | MS2007FFCSW_CrossReference_Bookmark0000.docx                  | MS Word 2007        | MS Word               |
