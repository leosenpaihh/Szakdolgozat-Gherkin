# Cluster: 94
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 94
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-317_FilterFilter_result_is_changed_expectly.html
Feature: Filter result update

  Scenario: Filter result is changed expectedly
    Given Apache OpenOffice is launched
    And the sample file is opened
    When I select column A
    And I click menu Data then Filter then Auto Filter
    And I open the drop down list for column A
    And I select value '2'
    Then the filter result will be listed
    When I change value '2' to 'Box'
    Then the value is changed successfully
    And I open the drop down list for column A
    Then 'Box' will be listed in the drop list

