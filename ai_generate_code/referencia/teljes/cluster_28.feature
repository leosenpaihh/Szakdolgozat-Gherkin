# Cluster: 28
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 5

Feature: Cluster 28

# Source: AOOTest-673_Apply_Bullets_from_menu.html
    Scenario: AOOTest-673 Apply Bullets from menu
        Given New a Text Document
        When Input some paragraphs
        When Move cursor in one paragraph, select menu Format-)Bullets and Numbering-)Bullets tab
        Then The Bullets style is applied to the paragraph
        When Reopen Bullets and Numbering dialog, select another style,OK
        Then The new Bullets style is applied to the paragraph
        When Select multi paragraph, apply Bullets
        Then The Bullets style is applied to the paragraphs
        When Apply different Bullets to other paragraphs
        Then The Bullets styles are applied to the paragraphs

# Source: AOOTest-678_Apply_Outline_to_paragraph.html
    Scenario: AOOTest-678 Apply Outline to paragraph
        Given New a Text Document
        When Input some paragraphs
        When Move cursor in one paragraph, select menu Format-)Bullets and Numbering in Outline tab
        Then The Outline style is applied to the paragraph
        When Move cursor to the end of the paragraph, Enter, press Tab key
        Then Level 2 is created
        When Input some text, Enter,,press Tab key
        Then Level 3 is created
        When Do step 4 several times
        Then The sub levels are created
        When Select all levels,apply another Outline
        Then The Outline style is applied to the paragraphs

# Source: AOOTest-675_Apply_Graphic_to_paragraph.html
    Scenario: AOOTest-675 Apply Graphic to paragraph
        Given New a Text Document
        When Input some paragraphs
        When Move cursor in one paragraph, select menu Format-)Bullets and Numbering in Graphics tab
        Then The Graphic style is applied to the paragraph
        When Reopen Bullets and Numbering dialog, select another Graphic style, OK
        Then The new Graphic style is applied to the paragraph
        When Select multi paragraph, apply Graphic style
        Then The Graphic style is applied to the paragraphs
        When Apply different Graphic to other paragraphs
        Then The Graphic styles are applied to the paragraphs

# Source: AOOTest-674_Apply_Bullets_from_toolbar.html
    Scenario: AOOTest-674 Apply Bullets from toolbar
        Given New a Text Document
        When Input some paragraphs, make sure Context Sensitive bar is shown
        When Move cursor in one paragraph, click Bullets icon from toolbar
        Then The default Bullets style is applied to the paragraph
        When Click Bullets icon from toolbar again
        Then The Bullets style is removed
        When Select multi paragraph, click Bullets icon from toolbar
        Then The default Bullets style is applied to the paragraphs
        When Click Bullets icon from toolbar again
        Then The default Bullets styles are removed

# Source: AOOTest-676_Apply_Numbering_from_menu.html
    Scenario: AOOTest-676 Apply Numbering from menu
        Given New a Text Document
        When Input some paragraphs
        When Move cursor in one paragraph, select menu Format-)Bullets and Numbering in Numbering type tab
        Then The Numbering style is applied to the paragraph
        When Reopen Bullets and Numbering dialog, select another style, OK
        Then The new Numbering style is applied to the paragraph
        When Select multi paragraph, apply Numbering
        Then The Numbering style is applied to the paragraphs
        When Apply different Numbering to other paragraphs
        Then The Numbering styles are applied to the paragraphs
