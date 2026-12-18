# Csoport: 113
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-2001_Animation-Extrance-Fly_In_From_Right_Effect.html
# Teszt: AOOTest-1988_Input_Data_In_Table.html
# Teszt: AOOTest-1867_Comments_bullet.html

Feature: OOXML Support Verification in AOO

  Scenario Outline: Verify animation effect and document compatibility
    Given a sample document "<filename>" located at "<path>"
    When I open the document in the original Microsoft application and observe the effect
    And I open the document in AOO
    Then the document should open successfully
    And playing the document in AOO should display the same effect as in the original application

    Examples:
      | filename                          | path                                                                                                                  |
      | FFCMS2007FFCSD_Animation_Fly0030.pptx   | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |
      | FFCMS2007FFCSD_Animation_Diamond0010.pptx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis |

  Scenario: Verify OOXML comments bullet support
    Given a sample document "FFCMS2007FFCSW_Comment_bullets0000.docx" located at "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/"
    When I open the document in MS Word 2007
    And I open the document in AOO Writer
    Then the document should open successfully
    And the bullet text in the comment should display the same in AOO Writer as in MS Word 2007
