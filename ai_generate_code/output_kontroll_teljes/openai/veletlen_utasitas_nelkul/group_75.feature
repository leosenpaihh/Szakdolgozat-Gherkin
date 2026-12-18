# Csoport: 75
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-404_FunctionUse_mouse_pick_up_date_area_00091.html
# Teszt: AOOTest-1962_Footnotes_Endnotes_column.html

Feature: Functionality Testing

  Background:
    Given the application is launched successfully

  Scenario: Mouse pick up date area
    When I create a new SC document
    Then the document is created successfully
    When I click 'Data-)Validity...'
    Then the 'Validity' dialog pop up
    When I switch to the 'Criteria' tab, select 'Cell range' from 'Allow' then put mouse focus into 'Value' Field
    Then the Validity-Reference Dialog should presentation as a modeless dialog
    When I click the cell ranges outside the dialog, press mouse left button, and drag mouse slips over the target cell range (eg: “$A.$C$12:$E$15”)
    Then hover indicate show as the red solid line
    When I release mouse left button when complete the selection of the target cell
    Then hover indicate show as the blue solid line
    When I keep mouse cursor outside the 'Validity' dialog, press mouse left button, and drag mouse slips over other cell range (eg: “$A.$H$8:$I$11”)
    Then hover indicate show as the red solid line
    When I release mouse left button when complete the selection of the target cell
    Then hover indicate show as the blue solid line

  Scenario: Check OOXML Footnotes and Endnotes support
    Given I need an apache.org account to get the sample document
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn
    Then it can be opened successfully
    When I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer
