# Csoport: 34
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html
# Teszt: AOOTest-265_Extend_Cell_Cell_Comments_CopyPaste.html
# Teszt: AOOTest-1897_Comments_picture.html
# Teszt: AOOTest-1814_Text_direction.html

Feature: Jumping TOC and Cell Comments Functionality

  Background:
    Given a new document is opened

  Scenario Outline: Verify functionality of jumping TOC and cell comments
    When the user "<action>"
    Then "<expected_result>"

  Examples:
    | action                                                                            | expected_result                                          |
    | Input two paragraphs in page 1 and then two pages in page 2.                    | Assign correctly.                                       |
    | Assign the first paragraph to Heading 1 style and the second Heading 2 style.     | Assign correctly.                                       |
    | Click 'Insert-)Indexes and Table-)Indexes and Tables...'.                        | Insert Index/Table dialog pop up.                       |
    | Click OK button.                                                                  | A default Index and Table was inserted correctly.       |
    | Press Ctrl key and then click any part of the third TOC item.                   | It will jumping to the first paragraph of page 2.      |
    | Click any part of the fourth TOC item.                                           | There no jumping happened.                              |
    | Press Ctrl key and then click any part of the fourth item.                       | It will jumping to the second paragraph of page 2.     |
    | Create cell comment for one cell.                                                | Cell comment should be created and hid properly.       |
    | Select the cell and copy it.                                                     |                                                       |
    | Focus on another cell then paste.                                                | Cell comment should be pasted properly.                |
    | Repeat steps 2 to 4 several times.                                              | Undo and redo should perform properly.                 |
    | Save and close file.                                                             |                                                       |
    | Re-open the file.                                                                 | File should be saved properly.                         |

Feature: Comments and Text Direction Support in AOO

  Scenario Outline: Check OOXML support for comments and text direction
    Given the user opens "<document>"
    When the user verifies comments or text direction
    Then "<validation>"

  Examples:
    | document                                                                                                           | validation                                               |
    | FFCMS2007FFCSW_Comment_forPicture0000.docx                                                                               | It can be opened successfully                          |
    | Documents from text_direction sample documents in MS Word 2007                                                   | It displays same between MS Word and AOO Writer       |
