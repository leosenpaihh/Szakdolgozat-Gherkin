# Cluster: 94
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 94

# Source: AOOTest-317_FilterFilter_result_is_changed_expectly.html
    Scenario: AOOTest-317 FilterFilter result is changed expectly
        Given Launch application
        Then Apache OpenOffice will be launched successfully.
        When Open the sample file
        Then The sample file will be opened successfully.
        When Select column A
        When Click menu Data ---) Filter ---) Auto Filter
        When Drop down list column A
        Then The filter result will be listed.
        When Select value '2'
        Then The filter result will be listed.
        When Change value '2' to 'Box'
        Then Value changed successfully.
        When Drop down list column A
        Then 'Box' will be listed in drop list.
