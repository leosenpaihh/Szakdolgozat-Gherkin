# Cluster: 94
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 94
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-317_FilterFilter_result_is_changed_expectly.html
Feature: Filter functionality in Apache OpenOffice

  Background:
    Given Launch application
      And The application is launched successfully

  Scenario: Change filter value and verify result
    When Open the sample file
      Then The sample file will be opened successfully
    And Select column A
    And Click menu Data ---) Filter ---) Auto Filter
    And Drop down list column A
      Then The filter result will be listed
    When Select value '2'
      Then The filter result will be listed
    When Change value '2' to 'Box'
      Then Value changed successfully
    And Drop down list column A
      Then 'Box' will be listed in drop list

