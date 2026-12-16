# Cluster: 182
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 182

# Source: AOOTest-166_PureText-Locale.html
    Scenario: AOOTest-166 PureText-Locale
        Given new a writer document
        When save to odt,close and reopen to check the locale:
        When save to doc,close and reopen to check the locale:
        When close AOO
        Then close successfully

# Source: AOOTest-169_PureText-Hyperlink.html
    Scenario: AOOTest-169 PureText-Hyperlink
        Given new a writer document
        When save to odt,close and reopen to check the locale:
        When save to doc,close and reopen to check the locale:
        When close AOO
        Then the step should succeed
