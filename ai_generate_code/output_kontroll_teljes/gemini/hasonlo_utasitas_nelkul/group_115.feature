# Csoport: 115
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-308_KeyBoardChart_AsianTypography.html
# Teszt: AOOTest-309_KeyBoardChart_Include_value_hidden.html

Feature: Keyboard accessibility for chart formatting settings

Scenario: Verify Asian Typography settings in chart title formatting via keyboard
Given I have created a spreadsheet document with data
And I have created a chart from the data
And I have inserted a title for the chart
When I enter chart edit mode by double clicking
And I select the chart title
And I open the context menu and select format title
And I navigate to the Asian Typography page
And I press tab or Alt+s
Then the checkbox Apply spacing between Asian, Latin and Complex text cells should be selectable
And JAWS should announce the UI element properly

Scenario: Verify Include values from hidden cells setting in data series via keyboard
Given I have created a spreadsheet document with data
And I have created a chart from the data
When I enter chart edit mode by double clicking
And I select a data series
And I open the context menu and select Format data series
And I navigate to the Options tab
And I press Alt+V
Then the checkbox Include values from hidden cells should be selected
And I press tab
And the checkbox Include values from hidden cells should be selectable
And JAWS should announce the UI element properly
