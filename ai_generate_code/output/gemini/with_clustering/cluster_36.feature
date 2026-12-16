# Cluster: 36
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 36
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-295_Chart_Create_AllType_Default.html
Feature: Create all type charts in SC

  Scenario: Create all type charts with default variables
    Given the user is logged into the SC application
    When the user creates all available chart types using default variables
    Then all charts should be created successfully
    And all charts should display the correct data

