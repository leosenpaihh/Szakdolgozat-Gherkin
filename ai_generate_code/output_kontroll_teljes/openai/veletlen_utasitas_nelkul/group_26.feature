# Csoport: 26
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1853_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Half_Spin_Amount_Effect.html
# Teszt: AOOTest-311_CoreFunctionFilter-Auto_Filter-Top_10with_chart.html
# Teszt: AOOTest-1787_Animation-Emphasis-Basic-Object_Color_Effect.html

Feature: Animation and Filtering Functionality in AOO

  Background: 
    Given a user with an apache.org account to get sample documents

  Scenario: Check OOXML support for Spin Clockwise Direction Half Spin Amount Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0020.pptx is opened in MS PowerPoint 2007
    When the document is played by the main menu or by pressing F5
    Then the animation effect should be visible
    And the document is opened successfully in AOO
    When the document is played by the main menu or by pressing F5 in AOO
    Then it displays the same animation effect as in MS PowerPoint

  Scenario: Create a Top 10 Auto Filter with Chart
    Given a spreadsheet document is created
    When a list of numbers (at least 20) is input in a column with a label in the first cell
    And all data is selected
    And 'Insert -> Chart' is selected
    Then the chart is created successfully
    And all data is selected again
    And 'Data -> Filter -> Auto Filter' is clicked
    Then a small icon button is added at the top right corner of the first cell
    When the icon button is clicked and 'Top 10' is selected
    Then only the numbers in top 10 are displayed
    And only data objects in top 10 are displayed in the chart

  Scenario: Check OOXML support for Object Color Basic Emphasis Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_45.pptx is opened in MS PowerPoint 2007
    When the document is played by the main menu or by pressing F5
    Then the animation effect should be visible
    And the document is opened successfully in AOO
    When the document is played by the main menu or by pressing F5 in AOO
    Then it displays the same animation effect as in MS PowerPoint
