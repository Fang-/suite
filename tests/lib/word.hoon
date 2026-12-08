::  tests for the word lib
::
::  KJV references for Judith and the additions to Esther:
::  https://ebible.org/eng-kjv/JDT16.htm
::  https://ebible.org/eng-kjv/ESG10.htm
::
/+  *test, word
|%
++  test-esther-chapters
  %+  expect-eq
    !>(~[22 23 15 17 14 14 10 17 32 13 12 6 18 19 16 24])
  !>((turn (~(got by lookup:word) %esther) lent))
::
++  test-esther-references
  =/  cases=(list [chapter=@ud verse=@ud text=@t])
    :~  [10 4 'Then Mardocheus said, God hath done these things.']
        [10 13 'Therefore those days shall be unto them in the month Adar, the fourteenth and fifteenth day of the same month, with an assembly, and joy, and with gladness before God, according to the generations for ever among his people.']
        [11 1 'In the fourth year of the reign of Ptolemeus and Cleopatra, Dositheus, who said he was a priest and Levite, and Ptolemeus his son, brought this epistle of Phurim, which they said was the same, and that Lysimachus the son of Ptolemeus, that was in Jerusalem, had interpreted it.']
        [12 1 'And Mardocheus took his rest in the court with Gabatha and Tharra, the two eunuchs of the king, and keepers of the palace.']
        [13 1 'The copy of the letters was this: The great king Artexerxes writeth these things to the princes and governours that are under him from India unto Ethiopia in an hundred and seven and twenty provinces.']
        [14 1 'Queen Esther also, being in fear of death, resorted unto the Lord:']
        [15 1 'And upon the third day, when she had ended her prayers, she laid away her mourning garments, and put on her glorious apparel.']
        [16 1 'The great king Artexerxes unto the princes and governors of an hundred and seven and twenty provinces from India unto Ethiopia, and unto all our faithful subjects, greeting.']
        [16 24 'Therefore every city and country whatsoever, which shall not do according to these things, shall be destroyed without mercy with fire and sword, and shall be made not only unpassable for men, but also most hateful to wild beasts and fowls for ever.']
    ==
  %-  zing
  %+  turn  cases
  |=  [chapter=@ud verse=@ud text=@t]
  %+  expect-eq
    !>(text)
  !>((snag (dec verse) (snag (dec chapter) (~(got by lookup:word) %esther))))
::
++  test-judith-chapters
  %+  expect-eq
    !>(~[16 28 10 15 24 21 32 36 14 23 23 20 20 19 13 25])
  !>((turn (~(got by lookup:word) %judith) lent))
::
++  test-judith-last-verse
  %+  expect-eq
    !>('And there was none that made the children of Israel any more afraid in the days of Judith, nor a long time after her death.')
  !>((snag 24 (snag 15 (~(got by lookup:word) %judith))))
--
