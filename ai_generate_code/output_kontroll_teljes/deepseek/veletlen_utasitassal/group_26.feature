# Csoport: 26
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1853_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Half_Spin_Amount_Effect.html
# Teszt: AOOTest-311_CoreFunctionFilter-Auto_Filter-Top_10with_chart.html
# Teszt: AOOTest-1787_Animation-Emphasis-Basic-Object_Color_Effect.html

Feature: OOXML Animation and AutoFilter Support

  Scenario: Spin Clockwise Direction Half Spin Amount Basic Emphasis Animation Effect
    Given an apache.org account is available to obtain the sample document
    And the sample document FFCMS2007FFCSD_Animation_Spin0020.pptx is obtained from svn
    When the sample document is opened in MS PowerPoint 2007
    And it is played by main menu or pressing F5
    Then the animation effect is observed
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Auto Filter Top 10 with Chart
    Given a spreadsheet document is created
    When a list of numbers with at least 20 numbers in a column and a label in the first cell of the data range are input and all of them are selected
    And Insert Chart is selected
    Then the chart is created successfully
    When all data range is selected again
    And the menu Data Filter Auto Filter is clicked
    Then a small icon button is added at the top right corner of the first cell of the list
    When the icon button is clicked and Top 10 is selected in the popped list box
    Then only the numbers in top 10 are displayed and only Data objects in top 10 are displayed in chart

  Scenario: Object Color Basic Emphasis Animation Effect
    Given an apache.org account is available to obtain the sample document
    And the sample document FFCMS2007FFCSD_Animation_45.pptx is obtained from svn
    When the sample document is opened in MS PowerPoint 2007
    And it is played by main menu or pressing F5
    Then the animation effect is observed
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress
