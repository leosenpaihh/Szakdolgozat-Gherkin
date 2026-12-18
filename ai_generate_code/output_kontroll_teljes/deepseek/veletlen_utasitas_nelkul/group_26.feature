# Csoport: 26
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1853_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Half_Spin_Amount_Effect.html
# Teszt: AOOTest-311_CoreFunctionFilter-Auto_Filter-Top_10with_chart.html
# Teszt: AOOTest-1787_Animation-Emphasis-Basic-Object_Color_Effect.html

Feature: OOXML Animation and Filter Test Cases

  Scenario: AOOTest-1853 Animation Emphasis Basic Spin Clockwise Direction Half Spin Amount Effect
    Given need apache.org account to get sample document
    When open the sample document FFCMS2007FFCSD_Animation_Spin0020.pptx from svn in MS PowerPoint 2007
    And play it by main menu or press F5
    Then see animation effect
    When open it in AOO
    Then it can be opened successfully
    When play it by main menu or press F5
    Then it displays same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-311 CoreFunctionFilter Auto Filter Top 10 with chart
    Given create a spreadsheet document
    When input a list of numbers at least 20 numbers in a column and a label in the first cell of the data range
    And select all of them
    And select Insert Chart
    Then chart is created successfully
    When select all data range again
    And click the menu Data Filter Auto Filter
    Then a small icon button is added at the top right corner of the first cell of the list
    When click the icon button and select Top 10 in the popped list box
    Then only the numbers in top 10 are displayed and only data objects in top 10 are displayed in chart

  Scenario: AOOTest-1787 Animation Emphasis Basic Object Color Effect
    Given need apache.org account to get sample document
    When open the sample document FFCMS2007FFCSD_Animation_45.pptx from svn in MS PowerPoint 2007
    And play it by main menu or press F5
    Then see animation effect
    When open it in AOO
    Then it can be opened successfully
    When play it by main menu or press F5
    Then it displays same between MS PowerPoint and AOO Impress
