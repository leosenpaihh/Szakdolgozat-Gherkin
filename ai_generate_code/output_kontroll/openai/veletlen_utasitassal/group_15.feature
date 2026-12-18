# Csoport: 15
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-96_Table-RepeatHeading.html
# Teszt: AOOTest-1823_Animation-Emphasis-Basic-Line_Color_Effect.html
# Teszt: AOOTest-1825_Columns_two_and_left.html

Feature: Test OOXML Support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Test OOXML support with different features in AOO
    When I open the sample document "<document>" in "<application>"
    Then it can be opened successfully
    When I "<action>"
    Then "<result>"

    Examples:
      | document                                               | application        | action                                                                         | result                                                               |
      | FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx    | MS PowerPoint 2007 | Play it by main menu (or press F5) and see animation effect                   | It displays the same between MS PowerPoint and AOO Impress           |
      | FFCMS2007FFCSW_Columns_paragraph0000.docx            | MS Word 2007      | Check the following column presets in step 1 and step 2                        | It displays the same between MS Word and AOO Writer                  |

  Scenario: Set table first row as repeat heading
    When I open AOO
    And I create a new writer document
    Then it is created successfully
    When I insert a table and set the first row as repeating heading
    Then it is set successfully
    When I save to ODT, close, and reopen to check the table heading
    Then the first row is repeating heading as in the previous step
    When I close AOO
    Then it is closed successfully
