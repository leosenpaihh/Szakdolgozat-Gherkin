# Csoport: 126
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-370_Data-Subtotals_Page_break_between_groups.html
# Teszt: AOOTest-1876_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Two_Spins_Amout_Effect.html

Feature: Spreadsheet Subtotals and Animation Emphasis Support

Scenario: Create spreadsheet subtotals with page breaks between groups
Given a spreadsheet document is created
And the user selects the area in the sheet to calculate subtotals for
When the user clicks Data then Subtotals
Then the Subtotals dialog appears
When the user selects the group by column in the Group By box
And the user selects the columns in the Calculate subtotals for box
And the user selects the calculation function in the Use function box
And the user clicks the Option tab page
And the user selects the Page break between groups check box
And the user clicks the OK button
Then the subtotal result is displayed in hierarchy according to the group options
And a blue page break line is inserted after each group of subtotaled data

Scenario: Verify Clockwise Two Spins Basic Emphasis Animation Effect
Given a sample document FFCMS2007FFCSD_Animation_Spin0040.pptx is obtained
When the user opens the document in AOO
Then the document opens successfully
When the user plays the animation by the main menu or by pressing F5
Then it displays the same animation effect as in MS PowerPoint
