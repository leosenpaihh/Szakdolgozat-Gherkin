# Cluster: 80
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 80

# Source: AOOTest-809_Create_a_Pie_chart_with_custom_settings.html
    Scenario: AOOTest-809 Create a Pie chart with custom settings
        Given New a SC document, input some data
        When Insert a Pie chart with custom settings
        When Check the settings and chart display
        When Save the document and reload the document, check the settings and chart display again.
        Then Save and reload document successfully, all settings and display correct

# Source: AOOTest-1569_create_a_pie_chart_with_custom_settings.html
    Scenario: AOOTest-1569 create a pie chart with custom settings
        Given new a SC document, input some data
        When Insert a pie chart with custom settings
        When check the settings and chart display
        When Save the document and reload it, check the settings and chart display again.
        Then save and reload document successfully, all settings and display correct
