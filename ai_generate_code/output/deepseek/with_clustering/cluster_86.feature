# Cluster: 86
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 86
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-1_Starting_AOO_on_a_Mac.html
Feature: Starting Apache OpenOffice on Mac

  Scenario: Open OpenOffice.org app from Finder by double-clicking
    Given a Finder window is open
    When the user double-clicks on the OpenOffice.org app
    Then Apache OpenOffice should start properly

  Scenario: Open OpenOffice.org app from Finder using keyboard shortcut
    Given a Finder window is open
    And OpenOffice.org.app is selected
    When the user presses cmd + arrow down
    Then OpenOffice should start properly

  Scenario: Open OpenOffice.org app from the Dock
    Given OpenOffice.org.app is in the Dock
    When the user clicks on the OpenOffice.org.app at the Dock
    Then OpenOffice should start properly

