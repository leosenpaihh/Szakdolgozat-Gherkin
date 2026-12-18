# Cluster: 173
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 173

# Source: AOOTest-298_Chart_Dialog_Cancel_Back.html
    Scenario: AOOTest-298 Chart Dialog Cancel Back
        Given Launch application and create a SC document.
        When Input some data in several columns and rows
        When Select the data, and click menu 'insert-)Chart' or Create chart icon on tool bar
        When Select a chart type and click next button
        Then Switch to next tab correctly
        When Click Back button
        Then Could back to chart type tab correctly
        When Click Cancel button
        Then Dialog closed correctly.
