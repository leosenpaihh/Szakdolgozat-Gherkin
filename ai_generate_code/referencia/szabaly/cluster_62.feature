# Cluster: 62
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 62

# Source: AOOTest-272_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_Properties_SC.html
    Scenario: AOOTest-272 MiscUsabilityEnhancements Height of Pull down Lists Text Properties SC
        Given New a SC.
        When Enabled 'Aisan languages support'.
        When Input some texts and open the 'Format Cells' dialog.
        When Switch to 'Font' tab page, check the 2 'Font' pull down lists.
        When Check the 2 'Size' pull down lists.
        When Check the 2 'Language' pull down lists.
        When Switch to 'Font Effects' tab page, check 'Underlining' pull down list.
        When Repeat step4-7 with the 'Text properties' sidebar.
        Then All pull down lists' height and scroll bar are right.

# Source: AOOTest-271_MiscUsabilityEnhancements_Height_of_Pull_down_Lists_Text_and_Cell_Properties_SC.html
    Scenario: AOOTest-271 MiscUsabilityEnhancements Height of Pull down Lists Text and Cell Properties SC
        Given New a SC.
        When Enabled 'Aisan languages support' from 'Tools-)Option-)Show UI elements for East Asian writings'
        When Open the 'Format Cells' dialog.
        When Switch to 'Font' tab page, check the 2 'Font' pull down lists.
        When Check the 2 'Size' pull down lists.
        When Check the 2 'Language' pull down lists.
        When Switch to 'Font Effects' tab page, check 'Underlining' pull down list.
        When Switch to 'Alignment' tab page, check 'Vertical' pull down list.
        When Repeat step4-8 with the 'Text properties' sidebar.
        When Notes: under linux platform the 'Font' and 'Size' are not pull down list, so pls skip them.
        Then the step should succeed
