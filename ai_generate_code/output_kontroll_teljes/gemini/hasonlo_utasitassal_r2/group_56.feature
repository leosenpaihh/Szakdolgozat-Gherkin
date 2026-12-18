# Csoport: 56
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-306_UI_wording_Context_Menu_SC_Right_click_a_chart.html
# Teszt: AOOTest-798_UI_wording_Context_Menu_SW_Right_click_a_chart.html

Feature: Chart context menu wording validation

Scenario Outline: Verify context menu UI wording for charts
Given a new <document_type>
And a chart is inserted into the document
When I right click the selected chart in non-edit mode
Then the context menu UI wording should be verified

Examples:
| document_type |
| SC            |
| SW            |
