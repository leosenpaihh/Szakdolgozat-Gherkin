# Csoport: 26
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1853_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Half_Spin_Amount_Effect.html
# Teszt: AOOTest-311_CoreFunctionFilter-Auto_Filter-Top_10with_chart.html
# Teszt: AOOTest-1787_Animation-Emphasis-Basic-Object_Color_Effect.html

Feature: OOXML and Core Functionality Verification

Scenario Outline: Verify Animation Emphasis effects in AOO
  Given I have access to the sample document "<filename>" from the SVN repository
  When I open the document in AOO
  Then the document should open successfully
  And the animation effect should display the same as in MS PowerPoint when played

  Examples:
    | filename                                |
    | FFCMS2007FFCSD_Animation_Spin0020.pptx  |
    | FFCMS2007FFCSD_Animation_ 45.pptx       |

Scenario: Verify Top 10 Auto Filter functionality with charts
  Given I have a spreadsheet document
  When I input a list of at least 20 numbers with a label in the first cell
  And I select the data range and insert a chart
  And I select the data range again
  And I apply Auto Filter from the Data menu
  And I click the filter icon and select Top 10
  Then only the top 10 numbers should be displayed
  And the chart should only display the top 10 data objects
