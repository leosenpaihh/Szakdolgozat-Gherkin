# Cluster: 115
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 115

# Source: AOOTest-308_KeyBoardChart_AsianTypography.html
    Scenario: AOOTest-308 KeyBoardChart AsianTypography
        Given New a sc document and create some data
        When Using the data create a chart and insert a title
        When Double click the chart, enter edit mode,
        When select the title and from context menu select format title,
        When Go to Asian Typography page
        When Press tab or press ALt+s
        Then Check box Apply spacing between Asian, Latin and Complex text cells could be selected
        When Listen to JAWS.
        Then JAWS can announce the new UI properly.

# Source: AOOTest-309_KeyBoardChart_Include_value_hidden.html
    Scenario: AOOTest-309 KeyBoardChart Include value hidden
        Given New a sc document and create some data
        When Using the data create a chart
        When Double click the chart, enter edit mode
        When Select a data series and right click mouse,from context menu select Format data series
        When Go to Options tab, Press alt+V
        Then Check box Include values from hidden cells is select
        When Press tab
        Then Check box Include values from hidden cells could be selected
        When Listen to JAWS.
        Then JAWS can announce the new UI properly.
