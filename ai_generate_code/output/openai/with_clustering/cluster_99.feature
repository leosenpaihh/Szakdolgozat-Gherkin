# Cluster: 99
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 99
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-314_Support_CoreFunction_Only_one_filter_exist_in_one_sheet.html
Feature: Support Core Function of Instant Filter

  Background:
    Given the application is launched and the sample file is opened successfully

  Scenario: Verify basic function of instant filter
    When I apply an instant filter to Column A
    Then the filter icon button should be added at the top right corner of the first cell of Column A

    When I place the cell cursor inside the data range somewhere beside Column A
    And I click the main menu 'Data -) Filter -) Standard Filter'
    Then the whole data range should be selected and highlighted, and the 'Standard Filter' dialog should pop up

    When I set the filter criteria and filter options in the 'Standard Filter' dialog and click 'OK' button
    Then the data should be filtered as user-defined

    When I click the main menu 'Data -) Filter -) Advance Filter'
    Then the 'Advance Filter' dialog should pop up

    When I set the advance filter options in the 'Advance Filter' dialog and click 'OK' button
    Then the standard filter in the previous step should be removed and the data range should be filtered as special filter

    When I repeat the filtering steps several times in different sequences for auto filter, standard filter, and advance filter
    Then the results should be consistent with the expected outcomes

