# Defender Of The Crown Improvements — English translation

English translation of the CPCrulez forum thread [Améliorations Defender Of The Crown](https://cpcrulez.fr/forum/viewtopic.php?f=4&t=4830) (pages 1–3, saved in the three `Améliorations_Defender_Of_The_Crown_p*.pdf` files). Times are as shown in the saved pages (UTC+10). Translator's notes are in [square brackets].

---

## Page 1

### Megachur — 1 Apr 2012, 20:01

*Subject: Defender Of The Crown Improvements*

[Megachur kept editing this first post as the work went on, so it includes later updates.]

A new topic to list the possible improvements for this CPC game:

- fix the bugs reported by players (such as the princesses being almost impossible to see) -> OK
- add the music during the game that the authors wanted to include?!
  -> you'll need to give me a bit more detail
- support for the extra memory banks, to avoid so much loading.
- handling of disk drives A and B -> done on 02/04/2012 (it took me 5 minutes)!
- an improved version with extra scenes: princesses
- a CPC+ / old CPC version with full-screen pictures
- versions translated into other languages
- a version playable from a single 3½" disk (double-sided handling) -> to be seen whether it's useful at the end of the project (especially if we use compression + the extra memory banks)
- for the battles between armies: do them like North & South!

Note from the author [Brice Rive, quoted from the other thread]:

> Yes, 64 KB. I would have improved the gameplay with less disk access.
> The things I messed up on DoC:
> - Triggering the princess scenes: a last-minute bug that means you almost never see them — Laurent must hate me for that! -> **fixed!**
> - The sprite animation during the joust. Too choppy. -> **fixed!** Only the last one still needs to be completely reworked.

Possible code optimisations:

- replace CALL + RET with JP: saves space (one byte) and execution time (5+3 -> 3 nops) -> in progress -> **very bad idea**: it's deliberate, and some functions (e.g. PLACARD) use the stack for their parameters!!! So if you replace it with a JP -> crash!
- make a table for simple sequences of calls (for example: load the screen, display it, display a message, etc.): saves space, a slight loss of speed but a big saving in space, and it makes these sequences easier to change.
- also make a table for loading: side/disk, file name, extension type, destination address, possibly a checksum or decompression information. This avoids repeating information, centralises it in one table, and should be easier to manage and change!

Memory optimisation

Original memory map:

```
&0000 ] system + Z80 interrupt
&003F ]
&0040 ] buffer for loading screens and sprites
&3FFF ]
&4000 ] code (main + various routines: text display, sprites, sound/music player + keyboard handling)
(&84FF ] for now the code goes up to here, but I removed the code for 6 KB track loading!)
&8A00 ] context code (joust, Robin, raid, victory, etc.)
&A200 ] music or sound effects
&A9FF ]
&AA00 ] start of the system vectors (AMSDOS calls, ROM, etc.)
&BFFF ] start of the stack
&C000 ] screen area
&FFFF ]
```

The code loaded at &4000 or &8A00 always contains data (text and small sprites, e.g. the arrow).

Proposed memory optimisation:

```
&0000 ]
&0037 ]
&0038 ] set up an interrupt to handle colours, keyboard and music/sound -> means no longer using AMSDOS or the ROM routines!
&0040 ] main code and some subroutines (for example load handling, menu or screen display)
&3FFF ]
&4000 ] data (screens, sprites, music and text) and some routines (the music player or sprite display, for example), with extra bank handling
&7FFF ]
&8000 ] see whether to set up a double buffer? or use this area, but that means doing without AMSDOS and replacing all the ROM routines!
&BFFF ]
&C000 ]
&FFFF ]
```

1) To use the banks, I'll start by extracting all the text data (except the disk-change text, because eventually it will probably have to be loaded or moved to &4000 to feed the banks) -> OK
2) Then I'll do the same with the music player and music data.
2a) The DEFENDER.SON file has to be turned back into source first!

Additions done and code optimised: see changelog.txt

- file-based loading (using the system vectors) -> OK
- handling of disk drives A and B -> OK

Attachments:
- changelog.txt [2.55 KiB], downloaded 19 times
- DOTC_optim_DSK.7z [761.2 KiB], downloaded 40 times. File comment: *Optimised version, without the princess bug and with file loading*

### MacDeath26 — 2 Apr 2012, 09:39

*Subject: Re: Defender Of The Crown Improvements*

Otherwise, first of all have a version playable from a single 3½" disk (double-sided handling, drive B handling — in short, handling a 720K disk...).

And finally, release versions translated into other languages so our friends around the world can enjoy it.

### Megachur — 3 Apr 2012, 05:00

Um, so in the end not many people are interested in improving this game?

### Kukulcan — 3 Apr 2012, 05:56

I vote for an improved version with extra scenes.

### Plissken — 3 Apr 2012, 06:15

I vote for the princesses.

### AsT — 3 Apr 2012, 06:33

And I vote for a CPC+ / old CPC version with full-screen pictures.

### MacDeath26 — 3 Apr 2012, 12:21

I vote for slightly more explicit sex scenes...

Jokes aside... concretely, in a first phase there really isn't much to "add", just things to fix really. The base game was already really polished and faithful to the 16-bit versions.

> - handling of disk drives A and B -> done on 02/04/2012 (it took me 5 minutes)!

OK, so the drive you start the game from becomes the default drive. But there isn't any more advanced handling of having two drives yet... which could save time on side changes, with one side per drive (the game fitting on a single disk = 2 sides, if it's written with a modified drive...). That would mean a few more options/menus to set up the handling of several drives, as was sometimes done on PC or ST/Amiga...

But alas:

> - a version playable from a single 3½" disk (double-sided handling) -> to be seen whether it's useful at the end of the project (especially if we use compression + the extra memory banks)

That simply makes two drives unnecessary... at least with the current version, I presume (otherwise there must be subtleties I'm not aware of). Or else the game on 3½" (720K) and a second drive (anything, as long as it works) for a save disk...

The thing is, with 2 sides of 360K = 720K, we have plenty of room even with a few extras... although track handling can differ a lot, as can the way the sides are accessed (no more need to ask the player to turn the disk over, though...). In short, yes, it's not necessarily as trivial as that.

> - add the music during the game that the authors wanted to include?!
> -> you'll need to give me a bit more detail

Was the music already written, or couldn't we "simply" rip the Atari ST music at worst... (that would already be a good start). That music might take a bit more RAM and CPU, though, so a 128K version...

> - versions translated into other languages

For that, we need to see whether it's better to rip the data from other versions (copy/paste, sort of...) or redo the translations by hand from the CPC version's text "file"... And then ask CPCwiki to give us a hand... after all it's for them, and they have plenty of programmers among our neighbours.

> I vote for an improved version with extra scenes

Then we need to see whether we should wait until we have a fairly finished version for the old CPC (music, no bugs, handling of the different drives...) or rework the game as a whole a bit more deeply... Indeed, if it's just cinematic scenes, after all it's just a "media player"...

Likewise, reworking the palette may need either a basic palette swap or real retouching, with separating the inks, redrawing, etc...

And it would be good to know whether unlocking the PLUS features (unlocking the ASIC) causes any bugs, since it's not certain that the original code was designed for an unlocked ASIC either. Adding hardware sprites also gets heavier straight away, because quite a lot of things in the CPC instructions and the RAM handling would need revisiting (but there we're counting on the extra RAM, which leaves some margin; the CPU time remains to be seen, but again, this isn't a shooter with big scrolling... it's a fairly turn-based game...).

Hmm... while we're on handling "modern" disk drives (i.e. having 2, or having a DD 3½"...), it would be nice to have hard disk or "512K cartridge"/RomBox versions...

> Um, so in the end not many people are interested in improving this game?

The problem is that you need a single lead programmer. The other collaborators will only give ideas or suggestions (if they're other programmers), or be artists who deliver what the programmer asks for. Because it's the programmer who defines what the engine can do and the specifications... If you can't have full-screen pictures full of rasters and hardware sprites, with cycling colours... well, there's no point an "artist" pulling that out of his backside...

### Megachur — 3 Apr 2012, 14:56

> MacDeath26 wrote: The base game was already really polished and faithful to the 16-bit versions.

-> I'll play the Amiga version again to see!

> MacDeath26 wrote: OK, so the drive you start the game from becomes the default drive. But there isn't any more advanced handling of having two drives yet... which could save time on side changes, with one side per drive (the game fitting on a single disk = 2 sides, if it's written with a modified drive...). That would mean a few more options/menus to set up the handling of several drives, as was sometimes done on PC or ST/Amiga...

Um, I'm not sure you really tested it... In fact, if you start the game from drive B, you can use it as your only drive... but if you put another DSK in drive A, the change I made will handle it without any problem -> please test again!!!

> MacDeath26 wrote: That simply makes two drives unnecessary... at least with the current version, I presume (otherwise there must be subtleties I'm not aware of). Or else the game on 3½" (720K) and a second drive (anything, as long as it works) for a save disk...

In fact, the loading part will be rewritten if we stop using AMSDOS to load the files. Once that's done, handling a double-sided 3½" disk won't be a problem!!!

> MacDeath26 wrote: Was the music already written, or couldn't we "simply" rip the Atari ST music at worst... (that would already be a good start). That music might take a bit more RAM and CPU, though, so a 128K version...

We have a choice: either convert the ST music (the 68000 code into Z80), or use YM with a player (takes a bit more space but less CPU, in principle), or redo them in Starkos or another CPC format!

> MacDeath26 wrote: For that, we need to see whether it's better to rip the data from other versions (copy/paste, sort of...) or redo the translations by hand from the CPC version's text "file"... And then ask CPCwiki to give us a hand... after all it's for them, and they have plenty of programmers among our neighbours.

One of my first changes will be to extract all the text from the code, probably to put it in a bank (see the memory optimisation).

> MacDeath26 wrote: Then we need to see whether we should wait until we have a fairly finished version for the old CPC (music, no bugs, handling of the different drives...) or rework the game as a whole a bit more deeply... Indeed, if it's just cinematic scenes, after all it's just a "media player"...

If a CPC artist is actually interested in making one or more complete proposals, I'm waiting for his screen and sprite/animation files!!!

> MacDeath26 wrote: And it would be good to know whether unlocking the PLUS features (unlocking the ASIC) causes any bugs, since it's not certain that the original code was designed for an unlocked ASIC either. Adding hardware sprites also gets heavier straight away, because quite a lot of things in the CPC instructions and the RAM handling would need revisiting (but there we're counting on the extra RAM, which leaves some margin; the CPU time remains to be seen, but again, this isn't a shooter with big scrolling... it's a fairly turn-based game...).

For the CPC+ version, we'll see, but if we do it on the old CPC that will already be pretty good!

> MacDeath26 wrote: The problem is that you need a single lead programmer. The other collaborators will only give ideas or suggestions (if they're other programmers), or be artists who deliver what the programmer asks for. Because it's the programmer who defines what the engine can do and the specifications... If you can't have full-screen pictures full of rasters and hardware sprites, with cycling colours... well, there's no point an "artist" pulling that out of his backside...

For now I'm happy to look at what's possible... then we'll see, depending on how deep the changes go, whether other programmers want to help!

### markerror — 3 Apr 2012, 16:13

Hello,

A small remark about the music. In my opinion the YM format should be ruled out: it takes far too much space. Since the music is mainly played during introductions, speed isn't necessarily important. If you start from the ST/Amiga versions (which I don't know), a port to Arkos Tracker or Starkos seems the way to go (or any other more compact player).

Fitting the game on two sides (possibly with a third for the introduction) would be a plus. With two drives you could do without swapping, which would be a nice step forward! It might be possible with today's crunchers, although I fear the introduction pictures won't compress very well (lots of colours and dithering).

I played the game a bit last night; the sword fight is clearly a bit simplistic. But then, it's not really the heart of the game.

T&J/GPA

### MacDeath26 — 3 Apr 2012, 16:48

So...

> For the CPC+ version, we'll see, but if we do it on the old CPC that will already be pretty good!

The thing is, for once we have the complete source, with advice from the creators as a bonus, and all for a style of game that's all about beautiful graphics... it would be more than a shame not to take the opportunity to give the PLUS a choice piece for its meagre games library, knowing that without too much effort we'd get a result quite close to the Amiga (just slightly blockier graphics)...

I mean, overscan, rasters, a few patches in PLUS sprites... the non-animated cinematic pages could become really magnificent despite the big Mode 0 pixels.

I had this game in the PC CGA version... so, um... we're going to crush that PC CGA (and EGA!) version, and the ST version as a bonus (they'll have to come up with an STE or Falcon version if they want to do better!).

Actually, a little idea: "PLUS DMA samples"... like the sound of galloping, fighting, bugles...

OK, let's not get ahead of ourselves either, lol.

> For now I'm happy to look at what's possible... then we'll see, depending on how deep the changes go, whether other programmers want to help!

That's it: first rough out the analysis of the code, add comments on top of the creators' ones, explain its architecture a bit, try to see how much room there is to work with, and above all debug the few little bugs...

Once that preliminary work is done, other coders can say whether they're up for taking it on if heavier mods are needed... or even share out the tasks. But we mustn't have several people doing this each in their own corner, and then it turns into a war of releases.

> Fitting the game on two sides (possibly with a third for the introduction) would be a plus. With two drives you could do without swapping, which would be a nice step forward! It might be possible with today's crunchers, although I fear the introduction pictures won't compress very well (lots of colours and dithering).

Frankly, between those who have an HxC floppy disk emulator and those who have an old 5¼" drive ribbon cable + a few jumpers and a 5 V supply for an old 3½" drive (and a box of new blank disks...), installing an external 3½" drive B is really very easy. You don't even need to modify the cable... 2–3 jumpers, really. You just need to manage to cannibalise an old machine to get the cable and the drive (and the power supply...) — things that are in fact given away generously at any demoparty convention. At Alchimie they gave away loads; I have a stock of 3½" drives myself and 5¼" drive cables... which on the Amstrad are in the end cables for 3½" drives...

Also, remember that if we replace the existing graphics (switching to full screen), that wouldn't really double the total space. The area of graphics needed to cover a full screen is 24K, not 2×16K... (even if it uses 32K of RAM, I think).

720 KB per disk is pretty big for a CPC. It's almost gigantic. Unless we aim for a PLUS version with lots of sampled sounds, plenty of DMA music, the whole game in full screen... and very heavy use of hardware sprites (graphic patches, animations, animated mouse cursor...), it's not even certain that 720K wouldn't be more than enough.

And even if we used two 3½" disks... the disk changes could be optimised and so wouldn't get in the way of the game.

If the classic cracked versions used 3–4 disk sides and constantly needed side changes, it's mostly because the coders behind it wanted it that way, since it was part of the protection system. And at the time hardly anyone had a 3½" drive on their CPC, or even a second external disk drive (for 664 and 6128 owners).

But still, it's true we should plan an off-the-shelf "stock CPC" version... just in case. Here we're not trying to cripple the game, so it will be optimised logically if the new coder does his job, and we're no longer in the days of 64K CPCs either. Almost all of us have 6128s, I think (at least in France and Germany), and sceners often also have access to RAM expansions and the like...

> see whether to set up a double buffer? or use this area, but that means doing without AMSDOS and replacing all the ROM routines!

What would be the point of a double buffer? Does it use CPU or RAM? Is the display "smoother" or more comfortable? Doesn't the game permanently keep the game information somewhere in RAM? The advantage of having the 128K "available" is that you can put a "bankswitch" with the game information tucked away in a corner, and have the CPU RAM available for the "videos".

Is a loader in the style of Batman Begins, with music during loading, possible?

Anyway, that's going to make a lot of work for you all the same. How long would you estimate, Megachur?

### TotO — 3 Apr 2012, 17:41

The first job identified is obviously to fix the princess bug. (Others?)

I share the idea of having two versions: CPC and CPC+ (based on the same game).

Now, since the memory addressing is being reviewed anyway, why not make a 512K ROM with 64K of RAM for the latter? That way the game would be playable across the whole range, with no loading times.

As for the CPC, using a 3½" drive is indeed so common that a "720K" format on a single disk should be preferred. The 3" version was, after all, the one from back then.

EDIT:
I also think one of the characters is "stronger" than the others. That had been fixed in the CDTV version, among others (DotC2).

### coconut — 3 Apr 2012, 17:47

+1 for a 720 KB version

### Megachur — 4 Apr 2012, 03:55

Um, I've been hearing about bugs for quite a while: but what are they exactly? Can you be more precise in describing these nasty beasts? It's hard to fix something like "the princess bug"!!!

Personally, there's one thing in the game that annoys me, but I don't know whether it's a bug: conquering an enemy territory with no army, where you still have to fight and lose a soldier even though there are 0 soldiers facing you!!!

On the gameplay side, the sword part could be a bit better too -> very hard to win!

For DoTC2: there's this review I saw a while ago http://amigamuseum.emu-france.com/Fichiers/tests/dotc.htm
and this comparison http://amigamuseum.emu-france.com/Fichiers/tests/dotc2.htm

But is that all for the improvements?!

### TotO — 4 Apr 2012, 04:16

> Megachur wrote: It's hard to fix something like "the princess bug"!!!

Sometimes a princess gets kidnapped and you're offered the chance to rescue her. But on the CPC you don't see (or rarely see?) the corresponding sequence, because of a "bug".

As for the characters' strength, if you count for example:
Weak = 1, Average = 2, Good = 3, Strong = 4
and add them up for each character, one of them has 1 point more than the others. In DotC2 (which is just the first game with fixes and extra sequences), everyone is at the same level.

> Megachur wrote: Personally, there's one thing in the game that annoys me, but I don't know whether it's a bug: conquering an enemy territory with no army, where you still have to fight and lose a soldier even though there are 0 soldiers facing you!!!

That is annoying indeed... May as well fix it, if it has no effect on the gameplay.

### MacDeath26 — 4 Apr 2012, 04:41

We should watch longplays of the other versions too; that could be interesting, especially walkthrough longplays with commentary...

> I also think one of the characters is "stronger" than the others.

In fact each character is specialised, which affects the best way to play (so, different strategies). I remember you could even win by abusing the tournaments... But one of the characters is slightly above the others if you add up the "skill points"... bearing in mind that the system isn't at the level of a big Western RPG either.

---

## Page 2

### TotO — 4 Apr 2012, 05:02

> MacDeath26 wrote: In fact each character is specialised, which affects the best way to play (so, different strategies).

Yes, I understood that. I'm just pointing out that one of the characters is stronger overall, but apparently that had already been fixed on the CPC.

### Megachur — 4 Apr 2012, 06:23

> TotO wrote: Sometimes a princess gets kidnapped and you're offered the chance to rescue her. But on the CPC you don't see (or rarely see?) the corresponding sequence, because of a "bug".

OK, I need to look at how it works on the Amiga, then!?

> TotO wrote: As for the characters' strength... [as above] ... In DotC2 (which is just the first game with fixes and extra sequences), everyone is at the same level.
>
> [Megachur, quoted:] Personally, there's one thing in the game that annoys me... 0 soldiers facing you!!!
>
> That is annoying indeed... May as well fix it, if it has no effect on the gameplay.

Yep.

### Megachur — 5 Apr 2012, 05:09

An analysis of the gameplay of the other versions:

**Amiga**
http://www.youtube.com/watch?feature=player_detailpage&v=cvW6okgy4wA

- Introduction: just pictures + music the whole time
- Robin screen -> colour cycling for the fire
- Map screen -> colour cycling for the water
- A drawing of England for the map before the map itself
- Menu at the top left only
- The CPC arrow is nicer than the Amiga version's
- Returns to the map/drawing of England at every change of month, with the played character's stats updated
- No specific screen when you attack a territory (everything happens on the map screen)
- Returns to the map/drawing of England with a drawing of a horse before the tournament/joust starts
- Joust: you see the lance rather than the red square
- The horses and riders go right to the edge of the screen after the impact
- Flag animation + others at the trophy presentation/choice of the next opponent
- Taking a castle is slightly different... there are several castle pictures (at least 2)
- Taking a territory -> you choose the attack before knowing the size of the enemy army
- Kidnapping of a princess: there's a 3-on-3 fight (no energy bar)! The aim is simply to push the opponent to the right edge of the screen.
- Animated scene with the princess
- Then her picture + name appear on the map of England!
- At the end, for the victory, there's no crowning, just a "The End"

**DoTC 2 for Amiga CD32/CDTV**
http://www.youtube.com/watch?feature=player_detailpage&v=Af0vFi4sSzw

- More graphics
- More animations (for example a soldier loading the catapult when taking the castle)
- Digitised voices as well
- More options: you can manage your lands (sell/buy) or let a steward do it (computer program)
- The raid scene (or rescuing the princess) is one-on-one as on the CPC (but without an energy bar)!

**Atari ST**
http://www.youtube.com/watch?feature=player_detailpage&v=EsujAiVaZTk
http://www.youtube.com/watch?v=fzkvU6HTyl0

You can indeed see the authors' source of inspiration... with a few differences all the same (for example the lance in the joust phase).

**The Game Boy Advance version**
http://www.youtube.com/watch?feature=player_detailpage&v=JvuJGY6MkQs
http://www.youtube.com/watch?feature=player_detailpage&v=ZVIbEQ_95Cc

More animation in some scenes (for example the raid), but the gameplay seems less fun (not much room on the screen).
+ a hand-to-hand fight scene during the jousts!

### TotO — 5 Apr 2012, 05:34

Thanks for this overview!

> Megachur wrote: + a hand-to-hand fight scene during the jousts!

That was also the case in the NES version. And for taking the castle, there's the energy bar and three soldiers, but they come one after the other.

I also think I saw archery tournaments in a "recent" version (which adds variety and fits well with the "Robin Hood" spirit).

As for the battles, instead of watching the numbers go down as a spectator, why not handle them like North & South?

### Megachur — 5 Apr 2012, 14:32

> TotO wrote: [quotes the post above]

It's the Windows version that has the archery tournament, which is nice in spirit too -> is it always Robin who wins?

For the battle, that's already an added value of the CPC version; handling it like North & South, I'd thought of that too -> it would be an undeniable plus!!! We could also do the same for the castle battle (after the catapult scene)!

### Megachur — 5 Apr 2012, 14:43

By the way, just to let you know that I regularly update the first post of this topic with lots of information — don't hesitate to read it regularly!!!

### TotO — 5 Apr 2012, 19:28

> Megachur wrote: It's the Windows version that has the archery tournament, which is nice in spirit too -> is it always Robin who wins?

Who knows...

> Megachur wrote: handling it like North & South, I'd thought of that too -> it would be an undeniable plus!!! We could also do the same for the castle battle (after the catapult scene)!

That would indeed vary the playing field and give coherent, dynamic content. Bearing in mind that you'd need to be able to skip that phase of play, for those who want to keep it automatic.

### MacDeath26 — 5 Apr 2012, 19:51

There would also be the possibility of doing battles like Heroes of Might and Magic... North & South's battles are almost action...

With something like HoM&M it would be more of a turn-based wargame... but that would perhaps mean a more complex game in terms of managing the armies.

### TotO — 5 Apr 2012, 20:03

Yes, I was thinking of that too... But the rest is action, so it would change the nature of the game.

### Megachur — 7 Apr 2012, 20:19

See the first post -> the princess bug is fixed!
Please let me know whether it works for you!
If there are other bugs to fix, please report them to me!

### kawickboy — 7 Apr 2012, 20:24

Do you need 2 drives to use it?

### Megachur — 7 Apr 2012, 22:19

> kawickboy wrote: Do you need 2 drives to use it?

No, but it avoids changing disks too often, until I've added handling for the banks above 64 KB, put in track loading and improved the compression!

### MacDeath26 — 9 Apr 2012, 00:53

I've just tried the so-called "princess bug fix" version in the WinAPE emulator.

At one point I get stuck on an "insert disk/side 2"... I tried inserting everything everywhere and it's blocked. It doesn't find anything and doesn't even get to the game itself (just the intro...).

Are the sides given in the game the same as in the .dsk names (Face0 to 3...)? Or not? (It seems they are.)

Is there a particular setting for WinAPE?

The drive B handling doesn't seem to work under WinAPE either, because whichever drive I put it in, it doesn't work.

> version with file-based loading!

That version doesn't seem to work either (WinAPE). When I get to the game (the map — at least I get that far) and start doing things, it asks for side 0 and/or restarts the intro sequence, with glitches to boot, and in fact resets the game.

Mind you, I've only tried it in WinAPE, which isn't a real CPC. I tried with 64K and 128K, and with various CRTCs... Doesn't work.

Do you start it with [RUN"-defend]?

Megachur, how do you start it, and on what? Emulator or real hardware? Which disks do you use: 3", 3½", something else? And on a 664 or a 6128? Which CRTC? 6128 Plus?

I don't think the CRTC has any effect, although with a 6128 Plus... is it better to use the Loco 1.1 ROM or BASIC + Burnin' Rubber?

My WinAPE is version 2.0 alpha, probably an old version lol.

### Megachur — 9 Apr 2012, 05:35

For the files from the zip "DSK.zip" under WinAPE, for the version without the princess bug (which is a development version), the ideal under WinAPE is to:

- put the DSK "DoTC programs.dsk" in drive A
- when you're asked for a disk (side 0, 1, 2, 3), put it in drive B
- and press space now and then if it asks for side x again!

In fact, I put all the executable .bin files on the DSK "DoTC programs.dsk"; that's why it first asks for the side with the exe, then the side with the data (and since the programs DSK doesn't correspond to a side, it asks for the exe's "normal" side, when you actually need to insert the side I created with only the executable programs)! I did that to make development easier for myself, that's all!

Good luck MacDeath (and the others)!

I'll tidy it up properly another time. This morning I optimised the display a bit, and other things related to sprites... but I'm afraid that to really optimise it, quite a lot of code will need changing!

I'm waiting for your creations, gentlemen graphic artists/designers, to inspire me for that, by the way!!!

### MacDeath26 — 9 Apr 2012, 18:18

On that subject — I don't know, but is there the page when you go to see Robin in Sherwood in the Amstrad version? On the Amiga (and 16-bit) there's a special page.

---

## Page 3

### Megachur — 9 Apr 2012, 19:21

> MacDeath26 wrote: On that subject — I don't know, but is there the page when you go to see Robin in Sherwood in the Amstrad version? On the Amiga (and 16-bit) there's a special page.

No, not in the CPC version. I think that when you visit Robin you only get text displayed over the picture with the river in front and the castle in the background!

### kawickboy — 9 Apr 2012, 19:49

Yes, that's it: text over the castle screen.

### Megachur — 10 Apr 2012, 02:11

Well, what about this princess bug then? Is it fixed in the end?

### MacDeath26 — 10 Apr 2012, 03:32

> Yes, that's it: text over the castle screen.

OK, in short a limitation probably due to the 64K of RAM... because otherwise something would have to be reloaded just for that... And, well, it's clear they didn't have the time to put everything in, or the space... In short, another thing we could add eventually.

### Megachur — 11 Apr 2012, 14:58

Well, I think nobody has tested the version without the princess bug (otherwise you'd have noticed two odd things that I removed on purpose)!

Come on, to get you in shape, fellow coders, here's an optimisation from this morning:

Here's a fairly heavily used routine from DIVERS.ASM... you'll notice a loop depending on A (1->9 lords) with a variable execution time: 28 -> 92 nops

```
GETLORD
         PUSH AF
         PUSH DE
         LD   IY,LORDS-16
         LD   DE,16
GETLOR0  ADD  IY,DE
         DEC  A
         JR   NZ,GETLOR0
         POP  DE
         POP  AF
         RET
;
LORDS
```

Once it's been analysed, here's the optimisation I propose, with a fixed execution time: 23 nops!!! Which is even less than the original's best case!

```
	push af
	add a,a ; x2
	add a,a ; x4
	add a,a ; x8
	add a,a ; x16
	db &fd:add a,LORDS-16
	db &fd:ld l,a
	db &fd:adc a,LORDS-16/&100
	db &fd:sub a,l
	db &fd:ld h,a
	pop af
```

If that's not optimisation!

Of course, if I get rid of the interrupts and the use of the system -> I could then do an ex af,af' instead of the push and pop af!

### Megachur — 11 Apr 2012, 15:30

Another one, almost the same, except that it can go over 256, so there's a carry for A in the multiplication by 16 (19×16 = 304 > 256). If there were more regions, you'd just need to use ld h,0 / ld l,a / add hl,hl for example, but that would add a push hl / pop hl as well (+6 +7).

The old one:

```
; 28 -> 172 nops
GETREG
         PUSH AF
         PUSH DE
         LD   IX,REGIONS-16
         LD   DE,16
GETREG0  ADD  IX,DE
         DEC  A
         JR   NZ,GETREG0
         POP  DE
         POP  AF
         RET
REGIONS_LENGTH equ 16
REGIONS
```

My new optimised proposal:

```
; 35 (A = 1 -> 19)
	push af
	add a,a ; x2
	add a,a ; x4
	add a,a ; x8
	add a,a ; x16
	db &dd:ld l,a
	adc a,0
	db &dd:sub l
	db &dd:ld h,a
	db &dd:ld a,l
	db &dd:add a,REGIONS-REGIONS_LENGTH
	db &dd:ld l,a
	db &dd:adc a,REGIONS-REGIONS_LENGTH/&100
	db &dd:sub a,l
	db &dd:add a,h
	db &dd:ld h,a
	pop af
```

Note that the optimised routine is worse for A < 3!!!

### TotO — 11 Apr 2012, 19:04

Having a constant-time routine is a very good thing. Now, there's no need to try to do more than that. Optimising the code is an end-of-project phase. It's only needed if the engine doesn't deliver what it promises, or if time allows.

### Megachur — 11 Apr 2012, 22:51

@TotO: actually, I'm getting a bit impatient while waiting for feedback on the princess bug fix... and of course for a concrete proposal from a graphic artist/designer to improve the game's graphics/design/gameplay!

### TotO — 12 Apr 2012, 00:01

I understand. As I suggested, I'm open to discussing it by email or chat. I already did some tests for a CPC+ version a month ago. So I can help you with the graphics and the gameplay/design, as I helped SyX with Pac-Man. No problem at all.

### Megachur — 12 Apr 2012, 01:55

OK, so I'll wait for your proposals by email so we can discuss them together!

### Megachur — 13 Apr 2012, 02:27

Well, it's going to be a while then -> see you in 2 or 3 years for a new version of DoTC CPC!

### Megachur — 6 May 2012, 15:29

I'm updating page 0 [the first post] of this topic with the latest version, which I'm going to publish for a while.

- Original gameplay, except for the appearance of the princesses -> it still doesn't happen often, because a Saxon lord's castle has to be raided by a Norman lord, and then, depending on a probability, it has to be his wife that is taken rather than gold!!!
- Lots of optimisations, especially of the display... I tried to improve the third joust animation, but I'll only be able to improve it if I change a lot of code -> so that's for later, possibly with new graphics!
- In the changelog you'll also find the changes, and the system vectors that are still used (I'm going to rewrite that part soon).
- Also, I think there's still a bug: when a lord goes into a region as its new master while you're in a region with a castle -> the army automatically goes into garrison!

Don't hesitate to give me feedback if you find any bugs!

Enjoy!

For those interested, the code and the change tracking are here: http://code.google.com/p/amstradz80code/source/browse/#svn%2Ftrunk%2FDefenderOfTheCrown%2FASM
