# Cluster: 94
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 94

# Source: AOOTest-317_FilterFilter_result_is_changed_expectly.html
    Scenario: AOOTest-317 FilterFilter result is changed expectly
        Given Launch application
        When Open the sample file
        When Select column A
        When Click menu Data ---) Filter ---) Auto Filter
        When Drop down list column A
        When Select value '2'
        When Change value '2' to 'Box'
        When Drop down list column A
        Then 'Box' will be listed in drop list.
