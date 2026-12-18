# Cluster: 56
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 56

# Source: AOOTest-306_UI_wording_Context_Menu_SC_Right_click_a_chart.html
    Scenario: AOOTest-306 UI wording Context Menu SC Right click a chart
        Given New a SC.
        When Input a chart and right click the selected chart(not edit mode).
        When Check the UI wording.
        Then It should be:

# Source: AOOTest-798_UI_wording_Context_Menu_SW_Right_click_a_chart.html
    Scenario: AOOTest-798 UI wording Context Menu SW Right click a chart
        Given New a SW.
        When Input a chart and right click the selected chart(not edit mode).
        When Check the UI wording.
        Then It should be:
