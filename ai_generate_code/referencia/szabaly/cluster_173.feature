# Cluster: 173
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 173

# Source: AOOTest-298_Chart_Dialog_Cancel_Back.html
    Scenario: AOOTest-298 Chart Dialog Cancel Back
        Given Launch application and create a SC document.
        When Input some data in several columns and rows
        When Select the data, and click menu 'insert-)Chart' or Create chart icon on tool bar
        When Select a chart type and click next button
        When Click Back button
        When Click Cancel button
        Then Dialog closed correctly.
