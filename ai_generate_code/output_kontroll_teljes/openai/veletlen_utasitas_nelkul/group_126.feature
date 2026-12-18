# Csoport: 126
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-1876_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Two_Spins_Amout_Effect.html

Feature: Subtotals in Spreadsheet Document

  Background: 
    Given I have a spreadsheet document

  Scenario: Create a spreadsheet document with subtotals
    When I select the area in the sheet that I want to calculate subtotals for
    And I click 'Data - Subtotals'
    Then the 'Subtotals' dialog appears
    When I select the column that I want to add the subtotals to in the 'Group By' box
    And I select the check boxes for the columns containing the values that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function that I want to use to calculate the subtotals in the 'Use function' box
    When I click the 'Option' tab page
    And I select the 'Page break between groups' check box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the group options
    And a blue page break line is inserted after each group of subtotaled data
    But there is no page break between each last subtotaled data of current level and its upper level

Feature: Animation Emphasis in AOO PowerPoint

  Background: 
    Given I have an apache.org account to get the sample document

  Scenario: Check OOXML support with Spin Clockwise Direction Animation
    When I open the sample document from svn in MS PowerPoint 2007
    And I play it by the main menu or press F5
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress
