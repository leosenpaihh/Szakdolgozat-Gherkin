# Cluster: 118
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 118
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-296_Chart_DataRange.html
Feature: Chart Data Range

  Scenario: AOOTest-296 Chart DataRange
    Given Launch application open the attached sample file in SC
    When Click empty cell range to create a chart
    And Click Finish button
    Then Empty chart created
    When Select a cell in range has data, click 'Insert->Chart' Select a chart type
    And Switch data range tab page
    And Setting according below pic
    Then Result as above picture
    When Setting as below pic
    Then Result as below
    When Setting as below
    Then Result as below
    When Setting as below
    Then Result as below
    When Click Finish
    Then Chart created correctly

