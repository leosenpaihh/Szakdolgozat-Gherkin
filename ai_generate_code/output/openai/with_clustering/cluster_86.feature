# Cluster: 86
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 86
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-1_Starting_AOO_on_a_Mac.html
Feature: Starting Apache OpenOffice on Mac

  Background:
    Given the OpenOffice.org.app is available on the Mac

  Scenario Outline: Starting OpenOffice
    When <action>
    Then Apache OpenOffice should start properly

  Examples:
    | action                                                |
    | Open a Finder Window Double click on the OpenOffice.org app |
    | Open a Finder Window Select OpenOffice.org.app Press cmd + arrow down |
    | Click on the OpenOffice.org.app at the Dock         |

