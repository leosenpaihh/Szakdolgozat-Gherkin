# Csoport: 75
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-404_FunctionUse_mouse_pick_up_date_area_00091.html
# Teszt: AOOTest-1962_Footnotes_Endnotes_column.html

Feature: Function use mouse pick up date area and OOXML footnotes endnotes column support

  Scenario: AOOTest-404 Function use mouse pick up date area
    Given Launch application
    Then Application is launched successfully
    When New a SC document
    Then Document is created successfully
    When Click 'Data->Validity...'
    Then 'Validity' dialog pop up
    When Switch to 'Criteria' tab, select 'Cell range' from 'Allow' then put mouse focus into 'Value' Field
    Then The Validity-Reference Dialog should presentation as a modeless dialog
    When Click the cell ranges outside the dialog, press mouse left button, and drag mouse slips over the target cell range
    Then Hover indicate show as the red solid line
    When Release mouse left button when complete the selection of the target cell
    Then Hover indicate show as the blue solid line
    When Keeping mouse cursor outside the 'Validity' dialog, press mouse left button, and drag mouse slips over other cell range
    Then Hover indicate show as the red solid line
    When Release mouse left button when complete the selection of the target cell
    Then Hover indicate show as the blue solid line

  Scenario: AOOTest-1962 Footnotes Endnotes column
    Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    When Check the bookmark as cross reference in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer
