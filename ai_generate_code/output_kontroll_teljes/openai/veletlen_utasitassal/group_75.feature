# Csoport: 75
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-404_FunctionUse_mouse_pick_up_date_area_00091.html
# Teszt: AOOTest-1962_Footnotes_Endnotes_column.html

Feature: Functionality Testing

  Background:
    Given the application is launched successfully

  Scenario Outline: Test document creation and validation
    When "<action>" 
    Then "<expected_result>"

    Examples:
      | action                                                                                                                   | expected_result                                     |
      | New a SC document.                                                                                                     | Document is created successfully.                   |
      | Click 'Data-)Validity...'.                                                                                            | 'Validity' dialog pop up.                           |
      | Switch to 'Criteria' tab, select 'Cell range' from 'Allow' then put mouse focus into 'Value' Field                     | The Validity-Reference Dialog should presentation as a modeless dialog. |
      | Click the cell ranges outside the dialog, press mouse left button, and drag mouse slips over the target cell range       | Hover indicate show as the red solid line           |
      | Release mouse left button when complete the selection of the target cell.                                             | Hover indicate show as the blue solid line          |
      | Keeping mouse cursor outside the 'Validity' dialog, press mouse left button, and drag mouse slips over other cell range | Hover indicate show as the red solid line           |
      | Release mouse left button when complete the selection of the target cell.                                             | Hover indicate show as the blue solid line          |
      | Manual                                                                                                                 | Importance:                                         |

  Scenario: Check OOXML (MS Word) support with feature Footnotes & Endnotes (column)
    Given the user has an apache.org account   
    When Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn in MS Word 2007  
    Then It can be opened successfully
    And Open it in AOO  
    Then It displays same between MS Word and AOO Writer
