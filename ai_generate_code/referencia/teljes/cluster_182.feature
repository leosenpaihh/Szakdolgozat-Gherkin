# Cluster: 182
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 182

# Source: AOOTest-166_PureText-Locale.html
    Scenario: AOOTest-166 PureText-Locale
        Given new a writer document
        Then new successfully
        When save to odt,close and reopen to check the locale:
        Then same with default setting
        When save to doc,close and reopen to check the locale:
        Then same with default setting
        When close AOO
        Then close successfully

# Source: AOOTest-169_PureText-Hyperlink.html
    Scenario: AOOTest-169 PureText-Hyperlink
        Given new a writer document
        Then new successfully
        When save to odt,close and reopen to check the locale:
        Then default launge:en
        When save to doc,close and reopen to check the locale:
        Then default language:en
        When close AOO
