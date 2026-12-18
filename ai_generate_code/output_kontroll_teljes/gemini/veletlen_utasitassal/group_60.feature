# Csoport: 60
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1999_Animation-Extrance-Fly_In_From_Bottom_Effect.html
# Teszt: AOOTest-1946_Cross_reference_figure.html

Feature: Apache OpenOffice OOXML compatibility verification

Scenario Outline: Verify OOXML feature compatibility with MS Office documents
Given the user has access to the sample document from the Apache SVN repository
When the user opens the document in the corresponding MS Office 2007 application
And the user opens the same document in Apache OpenOffice
Then the document opens successfully in Apache OpenOffice
And the feature displays the same behavior in Apache OpenOffice as in MS Office

Examples:
| TestID | Feature | DocumentPath |
| AOOTest-1999 | Animation Entrance Fly In From Bottom | ooxml/MS_PowerPoint_2007/animation/emphasis/FFCMS2007FFCSD_Animation_Fly0010.pptx |
| AOOTest-1946 | Cross reference figure | ooxml/MS_Word_2007/cross_reference/MS2007FFCSW_CrossReference_Bookmark0000.docx |
