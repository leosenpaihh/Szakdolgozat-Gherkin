# Csoport: 26
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1853_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Half_Spin_Amount_Effect.html
# Teszt: AOOTest-311_CoreFunctionFilter-Auto_Filter-Top_10with_chart.html
# Teszt: AOOTest-1787_Animation-Emphasis-Basic-Object_Color_Effect.html

Feature: Animation Emphasis and Spreadsheet Filter Support

Scenario: Verify OOXML Spin Clockwise animation effect support
Given I have an apache.org account
And I download the sample document FFCMS2007FFCSD_Animation_Spin0020.pptx from the svn repository
When I open the document in MS PowerPoint 2007 and play the animation
Then I open the same document in AOO Impress
And I play the animation and verify it displays the same as in MS PowerPoint

Scenario: Verify Top 10 Auto Filter functionality with charts
Given I have created a spreadsheet document
When I input at least 20 numbers with a label in a column
And I select the data range
And I select Insert then Chart
Then a chart is created successfully
When I select the data range again
And I click the Data then Filter then Auto Filter menu
Then a small icon button is added to the first cell of the list
When I click the icon button and select Top 10
Then only the top 10 numbers are displayed
And only the top 10 data objects are displayed in the chart

Scenario: Verify OOXML Object Color animation effect support
Given I have an apache.org account
And I download the sample document FFCMS2007FFCSD_Animation_45.pptx from the svn repository
When I open the document in MS PowerPoint 2007 and play the animation
Then I open the same document in AOO Impress
And I play the animation and verify it displays the same as in MS PowerPoint
