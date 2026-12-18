# Csoport: 113
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-2001_Animation-Extrance-Fly_In_From_Right_Effect.html
# Teszt: AOOTest-1988_Input_Data_In_Table.html
# Teszt: AOOTest-1867_Comments_bullet.html

Feature: OOXML Support Verification in AOO

  Scenario: AOOTest-2001 Check OOXML support with Fly In From Right Entrance Animation Effect
    Given I have an apache.org account to access the sample document
    When I open the sample document FFCMS2007FFCSD_Animation_Fly0030.pptx from svn in MS PowerPoint 2007
    And I play the presentation and observe the animation effect
    And I open the document in AOO
    Then it should open successfully
    And playing the presentation in AOO Impress should display the same animation effect as MS PowerPoint

  Scenario: AOOTest-1988 Check OOXML support with Diamond Animation Effect
    When I open the sample document FFCMS2007FFCSD_Animation_Diamond0010.pptx from svn in MS PowerPoint 2007
    And I play the presentation and observe the animation effect
    And I open the document in AOO
    Then it should open successfully
    And playing the presentation in AOO Impress should display the same animation effect as MS PowerPoint

  Scenario: AOOTest-1867 Check OOXML support with Comments bullet
    Given I have an apache.org account to access the sample document
    When I open the sample document FFCMS2007FFCSW_Comment_bullets0000.docx from svn in MS Word 2007
    And I open the document in AOO
    Then it should open successfully
    And the bullet text in the comment should display the same in AOO Writer as it does in MS Word
