# Csoport: 4
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html
# Teszt: AOOTest-739_Adjust_chart_Chart_type_Bar_Normal.html
# Teszt: AOOTest-741_Adjust_chart_Chart_type_Column_3D.html
# Teszt: AOOTest-1813_Text_background_color.html
# Teszt: AOOTest-1967_Footnotes_Endnotes_NumberFormat.html
# Teszt: AOOTest-737_Adjust_chart_Chart_type_Area.html

Feature: List Style and Chart Adjustments

Background:
  Given I launch Apache OpenOffice and create a new writer document

Scenario: Export and import list style with added paragraph style
  When I input some text and enable "style list" by "F11"
  And I switch to "Numbering styles" type and select "Numbering list 4"
  Then I can select the style successfully
  When I click "Modify..." button in the style list box
  And the "Numbering styles" dialog pops up
  And I switch to "options" tab and click "level 8"
  Then the "paragraph style" is enabled
  When I select "heading2" as the paragraph style and click "ok"
  Then the paragraph style is applied
  When I switch to "paragraph styles" in the style type box
  And apply the selected paragraph style to the text
  Then it applies successfully
  When I save to odt file and reopen it with AOO
  Then the paragraph style is the same as the setting

Scenario: Adjust chart type to Bar
  When I create a spreadsheet document and input data
  And I select a range from the data then click Insert->Chart
  And I click Finish button to create a chart on the selected range
  When I double-click the chart to enter edit mode
  Then I click Layout->Chart Type
  And the Chart Type dialog pops up
  And I check 'Bar' in the left panel
  Then Bar type is displayed in the right panel
  When I select one type in the type list
  Then the chart changes to the selected normal type
  When I click OK
  And I save and close the document then re-open
  Then the chart setting is not lost

Scenario: Adjust chart type to Column 3D
  When I create a spreadsheet document and input data
  And I select a range from the data then click Insert->Chart
  And I click Finish button to create a chart on the selected range
  When I double-click the chart to enter edit mode
  Then I click Layout->Chart Type
  And the Chart Type dialog pops up
  And I check 'Column' in the left panel
  Then Column type is displayed in the right panel
  When I select one type in the type list
  Then the chart changes to the selected 3D type
  When I change the 3D Look to Simple or Realistic
  Then the chart changes to the setting
  When I change the 3D Look Shape
  Then the chart changes to the setting
  When I click OK
  And I save and close the document then re-open
  Then the chart setting is not lost

Scenario: Check OOXML support for Text Background Color
  When I open the sample document FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx in MS Word 2007
  And I open it in AOO
  Then it can be opened successfully
  When I check the character styles
  Then it displays the same between MS Word and AOO Writer

Scenario: Check OOXML support for Footnotes and Endnotes NumberFormat
  When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
  And I open it in AOO
  Then it can be opened successfully
  When I check the bookmark as cross reference
  Then it displays the same between MS Word and AOO Writer

Scenario: Adjust chart type to Area
  When I create a spreadsheet document and input data
  And I select a range from the data then click Insert->Chart
  And I click Finish button to create a chart on the selected range
  When I double-click the chart to enter edit mode
  Then I click Layout->Chart Type
  And the Chart Type dialog pops up
  And I check 'Area' in the left panel
  Then Area type is displayed in the right panel
  When I select one type in the type list
  Then the chart changes to the selected Area type
  When I check the option '3D Look'
  Then the chart changes to the setting
  When I click OK
  And I save and close the document then re-open
  Then the chart setting is not lost
