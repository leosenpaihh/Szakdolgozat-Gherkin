# Csoport: 113
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-2001_Animation-Extrance-Fly_In_From_Right_Effect.html
# Teszt: AOOTest-1988_Input_Data_In_Table.html
# Teszt: AOOTest-1867_Comments_bullet.html

Feature: AOO Animation and Comments Support

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: AOOTest-2001 - Check OOXML (MS PowerPoint) support with Fly In From Right Effect Entrance Animation
    Given I open the sample document FFCMS2007FFCSD_Animation_Fly0030.pptx from svn in MS PowerPoint 2007
    When I play it by the main menu (or press F5)
    Then I should see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by the main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1988 - Input Data In Table
    Given I open the sample document FFCMS2007FFCSD_Animation_Diamond0010.pptx from svn in MS PowerPoint 2007
    When I play it by the main menu (or press F5)
    Then I should see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by the main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1867 - Check OOXML (MS Word) support with Comments (bullet)
    Given I open the sample document FFCMS2007FFCSW_Comment_bullets0000.docx from svn in MS Word 2007
    When I check the attached screenshot
    Then I can see the document
    When I open it in AOO
    Then it can be opened successfully
    When I check the bullet text in comment in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer
