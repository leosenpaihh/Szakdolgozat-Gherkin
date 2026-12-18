# Csoport: 34
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-661_TOC_-_Background_-_Graphic.html
# Teszt: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html
# Teszt: AOOTest-89_Manual_Breaks_-_Page_break.html

Feature: Spreadsheet regular expression and TOC manipulation

  Background:
    Given the user has opened AOO application

  Scenario Outline: Test meta characters for spreadsheet regular expression in LOOKUP
    When <action>
    Then <expected_result>

    Examples:
      | action                                                         | expected_result                                                        |
      | Launch AOO application.                                        | AOO launched successfully.                                            |
      | Open ods sample file with AOO.                                | Sample file should be loaded successfully.                            |
      | Check actual results.                                         | Formulas with wildcard '*', '?', '^', '$', '+', '.', '\\', '(', '{', '|', ')', '}' can work correctly as expected result. |
      | Save the sample file as Excel file.                           | Not support.                                                         |

  Scenario Outline: Test TOC manipulation with graphics
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                           | expected_result                                           |
      | New a Text Document, input 3 paragraphs, apply Heading 1-3 style to them for each paragraph.    |                                                          |
      | Select menu Insert-)Indexes and Tables-)Indexes and Tables-)Background tab                     | Indexes and Tables dialog pops up                       |
      | Select Graphic from Background type,                                                             | TOC is inserted                                          |
      | Edit the TOC, select Background tab, select Area option, OK                                     | The background is covered by the stretched graphic       |
      | Edit the TOC, select Background tab, select Position option, click a position, such as Left, OK | Successfully                                             |

  Scenario Outline: Test nested table copy and paste functionality
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                              | expected_result                                        |
      | New a Text Document                                                                                |                                                        |
      | Create a table, create another table in a cell, input some data in inner table, and format the table |                                                        |
      | For inner table, select row(s), copy                                                               |                                                        |
      | Put cursor in first cell in another row in the inner table, paste                                   | These rows are pasted successfully                     |
      | Undo/Redo                                                                                           | Successfully                                           |
      | Put cursor in first cell in last row in the inner table, paste                                      | These rows are pasted successfully                     |
      | Undo/Redo                                                                                           | Successfully                                           |
      | Put cursor in middle cell in the inner table, paste                                               | The data is pasted from the cell, the data beyond the column are lost, the inner table does not add column for them. |
      | Undo/Redo                                                                                           | Successfully                                           |

  Scenario Outline: Test manual breaks for page insertion and deletion
    Given <description>
    When <action>
    Then <expected_result>

    Examples:
      | description                                                                                                              | action                                                      | expected_result                                          |
      | test page break can be inserted and deleted when saved as odt file, closed and reopened                                | Input some text with page break followed, such as "Page1" + [page break] | Input successfully, the document will has many pages, every page has content "Page[N]". |
      |                                                                                                                                  | Move cursor on the end page content, press Delete to delete the page break | Page break was deleted, string in next page come to the end of the page ahead of it. |
      |                                                                                                                                  | Save it as ODT file.                                        | page break can be inserted and deleted successfully.   |
      |                                                                                                                                  | Save it as DOC file                                          | page break can be inserted and deleted successfully.   |
