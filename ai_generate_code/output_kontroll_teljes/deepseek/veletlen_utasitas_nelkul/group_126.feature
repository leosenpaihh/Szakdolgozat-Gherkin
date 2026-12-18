# Csoport: 126
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-1876_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Two_Spins_Amout_Effect.html

Feature: Subtotal and animation test cases

  Scenario: AOOTest-370 Data Subtotals Page break between groups
    Given a spreadsheet document is created
    When the area in the sheet that you want to calculate subtotals for is selected
    And 'Data-> Subtotals' is clicked
    Then the 'Subtotals' dialog appears
    When the column that you want to add the subtotals to is selected in the 'Group By' box
    And the check boxes for the columns containing the values that you want to subtotal are selected in the 'Calculate subtotals for' box
    And the function that you want to use to calculate the subtotals is selected in the 'Use function' box
    And the 'Option' tab page is clicked and the 'Page break between groups' check box is selected
    And the 'OK' button is clicked
    Then the subtotal result is displayed in hierarchy according to the group options and a blue page break line is inserted after each group of subtotaled data
    And there is no page break between each last subtotaled data of current level and its upper level

  Scenario: AOOTest-1876 Animation Emphasis Basic Spin Clockwise Direction Two Spins Amount Effect
    Given the sample document FFCMS2007FFCSD_Animation_Spin0040.pptx is opened in MS PowerPoint 2007 and played by main menu or F5 to see the animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress
