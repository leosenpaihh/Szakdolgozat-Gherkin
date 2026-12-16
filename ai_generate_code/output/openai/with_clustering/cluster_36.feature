# Cluster: 36
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 36
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-295_Chart_Create_AllType_Default.html
Feature: Create All Type Chart in SC

  Background: 
    Given the user is on the chart creation page

  Scenario: Create all Type chart in SC with default variables
    When the user creates a chart using default settings
    Then all charts should be created successfully
    And the charts should display correctly

