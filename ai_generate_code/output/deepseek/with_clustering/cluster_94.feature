# Cluster: 94
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 94
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-317_FilterFilter_result_is_changed_expectly.html
Feature: Filter result is changed expectly

  Scenario: Verify filter result changes when value is changed
    Given Launch application
    Then Apache OpenOffice will be launched successfully.
    When Open the sample file
    Then The sample file will be opened successfully.
    When Select column A
    And Click menu Data ---) Filter ---) Auto Filter
    And Drop down list column A
    Then The filter result will be listed.
    When Select value '2'
    Then The filter result will be listed.
    When Change value '2' to 'Box'
    Then Value changed successfully.
    When Drop down list column A
    Then 'Box' will be listed in drop list.

