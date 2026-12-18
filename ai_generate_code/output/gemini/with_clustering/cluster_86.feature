# Cluster: 86
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 86
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-1_Starting_AOO_on_a_Mac.html
Feature: Starting Apache OpenOffice on a Mac

  Background:
    Given the OpenOffice.org.app has been dragged and dropped into the Dock

  Scenario Outline: Start Apache OpenOffice using different methods
    Given a Finder window is open
    When I perform <action>
    Then Apache OpenOffice should start properly

    Examples:
      | action                                           |
      | double click on the OpenOffice.org app           |
      | select OpenOffice.org.app and press cmd + arrow down |
      | click on the OpenOffice.org.app at the Dock      |

