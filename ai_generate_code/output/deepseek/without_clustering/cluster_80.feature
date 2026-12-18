# Cluster: 80
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-809_Create_a_Pie_chart_with_custom_settings.html
Feature: Create a Pie chart with custom settings

Scenario: Create a Pie chart with custom settings, check the settings and display, and save the document
  Given New a SC document, input some data
  Then Document create successfully
  When Insert a Pie chart with custom settings
  Then Insert successfully
  When Check the settings and chart display
  Then All correct
  When Save the document and reload the document, check the settings and chart display again.
  Then Save and reload document successfully, all settings and display correct

# Source: AOOTest-1569_create_a_pie_chart_with_custom_settings.html
Feature: Create a pie chart with custom settings

  Scenario: Create a pie chart with custom settings and verify display and save
    Given new a SC document, input some data
    Then documente create successfully
    When Insert a pie chart with custom settings
    Then insert successfully
    When check the settings and chart display
    Then All correct
    When Save the document and reload it, check the settings and chart display again.
    Then save and reload document successfully, all settings and display correct

