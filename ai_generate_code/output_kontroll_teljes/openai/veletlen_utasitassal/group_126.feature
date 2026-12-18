# Csoport: 126
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-1876_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Two_Spins_Amout_Effect.html

Feature: Spreadsheet and Animation Functionality

Background:
  Given I have a spreadsheet document
  And I have Apache OpenOffice installed

Scenario Outline: Creating subtotals and verifying page breaks
  Given I select the area in the sheet that I want to calculate subtotals for
  When I click 'Data' - 'Subtotals'
  Then the 'Subtotals' dialog appears
  When I select "<group_by>" in the 'Group By' box
  And I select check boxes for "<calculate_subtotals_for>" in the 'Calculate subtotals for' box
  And I select "<function>" in the 'Use function' box
  And I select 'Page break between groups' in the 'Option' tab page
  And I click 'OK' button
  Then the subtotal result is displayed in hierarchy according to the group options
  And a blue page break line is inserted after each group of subtotaled data
  But there is no page break between each last subtotaled data of current level and its upper level

Examples:
  | group_by | calculate_subtotals_for | function   |
  | ColumnA  | ColumnB, ColumnC        | Sum        |

Scenario: Animating with Basic Emphasis Animation Effect
  Given I have a sample document FFCMS2007FFCSD_Animation_Spin0040.pptx
  When I open the sample document in MS PowerPoint 2007
  And I play it using the main menu or press F5
  Then I see the animation effect
  When I open the same document in Apache OpenOffice
  Then it can be opened successfully
  When I play it using the main menu or press F5
  Then it displays the same animation effect as in MS PowerPoint
