# Csoport: 66
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-244_Graphic_Bullet-complext.html
# Teszt: AOOTest-664_TOC_-_Create_from_-_Outline.html

Feature: Document Import and Bullet Management

  Background:
    Given the AOO application is launched

  Scenario Outline: Importing and managing graphic bullets in a document
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                  | expected_result                                       |
      | open the sample file                                                                   | can open the sample file                            |
      | Go to page 8, check the complex graphic bullet                                          | it should be same with MS 2003 office              |
      | select some graphic bullet and modify to other format graphic bullet                   | bullet will be modified correctly                   |
      | select one graphic bullet, and delete it                                                | can delete successfully                             |
      | insert some text between two line text which have different graphic bullets            | bullet will be added automatically beyond this text |
      | select some complex bullets and increase indent many times, and then decrease indent many times | can increase/decrease indent correctly              |
      | undo all previous steps, then redo all previous steps                                   | redo/undo correctly                                 |
      | save the sample file in *.doc type, and reopen it with AOO                            | can open it, and all graphic bullet is shown correctly |
      | save the sample file in *.odt type, and reopen it with AOO                            | can open it, and all graphic bullet is shown correctly |

Feature: Creating Table of Contents from Document Outline

  Background:
    Given a new text document is created

  Scenario Outline: Inserting Table of Contents
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                         | expected_result                               |
      | Input 3 paragraphs, apply Heading 1-3 style to them for each paragraph                         |                                               |
      | Select menu Insert -> Indexes and Tables -> Indexes and Tables in Index/Table tab              | Indexes and Tables dialog pops up           |
      | Check off Outline, OK                                                                          | TOC is inserted, 3 paragraphs are not in the TOC |
      | Reopen Indexes and Tables dialog by editing the TOC, check on Outline, OK                     | TOC is inserted, 3 paragraphs are in the TOC |
