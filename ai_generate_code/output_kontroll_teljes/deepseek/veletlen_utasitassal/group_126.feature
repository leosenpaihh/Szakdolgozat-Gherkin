# Csoport: 126
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-1876_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Two_Spins_Amout_Effect.html

Feature: Subtotals and Animation Support

Scenario Outline: Data Subtotals with page break between groups
  Given a spreadsheet document is created
  When I select the area "<area>" in the sheet that I want to calculate subtotals for
  And I click "Data -> Subtotals"
  Then the "Subtotals" dialog appears
  When I select the column "<group_by>" in the "Group By" box
  And I select the check boxes for the columns "<subtotal_columns>" in the "Calculate subtotals for" box
  And I select the function "<function>" in the "Use function" box
  And I click the "Option" tab page and select the "Page break between groups" check box
  And I click the "OK" button
  Then the subtotal result is displayed in hierarchy according to the group options
  And a blue page break line is inserted after each group of subtotaled data
  But there is no page break between each last subtotaled data of current level and its upper level

Examples:
  | area | group_by | subtotal_columns | function |
  | A1:D10 | Category | Sales | Sum |

Scenario: Animation Emphasis Spin Clockwise Direction Two Spins Amount Effect
  Given I open the sample document "FFCMS2007FFCSD_Animation_Spin0040.pptx" in MS PowerPoint 2007
  When I play it by main menu or press F5
  Then I see the animation effect
  Given I open the sample document "FFCMS2007FFCSD_Animation_Spin0040.pptx" in AOO
  Then it can be opened successfully
  When I play it by main menu or press F5
  Then it displays the same between MS PowerPoint and AOO Impress
