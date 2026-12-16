# Cluster: 36
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 36
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-295_Chart_Create_AllType_Default.html
Feature: Chart Creation in SC

  Scenario: Create all type chart in SC variable using default
    Given the SC is available
    When I create all type chart in SC variable using default
    Then all charts can be created successfully and display correct

