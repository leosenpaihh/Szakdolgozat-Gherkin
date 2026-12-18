# Cluster: 159
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 159
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-658_Default_jumping_TOC--Open_TOC_created_by_MS_Word.html
Feature: Default jumping TOC - Open TOC created by MS Word

Scenario: Open and verify TOC created by MS Word
  Given a sample file which has TOC by MS Word
  When open it in AOO
  Then the file is opened correctly
  When check the TOC style
  Then no underline for TOC items
  When modify the Structure and Update it
  Then it updates correctly
  When save as to .ODT type file and reopen
  Then it saves and reopens correctly

