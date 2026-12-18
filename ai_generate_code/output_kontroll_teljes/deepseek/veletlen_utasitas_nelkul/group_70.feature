# Csoport: 70
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-303_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-1778_Animation-Emphasis-Basic-Change_Font_Effect.html

Feature: Create Column Chart in SC
  Scenario: Create and modify a column chart in a spreadsheet document
    Given the application is launched and a SC document is created
    When I input data in several columns and rows
    And I select these data and from menu 'Insert-)Chart' and then click 'Finish' button
    Then a default Normal Column chart is created
    When I double click the chart to make sure it is in edit mode
    And I change Chart Type from 'Column Stacked' to 'Percent Stacked'
    Then the chart type is changed
    When in the Chart Type dialog I check '3D Look' and choose 'Simple' and select 'Box' for the 'Shape' option
    Then Simple Box is applied
    When I repeat the chart type selection and select 'Simple' and select 'Cylinder' and click 'OK'
    Then Simple Cylinder is applied
    When I repeat the chart type selection and select 'Simple' and select 'Cone' and click 'OK'
    Then Simple Cone is applied
    When I repeat the chart type selection and select 'Simple' and select 'Pyramid' and click 'OK'
    Then Simple Pyramid is applied

Feature: Animation Emphasis Basic Change Font Effect
  Scenario: Verify OOXML PowerPoint Change Font Basic Emphasis Animation Effect support
    Given the sample document FFCMS2007FFCSD_Animation_ 10.pptx is opened in MS PowerPoint 2007 and the animation effect is viewed by playing it
    When I open the sample document in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress
