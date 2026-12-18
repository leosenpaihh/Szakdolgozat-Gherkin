# Csoport: 70
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-303_Create_Column_Chart_in_SC.html
# Teszt: AOOTest-1778_Animation-Emphasis-Basic-Change_Font_Effect.html

Feature: Create Column Chart in SC

Scenario: Create and modify Column Chart
Given I have launched the application and created a SC document
And I have input data in several columns and rows
When I select the data and navigate to Insert then Chart and click Finish
Then a default Normal Column chart is created
When I double click the chart to enter edit mode
Then the chart is in edit mode
When I change the Chart Type from Column Stacked to Percent Stacked
Then the chart type is changed
When I open the Chart Type dialog and check 3D Look
And I choose Simple for 3D Look
And I select Box for Shape option
Then a Simple Box chart is created
When I select Cylinder for Shape option
Then a Simple Cylinder chart is created
When I select Cone for Shape option
Then a Simple Cone chart is created
When I select Pyramid for Shape option
Then a Simple Pyramid chart is created

Feature: Animation Emphasis Basic Change Font Effect

Scenario: Verify OOXML MS PowerPoint support for Change Font Emphasis Animation
Given I have the sample document FFCMS2007FFCSD_Animation_10.pptx
When I open the document in MS PowerPoint 2007
And I play the animation
Then I observe the animation effect
When I open the document in AOO
Then it is opened successfully
When I play the animation in AOO Impress
Then it displays the same animation effect as in MS PowerPoint
