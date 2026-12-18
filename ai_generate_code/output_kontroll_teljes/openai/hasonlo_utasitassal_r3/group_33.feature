# Csoport: 33
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-89_Manual_Breaks_-_Page_break.html
# Teszt: AOOTest-51_Manual_Breaks_-_Line_break.html

Feature: AOO Writer Breaks Management

  Background:
    Given the user has opened AOO Writer

  Scenario Outline: Inserting and deleting breaks
    When <action>
    Then <result>

  Examples:
    | action                                                   | result                                           |
    | Input some text with page break followed, such as "Page1" + [page break] | Input successfully, the document will have many pages, every page has content "Page[N]". |
    | Move cursor on the end page content, press Delete to delete the page break | Page break was deleted, string in next page comes to the end of the page ahead of it. |
    | Save it as ODT file.                                   | page break can be inserted and deleted successfully. |
    | Save it as DOC file                                    | page break can be inserted and deleted successfully. |

  Scenario Outline: Inserting and deleting line breaks
    When <action>
    Then <result>

  Examples:
    | action                                                   | result                                           |
    | Input some text with line break followed, such as "Line1" + [line break] | Input successfully, the document will look like: |
    | Move cursor on the end of a line, press Delete to delete the line break | Line break was deleted, string in next line comes to the end of the line ahead of it. |
    | Save it as ODT file.                                   | line break can be inserted and deleted successfully. |
    | Save it as DOC file                                    | line break can be inserted and deleted successfully. |
