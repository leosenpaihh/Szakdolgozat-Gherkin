# Csoport: 20
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1815_Underline_color.html
# Teszt: AOOTest-738_Adjust_chart_Chart_type_Bar_3D_Look.html
# Teszt: AOOTest-1980_Animation-Extrance-Float_In_Float_Down_Direction_Effect.html
# Teszt: AOOTest-250_Graphic_Bullet-Export-Indent.html

Feature: OOXML Support and Document Behavior

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Check OOXML support with Underline Color feature in AOO
    Given I open the sample document "FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx" from svn
    When I open it in AOO
    Then it can be opened successfully
    And I check the character styles in both MS Word and AOO Writer
    Then the display is the same between MS Word and AOO Writer

  Scenario: Adjust Chart Type in a 3D Look in AOO
    Given I launch the application and create a spreadsheet document
    And I input data into the document
    When I select a range from the data and click "Insert" then "Chart"
    And I click the Finish button
    Then the chart is created on the selected range
    When I double-click the chart to enter chart edit mode
    And I click "Layout" then "Chart Type"
    Then the Chart Type dialog pops up
    And I check "Bar" in the left panel
    Then the Bar type is displayed in the right panel
    And I select one type in the type list
    Then the chart changes to the selected 3D type
    And I change the 3D Look to Simple or Realistic
    Then the chart changes to the setting
    And I change the 3D Look Shape
    Then the chart changes to the setting
    When I click OK
    And I save and close the document then re-open it
    Then the chart setting is not lost

  Scenario: Check OOXML support with Float In Float Down Direction Effect Animation in AOO
    Given I open the sample document "FFCMS2007FFCSD_Animation_Descend0010.pptx" from svn
    When I open it in AOO
    Then it can be opened successfully
    When I play it using the main menu or by pressing F5
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

  Scenario: Verify Graphic Bullets export to MS Word 2003
    Given I open the sample file with Symphony
    Then I can open it and all bullets display well
    When I go to page 6 and insert some text with increased indent 22 times
    Then a bullet will be added automatically beyond this text
    When I select some graphic bullet with increased indent 2 times and modify it to another graphic bullet format
    Then I can modify it successfully
    When I select some graphic bullet with increased indent 1 time and delete it
    Then I can delete successfully
    When I undo all previous steps and then redo all previous steps
    Then the undo/redo is successful
    When I save the sample file in *.doc type and then reopen it with Symphony
    Then I can reopen it and all graphic bullets display well
    When I close the sample file and reopen it with MS Word 2003
    Then I can reopen it and all graphic bullets display well
