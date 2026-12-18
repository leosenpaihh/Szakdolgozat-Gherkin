# Csoport: 56
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-306_UI_wording_Context_Menu_SC_Right_click_a_chart.html
# Teszt: AOOTest-798_UI_wording_Context_Menu_SW_Right_click_a_chart.html

Feature: Context menu UI wording for charts

  Scenario Outline: Verify context menu UI wording when right-clicking a chart
    Given a new <document_type>
    And a chart is inserted into the document
    When the user right-clicks the selected chart in non-edit mode
    Then the context menu should display the expected UI wording

    Examples:
      | document_type |
      | SC            |
      | SW            |
