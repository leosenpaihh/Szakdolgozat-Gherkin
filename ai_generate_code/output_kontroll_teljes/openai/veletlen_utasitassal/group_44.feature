# Csoport: 44
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-89_Manual_Breaks_-_Page_break.html
# Teszt: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
# Teszt: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html

Feature: AOO Test Cases

  Background:
    Given the application is Open AOO

  Scenario Outline: Test page break insert and delete
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                           | expected_result                                           |
      | Start AOO Writer                                                                  | Start Successfully.                                     |
      | Input some text with page break followed, such as "Page1" + [page break]        | Input successfully, the document will has many pages, every page has content "Page[N]". |
      | Move cursor on the end page content, press Delete to delete the page break       | Page break was deleted, string in next page come to the end of the page ahead of it. |
      | Save it as ODT file                                                               | page break can be inserted and deleted successfully.    |
      | Save it as DOC file                                                               | page break can be inserted and deleted successfully.    |

  Scenario: Verify strikethrough effects in cell properties
    When a new spreadsheet is created
    Then the spreadsheet should be successfully created
    When input data into a cell, then select the cell
    Then <result>
    
    Examples:
      | result                                                       |
      | the 'Format Cells' dialog is active on Font Effects tab    |
      | Preview in preview field should update                      |
      | strikethrough is applied properly                           |
      | Undo and redo should perform properly                       |
      | strikethrough should be saved properly                      |

  Scenario: Export and import list style with added paragraph style
    When launching Apache OpenOffice and creating a new writer document
    Then the document should be created successfully
    When inputting some text and enabling "style list" by "F11", switching to "Numbering styles" type, and selecting "Numbering list 4"
    Then <result>
    
    Examples:
      | result                                                       |
      | can select it                                              |
      | the "paragraph style" enabled                              |
      | the paragraph style is applied                             |
      | apply successfully                                         |
      | same with setting in step 4                               |
