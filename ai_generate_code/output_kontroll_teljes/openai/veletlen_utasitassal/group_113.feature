# Csoport: 113
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-2001_Animation-Extrance-Fly_In_From_Right_Effect.html
# Teszt: AOOTest-1988_Input_Data_In_Table.html
# Teszt: AOOTest-1867_Comments_bullet.html

Feature: OOXML Support Tests

  Background:
    Given the necessary documents are available in the repository

  Scenario Outline: Check animation effects in AOO
    When I open the sample document "<document>" in MS PowerPoint 2007
    Then I play it by main menu (or press F5) and see the animation effect
    And I open it in AOO
    Then it can be opened successfully
    And I play it by main menu (or press F5)
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

    Examples:
      | document                                              |
      | FFCMS2007FFCSD_Animation_Fly0030.pptx                |
      | FFCMS2007FFCSD_Animation_Diamond0010.pptx            |

  Scenario: Check comments bullet functionality in AOO
    When I open the sample document FFCMS2007FFCSW_Comment_bullets0000.docx in MS Word 2007
    Then I can see the attached screenshot
    And I open it in AOO
    Then it can be opened successfully
    And I check the bullet text in comment in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer
