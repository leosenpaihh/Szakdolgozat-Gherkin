# Csoport: 52
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-2013_Form_CheckBoxFormField.html
# Teszt: AOOTest-1937_Animation-Extrance-Blinds_Horizontal_Direction_Effect.html
# Teszt: AOOTest-76_TOCSettings-MaxOutlineLevels.html

Feature: OOXML Support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML support with different document types
    When I open the sample document "<sample_document>" in "<software>"
    Then it can be opened successfully
    And I check the "<check_item>"
    Then "<check_result>"

  Examples:
    | sample_document                                   | software           | check_item                                                      | check_result                                             |
    | FFCMS2007FFCSW_Comments_Macro.docx               | MS Word 2007      | the comments for macro to see display and usage                | It displays and acts same between MS Word and AOO Writer |
    | FFCMS2007FFCSD_Animation_Blinds0010.pptx        | MS PowerPoint 2007| play animation effect                                            | It displays same between MS PowerPoint and AOO Impress   |

  Scenario: Verify TOC with max outline levels
    When I download the sample file locally
    And I start AOO and open the sample file
    Then the sample file was opened successfully
    And I check the TOC in the first page
    Then the TOC in AOO is same as that in MS Word 2003
    When I save it as DOC format
    Then save as successfully
    When I close the new saved DOC file
    And I repeat the previous steps for the new saved DOC file in AOO
    Then I get the same result as corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well, same as the original doc file in MS Word 2003
    When I open the original sample file in AOO writer
    Then the sample file was opened successfully
    When I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is same as that in MS Word 2003
