# Defender of the Crown CPC+ — English translation

English translation of the CPCrulez forum thread [Defender of the Crown CPC+](https://cpcrulez.fr/forum/viewtopic.php?f=4&t=4796), all 181 posts on 13 pages, **as of Sun 29/Nov/2026**. Times are as the forum shows them (UTC+1). Quoted posts are shown as block quotes; translator's notes are in [square brackets]. Attachments are only visible to signed-in members, so they are not included; images and links are listed under each post.

In this thread **cpcplusplus** is Brice Rive, who programmed the 1989 Amstrad CPC version, and **defendexit** is Laurent Boucher, its graphic artist.

The posts belong to their authors; this translation is for reference alongside [the original thread](https://cpcrulez.fr/forum/viewtopic.php?f=4&t=4796). Two long posts that mostly repeat earlier material (#112's quotation from Wikipedia and #135, genesis8's draft news summary) are summarised in brackets rather than translated in full.

---

### #1 cpcplusplus — 27 Feb 2012, 14:43

*Defender of the Crown CPC+*

That's my game (Defender of the Crown). It caught my eye seeing it here.
What information do you need for the palettes? (I still have the source code somewhere.)

Brice.

### #2 kawickboy — 27 Feb 2012, 14:52

*Re: Colour changes for the CPC+*

Mr Exit himself. Hello.
Defender of the Crown was 64 KB, I think. As you remember it, what would you have changed with 128 KB?

### #3 cpcplusplus — 27 Feb 2012, 15:05

Hello Kawickboy!

Yes, 64 KB. I would have improved the gameplay with less disk access.
The things I messed up on DoC:
- Triggering the princess scenes: a last-minute bug that means you almost never see them — Laurent must hate me for that!
- The sprite animation during the joust. Too choppy.

### #4 kawickboy — 27 Feb 2012, 15:16

I knew it! I nearly always saw them on the ST, and never once on the CPC. I started a topic about it on Phénix a long time ago. You wouldn't have the screens, by any chance?
Are you tempted by a CPC+ colour version? Are you still in touch with Laurent Boucher?

### #5 cpcplusplus — 27 Feb 2012, 15:30

I am still in touch with Laurent.
I don't think we'll have time to do much, but I can pass you some odds and ends.
Here are the princess sprites.
There are also some kissing animations in front of the fireplace that are beautiful!

Image: <http://img204.imageshack.us/img204/7420/princesses.gif>

### #6 kawickboy — 27 Feb 2012, 15:41

There are people here who would be delighted to have your source code.
If you both like, I can interview you for the Phénix site. If you're OK with that, we can swap emails by private message.

### #7 Plissken — 27 Feb 2012, 15:52

And a version for the CPC+ using its extended palette :)
Yay!

### #8 cpcplusplus — 27 Feb 2012, 16:00

I've never touched the Plus.
But it's quite possible to patch the original code for that... just not by me ;-)
I can pass you the source if you're interested. Where should I put it? Here?
I'll ask Laurent whether he fancies a little revival/interview. He's very nostalgic too, so I'd be surprised if he said no.

### #9 kawickboy — 27 Feb 2012, 16:05

> Plissken wrote: And a version for the CPC+ using its extended palette :) Yay!

And the princesses.
OK, I'll send you my email by PM; please keep me posted. You should be able to attach a file when you post on the forum.

### #10 TotO — 27 Feb 2012, 16:24

Hello!
It's always nice to see a guest star drop by the forum, because it's often only a shooting star.
The princesses are very pretty, and indeed I don't remember seeing them on the CPC. (I would have remembered.)
Thank you very much for these few words. I look forward to reading you in an interview, then.
Hoping the source code makes it possible to fix this bug and, why not, make a CPC+ version. :)

> cpcplusplus wrote: Yes, 64 KB. I would have improved the gameplay with less disk access. The things I messed up on DoC: triggering the princess scenes: a last-minute bug that means you almost never see them — Laurent must hate me for that! The sprite animation during the joust. Too choppy.

### #11 hERMOL — 27 Feb 2012, 16:42

> cpcplusplus wrote: I've never touched the Plus. But it's quite possible to patch the original code for that... just not by me ;-) I can pass you the source if you're interested. Where should I put it? Here?

Yes please, I'd quite like to try a few patches.

### #12 cpcplusplus — 27 Feb 2012, 16:49

I admit my visit will probably be brief.
On the other hand, if it lets me pass on a few old things before my disks die :-)
I can't find how to attach a file. The BBCode help mentions an [attachment=][/attachment] tag, but I can't see it. It doesn't look as if it's enabled. (I'm a forum noob.)
I can put it somewhere else and post a link, but that will take me a bit longer.

### #13 TotO — 27 Feb 2012, 16:55

There's a section "Upload attachment" (below the Preview, Submit, etc. buttons).
The [Choose file] button lets you select what you want to post.
The [Add the file] button uploads it to the server.
And finally, click [Submit] below.

### #14 cpcplusplus — 27 Feb 2012, 17:06

Cool! It must be my eyes.
To start with, I'm sending you a zip with all the game's source code as text files.
If you like programming the CPC, there's tons of stuff in there (an asynchronous synth, disk routines, and all the game code).
The data (music, screens and sprites) are all in special formats readable by the game and by utilities I'd written. I must have some sources in OCP format and others. I'll have a look.
To build the game, I can't remember very well, but since I had a special format on the disk, I had little utilities to copy the files and make the master.

### #15 TotO — 27 Feb 2012, 17:14

> cpcplusplus wrote: The data (music, screens and sprites) are all in special formats readable by the game and by utilities I'd written. I must have some sources in OCP format and others. I'll have a look.

That's really cool of you. Thank you! :)

### #16 hERMOL — 27 Feb 2012, 17:34

> cpcplusplus wrote: To start with, I'm sending you a zip with all the game's source code as text files.

Great initiative to share your work! So in the end, how many hours of development for 46 KB zipped?

### #17 cpcplusplus — 27 Feb 2012, 17:38

Lol! I daren't even count.

### #18 cpcplusplus — 27 Feb 2012, 17:48

I've found the data files in the proprietary format (readable by the game).
I've also found a DSK with the sprites readable in OCP.
For the music and the screens there's no trace of the sources, but I found a GIF with the screens as a mosaic.
I'll look for the special utilities (data and disk transfer, that kind of thing) if I still have them.

### #19 Plissken — 27 Feb 2012, 19:03

Very good initiative on your part! It's one of my favourite games on the CPC.
I always wondered how the joust was handled. Is it random when a joust starts? I mean that every now and then you get invited to a joust.
By the way, I also think there was a cheat mode, something like pressing the arrow keys during loading to get Robin as often as you like?

### #20 AsT — 27 Feb 2012, 19:05

Thank you for sharing.
One more question: do you still work at Ubi Soft?

### #21 MacDeath26 — 27 Feb 2012, 19:12

Oh my god, we have guest stars here too? After the R-Type team on CPCwiki, that's cool.

Defender of the Crown — I had it on PC... sadly in the CGA version. But the CPC version is magnificent, the only drawback being that the CPC palette isn't easy because of the lack of greys... the famous "magenta stone" syndrome.
On the other hand, not having colour attributes clearly lets you do superb gradients and dithering. The graphics conversion must have been very intensive.
The CPC was, for example, quite well off compared with the IBM PC version in CGA, of course, because it had a real 16-colour mode. Despite the wide pixels... being on a real 160x200 rather than the ZX Spectrum format of 128x192... lets you work with the area and soften the big pixels.
It also had an advantage over the PC in EGA, which was in fact limited to a fixed palette: 320x200x16 uses the extended CGA palette, so a sort of ZX Spectrum palette in the end, balanced but lacking long gradients (whereas the CPC has better gradients in 3 shades or more... very good for blues in particular). The CGA was still not bad, and could almost make a nice Mode 1... The EGA version still has the advantage of 2 greys instead of one. But the palette is so varied that often not even the 16 "possible" colours get used... practically an 8-colour version in fact.
On the CPC I regret that the gradient between pink and orange turns up too often; I've always thought those colours don't mix well, even if an "automatic, computer-assisted" conversion tends to use them in the same gradients.
On a Plus, the modern advantage is that you could more or less simply redo the conversion from a period ST/Amiga version, or even a PC Windows version in "Super VGA"...
Amiga...
"Modern" Windows...
(PS: add a few pointy nipples...)
Because I think just re-palettising the CPC graphics wouldn't always work that well, given how they were pixelled with the limited CPC palette.
But for its time the game has hugely rich graphic content, and it's the kind of game where the CPC can easily show up a C64, and where the ZX Spectrum is completely ridiculous too... And luckily the French did the conversion; the English would have stuck us with Spectrum-style rubbish... (see HeroQuest...) erk...
Funny/a pity that there wasn't a TO8 version... that would have given us superb graphics for an Amstrad Plus version. But the 8-bit versions arrived a bit late and development on Thomson had long since finished.
Well, if we have the source code, that means we could almost imagine a 128K version with superb overscan pages... on the Plus...

Images: <http://www.mobygames.com/images/shots/l/332297-defender-of-the-crown-dos-screenshot-falling-in-love-with.png>, <http://www.mobygames.com/images/shots/l/767-defender-of-the-crown-dos-screenshot-the-tourmanent-starts-cga.gif>, <http://www.mobygames.com/images/shots/l/3145-defender-of-the-crown-pc-booter-screenshot-inside-the-castle.gif>, <http://www.mobygames.com/images/shots/l/3141-defender-of-the-crown-pc-booter-screenshot-the-tournament-starts.gif>, <http://www.mobygames.com/images/shots/l/304683-defender-of-the-crown-amiga-screenshot-the-saxon-lady-rebeccas.png>, <http://www.mobygames.com/images/shots/l/511834-defender-of-the-crown-windows-screenshot-saxon-lady-rebecca.png>, <http://www.worldofspectrum.org/showscreen.cgi?screen=screens/in-game/d/DefenderOfTheCrown.gif>

### #22 cpcplusplus — 27 Feb 2012, 19:25

> I always wondered how the joust was handled. Is it random when a joust starts? I mean that every now and then you get invited to a joust.

If I remember correctly, if on his turn one of the other Lords can't see much to attack (for example so as not to attack his allies), he prefers to hold a joust. In that case he invites everyone and off it goes.
Note that now that you have the code, you can read it ;)
There was no cheat in the official CPC version.

### #23 cpcplusplus — 27 Feb 2012, 19:32

> One more question: do you still work at Ubi Soft?

No, I'm not in that business at all any more.
MacDeath26: very nice pictures. I don't think I'd ever seen all that.
We redid everything from the ST version (without the source). Just an article that explained the game a bit (I've just found that again too).

### #24 MacDeath26 — 27 Feb 2012, 19:55

> very nice pictures

Yes, the MobyGames site sometimes has very good quality, fairly complete galleries that let you compare lots of versions of the same game. I've posted a few pictures of CPC or even Plus versions there myself when they were missing for games that were particularly beautiful on the Amstrad. In general the games that were very influential in their day (like Defender of the Crown) are very well covered.
The NES version is not great at all, by the way...
A pity there was no Sega version; it would have been very beautiful, but it would no doubt have been a very big cartridge on the Master System... Given the graphic content and the fact that the SMS has 16 colours per pixel, it gets heavy fast, I think... But that console did have a very nice Populous...

> We redid everything from the ST version (without the source).

Hahaha, so you ripped the graphics yourselves like common hackers and crackers... :)
What about the sound? Ported from the ST or not? (I don't really know the CPC version, in fact, but I think I'll fire it up on a real CPC tonight...)
Because, well, in a 64K version with that much graphics, the sound is often neglected on the Amstrad...
Was the wargame/management part hard to code? For the management part, did you just play the ST version and reproduce it, or did you have the "rules of the game" explained a bit more? (I'll take a look at the article...)
Good wargames with rich graphics were sadly often missing on the CPC, I find.
Right now I'm on a revival of Koei games, like L'Empereur, which I had on PC EGA... which only used 8 colours, by the way, but in 640x200... because it was ported from the Japanese NEC PC-88... For information, there was an MSX2 version that looks quite nice, by the way... Ah, the Japanese with their high-resolution graphics modes with plenty of colours, and immoderate use of dithering... (but it's nice).

Images: <http://www.mobygames.com/images/shots/l/141323-l-empereur-msx-screenshot-the-computer-calculates-s.png>, <http://www.mobygames.com/images/shots/l/206377-l-empereur-dos-screenshot-game-start-most-of-the-game-will.png>

### #25 Kris — 27 Feb 2012, 20:05

Nice of you to share all this here; a very fine gesture. Thank you.

### #26 MacDeath26 — 27 Feb 2012, 20:17

Here you go, a bit of comparison on video... Warning: lots of videos, remember to block Flash...
ZX Spectrum: only the music, I couldn't find gameplay... Note that it's no better than the magenta stone all the same... :)
C64:
PC in CGA:
Atari ST:
And finally the Amstrad CPC:
Oh, and a modern phone version... actually an Amiga port, it seems...

[The embedded videos are not in the print view of the thread.]

### #27 MIC — 28 Feb 2012, 00:14

Thank you, Mr Brice! Your 1988/1989 creations are still worth their weight in gold today, so your sources... :)
In my humble opinion, anything to do with the CPC will be welcome — you've knocked on the right door!

### #28 NiNxPe — 28 Feb 2012, 02:24

Since we're talking about a possible CPC+ version, I couldn't resist:

Image: <https://cpcrulez.fr/im4/4/defall1.gif>

### #29 TotO — 28 Feb 2012, 02:30

I know the hour may excuse it, but isn't your image at 50% size? :p

### #30 NiNxPe — 28 Feb 2012, 02:34

Go on... because it's you!!!

### #31 TotO — 28 Feb 2012, 02:43

Nice! Did you start from the ST or Amiga palettes, or do it by trial and error?

### #32 NiNxPe — 28 Feb 2012, 02:51

> TotO wrote: Nice! Did you start from the ST or Amiga palettes, or do it by trial and error?

The ST palette for most of it... and trial and error for the rest. Well spotted!

### #33 cpcplusplus — 28 Feb 2012, 08:02

> Thank you, Mr Brice! Your 1988/1989 creations are still worth their weight in gold today, so your sources... In my humble opinion, anything to do with the CPC will be welcome — you've knocked on the right door!

Cool! And thanks for the compliment. I'll see what other fun stuff I've got.
NiNxPe: very nice palettes!!!

### #34 MacDeath26 — 28 Feb 2012, 14:26

Yes, it looks really good with an ST-like palette...
That said, I still think the most effective thing would almost be to start again from the ST originals or even other versions... That could avoid some stray pixels (left over from the conversion with a more limited palette) and perhaps give a "finer", less blurry result on some details... Or a mix of the original Amstrad conversions and parts redone from the ST version or another... To be seen, of course.
And if you try too hard to be a perfectionist you end up doing nothing, lol... (that one's for me).

### #35 yrizoud — 28 Feb 2012, 15:20

Here is a site that has a number of Jim Sachs's original animation files: <http://www.randelshofer.ch/animations/anims/jim_sachs/thu_jim_sachs.html>
They're in native Deluxe Paint (Amiga) formats; the site has a little Java applet to play them back in the browser.

### #36 defendexit — 28 Feb 2012, 16:13

Hello everyone!
Brice has just told me we're being talked about in this topic :) Here are a few details after reading the previous posts.

When Ubi Soft got the rights to convert Defender, they weren't given the existing pictures (ST or Amiga), or even the code for the jousts, etc... Brice had to redevelop everything, playing for hours and hours to work out his game parameters, poor thing... A ST hacker of the time took care of supplying us with all the pictures. We got them raw. The conversion first gave a result close to a disaster, but the framework was there. All that was left was to push the pixels :)

The Amstrad colours... I think I can still recite the palette and the interleaving in memory by heart... Mauve was unavoidable for shapes: 3 different intensities to go from black to white — a dream, really. The red/orange gradients were too contrasted for that. They found their place naturally when the scene was lit by a fire. Lucky for us, there was no electric lighting yet in the Middle Ages.

The disk format is a "Brice" format, physically readable by a CPC but impossible to copy on a standard machine. Brice used a quirk of the floppy disk controller, which could read formats it couldn't reproduce unless it was modified. In short, we worked on "kitted" machines. I smile with emotion remembering that time. When the game came out, the company in charge of duplication contacted us: they couldn't copy the gold master (the "BAT", bon à tirer) :)

I have plenty of archives to share too. If anyone here can recover data from CPC disks, I'm happy to give them my stock (EXIT + Defender) in exchange for the files. I hope they're still readable...

Best wishes,
Laurent

### #37 hERMOL — 28 Feb 2012, 16:38

Yes, I can tell we're going to discover some gems! I'd be delighted to do that... I'll contact you by PM.

### #38 TotO — 28 Feb 2012, 17:28

> defendexit wrote: When the game came out, the company in charge of duplication contacted us: they couldn't copy the gold master (the "BAT")

Thank you very much, Laurent, for your offer of files and your juicy anecdotes!
So... did you end up doing the copies yourselves with your custom CPC?

### #39 defendexit — 28 Feb 2012, 17:47

Not quite. We just had to explain the formatting we'd used. They hadn't yet had the chance to do it on that disk format. If only we'd had a protection like that on EXIT...

### #40 AsT — 28 Feb 2012, 19:46

@Laurent: which assembler did you work with at the time? A home-made one? Dams, Maxam, Zen?
If it was a home-made assembler that you still have, I'd love that kind of utility.
Thanks for your answer (:

### #41 defendexit — 28 Feb 2012, 19:56

Pyradev

### #42 Megachur — 28 Feb 2012, 20:33

I'd also like to thank you for publishing your sources -> it makes a great many people happy here!!!
For my part, the Amiga version was brilliant! But the CPC version was superb for the machine too (and much awaited)! All the harder if you had to reprogram everything "by eye"!!!
P.S.: if you have the list of what you wanted to do/add at the time and couldn't, we can do it, that's for sure!

### #43 AsT — 28 Feb 2012, 20:42

All the source code was produced with Pyradev. Didn't you have any little home-made tools?
Did you only use OCP for the graphics?

### #44 MacDeath26 — 28 Feb 2012, 20:45

> When the game came out, the company in charge of duplication contacted us: they couldn't copy the gold master (the "BAT")

Lol, they just had to ask some good crackers... :) Mind you, they must have had a hard time cracking DotC. By the way, who cracked DotC? A little chat between creator and cracker would be fun.
Anyway, all this is super interesting, the anecdotes... Thanks loads.
So:
On CPC-Power you're both credited only for DotC and EXIT...
- Did you work on other games, especially Amstrad ones, at the time? (each of you)
- Did you have a hand in other things?
About the way a graphic artist worked back then... how was it organised?
- On another machine, like an ST or Amiga... or even a PC?
- Or on a souped-up CPC?
- And with or without a mouse? (or trackball, or tablet, or whatever...)
- Home-made utilities, DIY, or just Deluxe Paint?
I've also started a twin topic to this one on CPCwiki, which is more international than here (very French...), and it turns out the game didn't seem to be distributed much abroad. Do you know if there were versions for the English, German or Spanish (or other) markets? Indeed we can only find the French version — funny, because, um... the game keeps its original English name...
Anyway, thanks to the sources it may finally be possible to make international versions, because there are quite a lot of Spanish, English, Germans and even Greeks who might enjoy a production like this, on an Amstrad CPC/Plus... I already spend my time telling them that the French productions were so much better because they weren't ZX Spectrum conversions... but Atari ST conversions, kind of...
Then again it's true that this game is a disk version, and over there... they have a fetish for tapes.
Another twist... OK, so you didn't have the sources, and had to copy it by eye from the ST, hack the content such as the pictures and rebuild it more or less from scratch. But, um... since the ST (or any other version, for that matter) isn't based on a Z80, it seems to me you'd have had to start almost from scratch anyway... no? On the other hand, for a coder who has mastered his art, being able to simply read existing code, even for another machine, may take less time to design his own code than analysing the game (by playing it for a while, then)... but I'm not even sure the time saved would be that big, would it? Besides, the ST/Amiga have far more RAM than a CPC (even taking into account that a CPC screen is 16K and an ST screen 32K...), so quite a lot of things could no doubt change.

### #45 defendexit — 28 Feb 2012, 21:17

We had plenty of little home-made tools, of course. My memory fails me, but since you seem to like details, I have a few memories. Brice, if you're passing, correct and add to this, OK?

We had tools to copy the data onto the disks in the special format. Each sector had a well-defined content: code, sprites, screens, music... No directory, obviously, everything by direct access. If I remember correctly, we had one sector per track, going all the way round. The controller can read it, not write it. That's the trick. On our machines we had soldered a switch and a resistor between one of the printer port's contacts and some part of the disk drive. The printer port, under orders from the home-made BIOS, was used to tell the controller to stop writing a sector, otherwise it would overwrite the start :)

I can still see the Ubisoft people's eyes widen when we brought the gold master: "There's only one disk?" It was a compact format... At start-up, Brice threw out the OS to install his own, with just what was needed, to make the best use of the RAM. We spent nights and nights fighting over kilobytes. Brice wanted them for his code, and me for the pictures. Pizza and Kronenbourg consumption was at its peak... All that, if I remember correctly, so that it would run in only 64 KB. To be checked...

But I digress... One last very handy utility: uploading and downloading our work from one CPC to another. It was the age of the Minitel, and we'd chosen the model 1B (is that right?), which had an external socket for its internal modem. Long live the serial port! In the days of EXIT, no Minitel: the backup disks travelled by bike.

It's very nice to talk about all this :)
Bye for now,
Laurent

### #46 MacDeath26 — 28 Feb 2012, 22:16

OK, so you sent each other files by Minitel, the way we "still" do now by email...?
I guess you were as much hardware tinkerers as programmers/artists, lol... How did you learn that kind of hardware hacking? Computer engineering or electronics students? Engineering school? Did Ubi Soft pay for training?

> All that, if I remember correctly, so that it would run in only 64 KB.

Hehe... which goes to show that having the 64K CPC as the entry-level model annoyed everyone in the end... The coders who had to scrape for every last byte, and the games, which in the end had either to load much more or simply have much less content. Combined with tapes... low RAM is a real deal-breaker.
Ah, if only the CPC had had 128K from the start... well, it would have been more expensive and so might not have done as well, lol... Alan Sugar wasn't going to cut his margin, lol...
Thanks again for these details... Anyway, I can tell some people here and elsewhere are going to do proper interviews, more complete and more rigorous...

### #47 TotO — 28 Feb 2012, 22:40

> defendexit wrote: I can still see the Ubisoft people's eyes widen when we brought the gold master: "There's only one disk?" [...] It's very nice to talk about all this.

Of course: using size-6 sectors, that made 240 KB per side for 40 tracks, so 480 KB in total, and uncompressed back then, I imagine?
At Ubisoft they must have been especially pleased to have only one disk to put in the box!
I understand that well, because for R-Type (2012) we spent a lot of time optimising the levels and fighting over bytes to make everything fit in memory. But we didn't go as far as an exotic disk layout, because with 200K per side and well-compressed data we managed in the end. And... no more need to protect against copying...
Yes, it's nice to read too.
PS: thanks for the PM.

### #48 defendexit — 28 Feb 2012, 23:32

A few quick answers to the questions asked:
- Defender's raw pictures were cracked by "tsuno", one of the ST kings at the time.
- Brice had already published a game on the ZX81: "Starfix".
- How a graphic artist's work was organised at the time? Anarchic, plus a few useful exchanges with the publisher's art director.
- Drawing software: mainly OCP Advanced Art Studio.
- RAM: 32 KB for the code, 32 KB for the screen.
- Brice and I met at computer school after the baccalauréat.
- We were already keen on programming and electronics.

Best wishes,
Laurent

### #49 NiNxPe — 29 Feb 2012, 00:23

> MacDeath26 wrote: Yes, it looks really good with an ST-like palette... That said, I still think the most effective thing would almost be to start again from the ST originals or even other versions... [...] (that one's for me)

Having done a few tests from the ST versions, you end up with almost the same as the CPC version...
Sometimes colours had been "removed" (e.g. the gradients of the cloud in the picture of the "trumpeters").
Sometimes improved to be easier to read (e.g. the faces in the crowning).
For a CPC+ conversion, I do think a mix would be best.

### #50 MacDeath26 — 29 Feb 2012, 00:28

> RAM: 32 KB for the code, 32 KB for the screen

32 KB for the screen? Double buffering, or 16 KB for the screen and 16 KB for the graphics data? (Yes, I'm not a coder, so I can't see that in the source code...)
In any case, we can never thank you enough for taking part in this forum like this... And if you still have other contacts from the time, at Ubi or elsewhere, who developed on the CPC in particular, please mention to them the small active community that is eager for such anecdotes and for source code...
Especially since DotC is a type of game that isn't very common on the CPC, I find... Pirates! could have been in that genre if the graphics had been more polished, but it remains very rich and one of the rare games specifically for the 6128 (disk + 128K of RAM)... It's just a pity its graphics are a fairly basic C64 conversion...
But the French often tended to do conversions (or cross-development, at least for the graphics) from the ST and PC... And on that side Ubisoft (and other French companies) did a good job with fairly professional productions... The Mode 1 adventure games, for example: there's actually quite a lot of artwork adapted to the machine and a real 320x200. Whereas the English usually far too often reused the ZX Spectrum version almost unchanged and without a dedicated artist... in 256x192... even for adventure games/wargames that weren't especially animated or scrolling... erf...

More questions (sorry to be a pain...):
- A development like DotC... how long did it take from the start of the project to release/deadline? And EXIT (was it a conversion or your own original production?)
- What do you do now? (without prying)
- What personal computer(s) did you have at the time?
- Which games of the time made a particular impression on you?
- Did you know the demo scene at the time (at least the productions)?
(PS: I'm using "vous" because there are several of you, but also out of respect, really...)

> Having done a few tests from the ST versions, you end up with almost the same as the CPC version... Sometimes colours had been "removed" [...] For a CPC+ conversion, I do think a mix would be best.

Let's compare a bit all the same...
ST:
Amiga:
And, um, I don't have a CPC montage to hand (a pity... well, this already, even without the background).
OK, there are half as many colours "displayable on screen" on the ST, but even so the difference is quite impressive. Especially on the hair... It looks to me as if they spent too many inks on the stone wall and not enough on the girls. A little raster would "easily" allow specific inks for the eyes, the lips and the blouse... (to be checked whether that wasn't done, in fact...). On the old CPC, of course, the 27-colour palette doesn't allow very visible miracles (though a little, precisely by keeping a couple of inks for the eyes, then lips, then blouse... to be seen, of course). The Amiga version being the original/benchmark too, it's true.
In my opinion, on the Amstrad Plus we can clearly do more careful palette work, because the Amiga's 4096 colours... we have them, whereas the ST had 512, which is a lot less... and I think you can see it; it probably counts at least as much as having 16 colours on screen instead of 32... theoretically. The bigger an RGB cube is, the more fine, intermediate colours you have; on the skin in the Amiga version it's quite clear: real flesh pink, whereas on the ST it's, um... almost basic orange...
So start from the Amiga versions (at least for shots like this one, the pretty ladies, that is) and bring them down to 16 colours (though with rasters, patches in Plus sprites...). The back wall wouldn't need so many inks, just good dithering... and in fact the existing CPC background is basically fine (just redo the colour choices... a nice grey gradient with a reflection of the fireplace, perhaps...) and then focus on the girls... On the Amiga the blouse has a fairly transparent look that disappears on the ST and so on the CPC... That's clearly where a 16x16x16 RGB cube allows feats...
Ideally the game would be 2x 720K disks, long live 3½"...
So, hardware sprite patches for more finesse and colours or small details (eyes, lips, jewellery... nipples? :) )
In any case, if it's otherwise just to make a 6128 CPC version and an international version (translations into other languages), the original CPC graphics are perfectly fine. It smells of a job well done (flattery), and it's true that overall it's hard to do better... Except for some of the magenta stone walls... (the intro page in particular): a gradient like black = dark blue = grey = white... and a bit more emphasis on dithering... that might work too.
Anyway, I found this:
And another comparison:

Images: <http://www.mobygames.com/images/shots/l/265226-defender-of-the-crown-atari-st-screenshot-a-saxon-lady-s.png>, <http://www.mobygames.com/images/shots/l/265227-defender-of-the-crown-atari-st-screenshot-the-saxon-lady-rebecca.png>, <http://www.mobygames.com/images/shots/l/266310-defender-of-the-crown-atari-st-screenshot-you-have-rescued.png>, <http://www.mobygames.com/images/shots/l/362997-defender-of-the-crown-atari-st-screenshot-saxon-lady-katharine.png>, <http://www.mobygames.com/images/shots/l/130048-defender-of-the-crown-amiga-screenshot-a-princess-rescued.gif>, <http://www.mobygames.com/images/shots/l/304683-defender-of-the-crown-amiga-screenshot-the-saxon-lady-rebeccas.png>, <http://www.mobygames.com/images/shots/l/266061-defender-of-the-crown-amiga-screenshot-the-saxon-lady-annes.png>, <http://www.mobygames.com/images/shots/l/265225-defender-of-the-crown-amiga-screenshot-the-beautiful-saxon.png>, <http://img204.imageshack.us/img204/7420/princesses.gif>, <http://cpcrulez.fr/forum/download/file.php?id=1018&mode=view>, <http://cpcrulez.fr/forum/download/file.php?id=1026&mode=view>, <http://img41.imageshack.us/img41/3755/defall1.gif>

### #51 NiNxPe — 29 Feb 2012, 00:31

Um, I didn't talk about the princesses...
We can always do better, especially with today's tools and the obvious points you mention.
Personally, I'm not a fan of your blue version (a matter of taste, and there's no arguing about taste).
The ST version is still a good base, and by playing with the colours I think we can get something nice.

### #52 NiNxPe — 29 Feb 2012, 02:22

I see that, like me, many people here are very interested in knowing how things were done back then...
I'm surprised, by the way, that few if any articles at the time (in Amstrad 100% or elsewhere) were written to show us behind the scenes of a game's development...
If any photos of these "custom CPCs" exist, it would be interesting to see what they looked like.
Now that I think of it, I remember a photo in some magazine showing an open CPC (a 464, I think) connected to an ST... I can't remember which game it was for, though...

### #53 Megachur — 29 Feb 2012, 07:16

Well, I imagine that back then it was a frantic rush to get a "decent" game out, so there wasn't really time for "PR"! The teams were also often very small: 1 programmer, 1 artist, 1 musician (a bit like today; a real return to the "source" :) ).
@MacDeath: I think you need to watch the length of your posts; they're almost unreadable there's so much!

### #54 cpcplusplus — 29 Feb 2012, 09:20

Like Laurent, a few comments on the fly:

> I'd also like to thank you for publishing your sources -> it makes a great many people happy here!!!

I'm glad to see some people are going to read the source. It's very rare, after all.

> All the source code was produced with Pyradev. Didn't you have any little home-made tools?

Everything on Pyradev. For me it was love at first sight after Dams and co. Before Pyradev I'd made lots of little programs for assembling and debugging, but I didn't need them any more after that.

> Did you work on other games, especially Amstrad ones, at the time? (each of you)

On the ZX81 I did Surfix, at Ère. On the CPC we did EXIT and DotC at Ubi. I'd also published a little ZX81 program with Hebdogiciel (CRAMP).

> Did you have a hand in other things?

After DotC I worked on three other projects with Ubi, doing their protection: Skateball, Omeyad, Le Maître Absolu.

> OK, so you sent each other files by Minitel, the way we "still" do now by email...?

I'd forgotten about the Minitel thing. Excellent! I must find that program again.

> Of course: using size-6 sectors, that made 240 KB per side for 40 tracks, so 480 KB in total, and uncompressed back then, I imagine?

Exactly. That gives a good 80 KB to spare. Plenty for all the code :)

> A development like DotC... how long did it take from the start of the project to release/deadline? And EXIT (was it a conversion or your own original production?)

EXIT is our original production. We created the game and made it. A lot of work, a lot of fun. No idea how many hours :) DotC was just the implementation, so it was shorter. Laurent, do you remember the dates?

> What personal computer(s) did you have at the time?

We did everything on our Amstrads. That's all I had (and the ZX).

> Did you know the demo scene at the time (at least the productions)?

Not really. I discovered it much later when I made my emulator (CPC++). It's really fascinating.

> If any photos of these "custom CPCs" exist, it would be interesting to see what they looked like.

We didn't modify the machines that much. Just a little extra wire here and there. I'll take a photo of the old thing if I get it out of the cellar :)

Right, back to the present — have a good day!

### #55 TotO — 29 Feb 2012, 09:24

> cpcplusplus wrote: Exactly. That gives a good 80 KB to spare. Plenty for all the code.

Hehe! Hence the saying: "combining the useful with the uncopyable". [A pun on the French saying "joindre l'utile à l'agréable", combining business with pleasure.]

> MacDeath26 wrote: Except for some of the magenta stone walls...

The good thing about you is that we don't need to look at who's posting, since it's a novel every time. :)
I think there's no point going back over the artistic choices of the time; the game is like that and should stay like that on the CPC. As they say, "there's no accounting for taste". Of course we can do things differently with the tools available today; meanwhile, the two princesses really do have their charm on the CPC, as much as they're insipid in the "HD" remake on PC & co.
And above all there's no point throwing out X versions made with resizes done in two seconds, when there are only 8 screens. If a version is to be redone for the CPC+, you'd need to take a bit more care over your work and show imagination by thinking about the whole game for that machine. As you say, for example by using the hardware sprites to bring out certain parts of the pictures, or even animate them... (and I'm not talking about what you think).

### #56 MacDeath26 — 29 Feb 2012, 11:05

I admit I let myself go that time, but then pictures and videos take up space...
Meh, for the magenta walls, I imagine there wasn't that much choice in the CPC palette either. It has the merit of being a nice gradient, no doubt with the right light proportions, and on a monochrome screen it must look great too... And in shots like the castle courtyard or inside the keep (fight/princess rescue scenes...) it contrasts with the dark blue sky and looks very good too, while giving a particular, typically Amstrad visual character that isn't unpleasant.
The black-dark blue-grey-white version isn't perfect either, of course... always that big problem of the single real grey... I mainly posted it to show other possibilities... quickly.
To be perfect, the CPC palette would just have needed 2 more greys and even darker reds/blues/greens (or a few variants of orange... or a very dark version of the yellows, cyan and greens, whose "pastel" versions are too close to the medium versions), and there you have the 5 colours that fix everything and give a real 32-colour palette... but still, having 4096 colours is better. :)
But there you are: in a Plus version we can really indulge in rasters and get a look and a number of on-screen colours closer to the Amiga than the ST... Between the sky and the ground we can free up at least an ink or two... which can change the overall impression quite a lot.

> We didn't modify the machines that much. Just a little extra wire here and there. I'll take a photo of the old thing if I get it out of the cellar.

That kind of hardware tweak would no doubt be interesting and would deserve a page on CPCwiki in the Do It Yourself section.

### #57 defendexit — 29 Feb 2012, 11:24

Telling stories and reading my partner's memories, it's slowly coming back to me:
On my side, I used quite a few little home-made programs to cut out the sprites and touch them up while viewing the animations. I think Defender's pictures weren't compressed. On EXIT, on the other hand, they were compressed "by hand". Crazy stuff: a utility recorded the actions needed to "un-draw" each picture, and the built-in decompressor played back the data produced in reverse! Tiny files, lightning-fast display.

> I'd forgotten about the Minitel thing. Excellent! I must find that program again.

You'd also built in a sort of chat, since the phone didn't work while we were connected :)

> EXIT is our original production. We created the game and made it. A lot of work, a lot of fun. No idea how many hours.

Yes, a lot of fun. A notable release and then suddenly, disaster: a new version of Discology appeared that could copy the game... Three weeks of real commercial life is not much for almost 9 months' work. We were paid in royalties, so you can imagine the outcome. Afterwards we fought hard to get a flat fee instead, then an extra payment, for the tape version. We didn't want to hear about royalties any more :)

> Laurent, do you remember the dates?

EXIT: from spring 87 to the first days of 88.
Defender: a 6-month job, I think. Which dates? I don't remember, but you, Brice, will remember in a moment. For lovers of anecdotes, this one's for you: Brice, you were called up for military service just before Defender CPC came out. You pushed hard to finish the job before putting on the uniform. At the start of your training you squashed the last bugs from a phone box at your barracks: I was at the other end of the line, on your Pyradev, reading the screen out loud while you dictated the fixes to me! Cold sweats at Ubi. I still shudder.

> > What personal computer(s) did you have at the time?
> We did everything on our Amstrads. That's all I had (and the ZX).

I remember having several machines lent by Ubisoft: an Atari ST, an Amiga and even an MSX2...

### #58 MacDeath26 — 29 Feb 2012, 12:09

In the end the CPC version is very faithful to the Technicolor colours of films of this kind... hehe, the wall is purple, the characters' skin is a mix of pink and orange...
And a great film I often watched as a kid, with Tony Curtis and Janet Leigh if I remember rightly... The Black Shield of Falworth ("Les chevaliers du Roi" in French).

Image: <http://www.notrecinema.net/aviscine/images/films/21000/21901__4095.jpg>

### #59 TotO — 29 Feb 2012, 13:08

> MacDeath26 wrote: In the end the CPC version is very faithful to the Technicolor colours of films of this kind...

Hehe, well spotted!

### #60 TotO — 29 Feb 2012, 13:16

> defendexit wrote: On EXIT, on the other hand, they were compressed "by hand". Crazy stuff: a utility recorded the actions needed to "un-draw" each picture, and the built-in decompressor played back the data produced in reverse! Tiny files, lightning-fast display.

MPEG before its time! :)

> A notable release and then suddenly, disaster: a new version of Discology appeared that could copy the game... Three weeks of real commercial life is not much for almost 9 months' work. We were paid in royalties, so you can imagine the outcome.

That's ugly, for sure. But I don't understand... If you'd used the same protection as for Defender, you wouldn't have had that problem? Discology never could copy sectors of size 0, 1 and 6.

> At the start of your training you squashed the last bugs from a phone box at your barracks: I was at the other end of the line, on your Pyradev, reading the screen out loud while you dictated the fixes to me! Cold sweats at Ubi. I still shudder.

Indeed, that's the kind of thing you don't forget... Moments of anguish that become great memories. At Ubi Soft, though, they must have been wetting themselves. But that certainly explains the last-minute princess bug.

### #61 TOUKO — 29 Feb 2012, 13:51

Wow, I love this kind of confession — thanks for sharing it with us...
It's crazy that, unlike what I believed at the time, you had such a hard time getting a game out. I thought you were handsome guys, rolling in money and women, driving sports cars; in fact you're normal blokes. Damn, the myth is shattered, I'm gutted. :)
And it even makes me feel bad about having copied lots of tape/disk games at the time (even if I bought quite a few too).
It also explains why quite a few CPC conversions really weren't great and didn't make use of the machine's capabilities at all.

### #62 MacDeath26 — 29 Feb 2012, 14:11

> You'd also built in a sort of chat, since the phone didn't work while we were connected

The inventors of Messenger... real-time chat and file sharing... hehehe... It would indeed be quite fun to find that again. Was the chat done through the Minitel or the CPC?

### #63 kawickboy — 29 Feb 2012, 15:22

Around 87/88 the electronics magazine Radio-Plans, which regularly published projects for the CPC (the RAM card is an evolution of a project from the end of the 90s), provided the circuit diagram for a box to plug into Minitels with a "reversible" modem ("R"), plus the software to use it. Perhaps it was based on that. You could exchange files with it; the cost was the phone call for whoever made it.
Even 3615 [3515] by Éditions Soracom, which offered downloads of everything their magazines had published as listings from 85 to 91, offered a similar sort of service (but more expensive).

### #64 cpcplusplus — 29 Feb 2012, 15:39

I've just found the program I'd written for transferring files and messages by Minitel.
The hardware was just a plug on the printer port with three wires going to the Minitel's "R" socket. In fact the Minitel was only used for its modem. It's the same thing that was indeed used to download programs by Minitel from some servers.
So cool to remember all this. [The program is attached to the post; the next posts call it the AMSTEL code.]

### #65 cpcplusplus — 29 Feb 2012, 15:46

> But I don't understand... If you'd used the same protection as for Defender, you wouldn't have had that problem? Discology never could copy sectors of size 0, 1 and 6.

We didn't do EXIT's protection. Another hacker did it. A pity, you'll say, but we already had too much work with the game itself. For Defender (which came after), we took care of it ourselves :)
Mind you, we didn't hold back from copying like mad ourselves, either.

### #66 hERMOL — 29 Feb 2012, 16:30

> kawickboy wrote: ...provided the circuit diagram for a box to plug into Minitels with a "reversible" modem ("R"), plus the software to use it. Perhaps it was based on that. You could exchange files with it; the cost was the phone call for whoever made it.

The equivalent of BBS servers, very widespread in the US in the pre-internet era (on C64, Amiga, PC).

### #67 TOUKO — 29 Feb 2012, 17:00

> cpcplusplus wrote: Mind you, we didn't hold back from copying like mad ourselves, either.

LOL, suddenly I feel less guilty. :)
But since then, have you carried on doing things on the CPC or elsewhere for fun???

### #68 NiNxPe — 29 Feb 2012, 18:17

I've often found the topics on CPCrulez interesting, but this!!! A real serial!

### #69 markerror — 29 Feb 2012, 18:34

Hello,
I've just come across this very interesting topic. I'm "horrified" to see how the CPC conversion went. Basically they had you sign a contract and left you to figure out how to produce the game! Sadly that seemed to be a great classic at the time... For arcade conversions, programmers often had just a video of the game!
About the piracy of EXIT, if it's any consolation in hindsight, I don't often see it in the batches of disks of copied games I collect. So it can't have been pirated that much when it came out.
T&J/GPA

### #70 defendexit — 29 Feb 2012, 18:52

Very cool, the AMSTEL code! I think I had the emotion of a learned archaeologist reading the first lines. :)

EXIT's protection was added "on top", whereas Defender was developed around the protection; that's the big difference. Defender's data could be copied by a CPC, but the result necessarily took two disks. Unplayable, even by hacking the code, because you'd have had to change sides all the time... I don't know what the CPC version's sales were, but we never heard of a cracked version.

Brice, be careful when you publish the sources. Having had to dive into the code a bit, I'll remind you that the labels you created in the last weeks of development aren't what you'd call "politically correct". :)

We copied like mad? That's easily said... Um, actually, I think you're right. :) Still, EXIT's crushing financial failure has left me with a deep respect for the concept of copyright ever since. If I remember rightly, for the disk version we each received less than 5,000 francs in royalties in total... That's a few francs an hour, roughly... Not enough to drive a Ferrari, indeed.

### #71 defendexit — 29 Feb 2012, 19:07

Sorry, a small correction: we each received (for EXIT) a little under 10,000 francs.
That seems an interesting piece of information. The contract with Ubi was honoured; nothing to say on that side (we also had a few advances on royalties during development). At the time, video game authors' royalties were much higher than those usual in publishing, for example. The problem was the sales, and of course the design mistakes that affected sales.
Only crazy 25-year-olds (yes, we were old) would agree to work for free for months with no guarantee of earning enough to pay their rent. The game developers we were mixing with at the time had an average age of under 20. So even crazier than us, of course.

### #72 TotO — 29 Feb 2012, 19:32

So did the result with Defender show that the copy protection led to more sales?

### #73 Kris — 29 Feb 2012, 20:26

It's been a long time since we've seen such an interesting thread; all the ingredients to plunge back into the atmosphere of the time!

### #74 NiNxPe — 29 Feb 2012, 21:20

> Kris wrote: It's been a long time since we've seen such an interesting thread; all the ingredients to plunge back into the atmosphere of the time!

Oh, ABSOLUTELY!!! I feel like Marty in Back to the Future reading this!

### #75 MacDeath26 — 29 Feb 2012, 21:28

> I feel like Marty in Back to the Future reading this!

Is your Alzheimer's itching? :)
Funny: on Gamopat there's the classic C64 fanboy troll claiming it's so much more beautiful on the C64, finer, more detailed on the C64... the things you hear...

> we each received (for EXIT) a little under 10,000 francs

For 9 months' work... Were you working on it full time, or more like half time, or part time? What was the minimum wage at the time?

### #76 markerror — 29 Feb 2012, 21:38

> defendexit wrote: EXIT's protection was added "on top", whereas Defender was developed around the protection; that's the big difference. [...] I don't know what the CPC version's sales were, but we never heard of a cracked version.

Hmm, EXIT had the honour of the most famous CPC cracker of the time, Mc Spe. I have a version of it lying around somewhere... I don't know whether it was done soon after the game came out, but I think that cracker was quick.
In any case, second-hand nowadays EXIT isn't an easy game to find. And like all the adventure games, its value reaches tidy sums... If you have any originals left, there's a way to make ends meet. ;)
Defender of the Crown was also cracked (I have a CACH version), but clearly on 3 sides it's rather painful to play... It should be possible to do better now without protection, with the compression routines that are around.
T&J/GPA

### #77 youki — 29 Feb 2012, 21:49

> MacDeath26 wrote: Funny: on Gamopat there's the classic C64 fanboy troll claiming it's so much more beautiful on the C64, finer, more detailed on the C64... the things you hear...

You have to be a CPC fanboy not to notice that the C64 version is much easier on the eyes! But you're forgiven: with a palette like yours it must have killed your eyes as kids, so now you can't see very clearly... :)
More seriously, it's really nice of the authors to have made the code available!

### #78 TotO — 29 Feb 2012, 22:10

I like the C64... in sepia photos. :)
As for DotC, as magnificent as it is on the Amiga and faithful on the CPC, it really isn't memorable on the C64. We've seen better to fly that machine's flag!

### #79 MacDeath26 — 29 Feb 2012, 22:47

Youki, you here...? (Hermol really does let anyone in...) Careful, you're on hostile ground. :)
Jokes aside, as a developer yourself, you must enjoy this kind of topic.

> the C64 version is much easier on the eyes!

Ah yes, given the flat areas without detail... and rarely more than 3 colours per character. In the castle courtyard scene the screen is almost entirely black on the C64... so yes, it doesn't tire the eyes.
By the way, gentlemen developers, had you seen the C64 version at the time?

> Defender of the Crown was also cracked (I have a CACH version), but clearly on 3 sides it's rather painful to play... It should be possible to do better now without protection, with the compression routines that are around.

Well, with 720K 3½" drives being very common nowadays, it clearly makes you smile now. But at the time it was clearly a very good "de facto" protection... Most of the spotty, snotty users we were only had the CPC 6128's factory 3" drive... And with 3" disks at 20 francs... even for a copied game, that's expensive. And since the version used 64K of RAM, the very frequent loading is already heavy, but juggling even more disk sides... is really heavy. Especially since the cracked version had to fix the handling so that it would cope with the number of sides... In short, the cracker must have had a hard time. No, really, well played... win-win on your side... but not for the poor spotty kid who wants to play for free... hehehe...
@Youki: um... you do ColecoVision stuff... that's a Z80 machine, isn't it? So I suppose the source could be useful to you after all?
Oh, and also:

> I have plenty of archives to share too. If anyone here can recover data from CPC disks, I'm happy to give them my stock (EXIT + Defender) in exchange for the files. I hope they're still readable...

I hope that's in progress...

### #80 defendexit — 1 Mar 2012, 03:51

At the start of the job, a few hours a day. A lot of time spent on the scenario. We overdid it a bit at that point, but we were a bit euphoric. :) Very quickly we got to full days. At the end, the last weeks, we were doing 20-hour working days. I took stimulants at times then. I'm talking about EXIT, of course, since the thread's topic is Defender after all. I say Defender, not DotC.
It was a time when I discovered I wasn't lazy, as my failed studies had made me think. You only do well what you love. Full stop. And I'm not only talking about work.
Since I'm taking a moment to drift into the universal, I'll add another layer: our adventures as game creators were possible partly because we got on well, and partly because we were always very interested to find that the other one didn't always agree. We were never afraid to spend hours discussing until we fully understood each other. That's how we won every battle over kilobytes. There was no loser. As long as we hadn't understood each other, we kept talking. Once the matter was settled, we went off happily, each to our own work.

### #81 TOUKO — 1 Mar 2012, 09:32

As a PC Engine developer (homebrew, mind) I see the time I spend on it, obviously without pressure and without a timeline, so I hardly dare imagine the developers of that time...
And I completely agree with you: you only do well what you love.

### #82 Plissken — 1 Mar 2012, 10:50

The CPC/C64 war :)
They're just two computers from the 80s with their strengths and weaknesses; no need for a pissing contest...

### #83 TOUKO — 1 Mar 2012, 11:13

That goes for all machines, and we'd be a bit bored without a little war. :) Still, it has to stay in fun.

### #84 MacDeath26 — 1 Mar 2012, 11:38

> I took stimulants at times then.

Coffee... Guronsan? Erf, Red Bull didn't exist... Cocaine? No, I'm joking.

> I'm talking about EXIT, of course, since the thread's topic is Defender after all.

Actually, the topic is mostly you... your team. And EXIT isn't off topic. It's like an interactive Amstrad 100% article where we're all the interviewers and less constrained by political correctness... since, well, at the time some of us were kids, but that's no longer the case.

> As a PC Engine developer (homebrew, mind) I see the time I spend on it, obviously without pressure and without a timeline, so I hardly dare imagine the developers of that time.

And yet, in France, CPC development was fairly serious, since it was the leading machine in the 8-bit home computer market... And a company like Ubisoft had a certain professionalism, it seems. But look at what was done in England, where the CPC version was often a "spin-off" of the Spectrum version, with a single guy who had 3 weeks to churn out a "playable" CPC version of the Spectrum game. In France not only did the CPC version have to be done, it had to be done well, as it was a big market; elsewhere they had to do it because there was still a market, but a smaller one, so they concentrated above all on the market-leading machines.
That was one of the "surprises" when Keith A. Goodyear and then Bob Pape came to see us on CPCwiki... Finding out that 3 weeks and not a second more were imposed... for the conversion of one of the best shoot-'em-ups of all time. The problem isn't even so much that the Spectrum code was reused, but that in some cases (R-Type in particular) the conversion wasn't even done by the original coder, who hadn't necessarily been told his code would also be used for the CPC, and who didn't necessarily even know the CPC... And the same for the Spectrum artist, who wasn't even hired from the start to do the graphics for both machines... In Spain at least they had good CPC artists... but still conversions from the Spectrum/MSX1, since those 2 machines were neck and neck with the CPC in the market.
It's perhaps a pity that the many great adventure games from Ubi (among others) didn't get international versions; non-action games sometimes had trouble crossing borders... it was before the EEC and Maastricht. In France, having conversions from the Atari ST is a different approach from the outset.
But the CPC/C64 (Spectrum?) war is a bit off topic here, it's true, so it should stay anecdotal and amusing.

### #85 TotO — 1 Mar 2012, 11:40

On P'tit Dop? XD [A children's medicated shampoo brand.]

### #86 kawickboy — 1 Mar 2012, 11:46

Indeed — thanks in advance, Youki, for not posting in the wrong section.

### #87 youki — 2 Mar 2012, 23:00

> kawickboy wrote: Indeed — thanks in advance, Youki, for not posting in the wrong section.

Don't worry, I'm not here to stir up trouble... I'm a coward and there are far too many of you! :)

> @Youki: um... you do ColecoVision stuff... that's a Z80 machine, isn't it?

Yes, the Coleco is a Z80. But what interested me most was the game's management algorithms, more than the code. And for that I think the article is much more interesting for an adaptation. The source wouldn't really transfer to a Coleco. The console has only 1K of RAM and no disk drive... all the "mechanics" would have to be redone... not to mention that the graphics needed wouldn't fit in a cartridge's 32K of ROM (you need bank-switching cartridges, which I refuse to use to stay a "purist"). But for an MSX or ADAM version it could be useful.
But reading you, I've just understood why all the versions were so different. I don't mean the graphics, that's normal, but the gameplay. The ST version was very (too) hard, while the PC version is extremely easy; the Amiga and C64 versions had moderate difficulty; the GBA version is rather hard. The CPC version, I don't know, I never really played it. If each development team didn't have the original design and had to guess the game from the Amiga version, that would indeed produce those differences in the end.

### #88 MacDeath26 — 3 Mar 2012, 02:02

> But for an MSX or ADAM version it could be useful.

For an MSX version it's true that quite a lot of things could probably be ported almost directly. A good MSX2 version with a 256x200x16 mode could be really great, even if the graphics would all have to be redone, since the 16-colour versions are generally 320x200 (or equivalent in the case of the CPC or C64... 160x200 wide pixels).

> The console has only 1K of RAM and no disk drive... all the "mechanics" would have to be redone... (you need bank-switching cartridges, which I refuse to use to stay a "purist").

Ah yes, the second generation... very rustic indeed... And you take the liberty of trashing the CPC. :)
To be honest, I don't think staying a "purist" allows a faithful adaptation of DotC... I mean, it's basically a 16-bit game... and it must have rich graphic content, otherwise the magic isn't there. Even on the CPC we only manage through very many disk accesses... (it must be the same on the C64, by the way... no?) But why not... there are masochists everywhere.

### #89 Megachur — 3 Mar 2012, 08:53

> cpcplusplus wrote: To build the game, I can't remember very well, but since I had a special format on the disk, I had little utilities to copy the files and make the master.

I've just been looking at rebuilding the source code (in WinAPE's editor). I'm missing a file: DIVERS.ASM. It's referenced in LINK.ASM and in MAIN.ASM. Help!

### #90 fano — 3 Mar 2012, 14:27

Caught on late, but this thread is really fascinating; thanks to the authors for this fine gift. And also for all these stories that let us lift the veil a little on a time that was blessed for many of us — thank you!

### #91 defendexit — 3 Mar 2012, 14:50

Hello everyone.
This morning, a little trip to the family attic. Here's the result of the dig. [The photos are attachments.]

### #92 Kris — 3 Mar 2012, 15:44

All excellent!! I can tell there are real little wonders on those old disks. Has anyone already offered to do the dumps?

### #93 TotO — 3 Mar 2012, 15:46

Magnificent!!! hERMOL offered to do it and send the files back, I think.

### #94 Megachur — 3 Mar 2012, 16:09

It's a real archaeological mission! I hope we'll find the DIVERS.ASM file on one of the Defender of the Crown disks!

### #95 defendexit — 3 Mar 2012, 16:37

No worries, we haven't lost anything. :) At worst there are still the listings if the disks are unreadable.
For the dump, yes, several people have offered, thanks, but there's a geographical problem. Anyone in Paris?

### #96 TotO — 3 Mar 2012, 17:43

It's certainly better to do it hand to hand. Dumping the contents is for posterity, and everyone will be happy to be able to look at your work. But the object itself must have sentimental value tied to your adventure; I think you'd better keep that treasure, or entrust it to a "video game museum"*... at the risk of regretting one day having left it with the person who does the dumps.
\* I wonder whether the MO5 association or others are serious about preserving this kind of heritage.

### #97 MIC — 3 Mar 2012, 17:45

I can dump them too; then there's Colissimo [French parcel post]! As soon as it's done, back to the sender! At most they'll leave your home for a week (with someone serious like me :) ). And no dirty tricks: the DSKs belong to you, you're free to share them once it's done.

### #98 defendexit — 3 Mar 2012, 17:56

There are also personal files on these disks. After recovering everything, I'll delete those. The disks themselves I'll gladly leave with the person who makes the transfer possible. Sentimental value, yes of course. But knowing they're with someone who helps write history isn't bad either.

### #99 MIC — 3 Mar 2012, 18:17

Of course, it's a matter of trust. I had a similar request by PM on this very forum, because the person wanted to recover "his first code, the gems of his youth" stored on about ten disks. I did the job, sent him back his disks and his .dsk files, and published nothing. I did him that favour and it all went well (even the bottle of Saint-Émilion, if you're reading :) ).
So I ask absolutely nothing in return; I'm no better than anyone else, I have the kit to do it and I'm a Ch'ti [from northern France]. :) But Hermol can do it too; he's still the leader of the gang.

### #100 kawickboy — 3 Mar 2012, 18:22

Collecting in Paris is possible; dumping I can't do any more, almost all my CPCs have gone over to 3½". Then I can deliver to Amiens/Abbeville/Rouen/Dieppe/Beauvais/...

### #101 defendexit — 3 Mar 2012, 18:26

Brice, did you keep your Minitel? I can see a solution, because I still have an old Kortex 56K modem in my cupboard. :)

### #102 MIC — 3 Mar 2012, 18:31

If you have a 3" drive, an old IDE ribbon cable and 5 minutes' preparation... you can do the transfers yourselves too. Hook it all up to the PC and it's a piece of cake...

### #103 defendexit — 3 Mar 2012, 18:36

A souvenir of EXIT... [attached image]

### #104 TotO — 3 Mar 2012, 18:40

> defendexit wrote: A souvenir of EXIT...

[Reaction to the image.]

### #105 defendexit — 3 Mar 2012, 18:50

Um, the Minitel thing was a joke, eh? :)
Thanks for the tip anyway. We'll get there. On your side, do mention it to your Parisian friends when you get the chance.
A little relic attached, wishing you all a good evening.

### #106 TotO — 3 Mar 2012, 18:56

So we all did the same back then... Graph tracing paper!

### #107 hERMOL — 3 Mar 2012, 19:54

> Megachur wrote: I'm missing a file: DIVERS.ASM. Help!

Yes, that library of routines is missing, and it looks fairly substantial (57 functions). Meanwhile I've made a disk in Rodos D1 format (to read with the Parados or Rodos ROM) with all the game's data files. Copied from the C.A.C.H crack — thanks to T&J for the dump!

### #108 Megachur — 3 Mar 2012, 20:56

> TotO wrote: So we all did the same back then... Graph tracing paper!

Well, that's what we'd been taught at school!

### #109 Yan — 4 Mar 2012, 00:05

Hi all. Well, I'm a bit amazed: I've just got my old PC 1512 back and was looking for some information on dumping all my programs before they become completely unrecoverable, and... I came across this topic, by far the most interesting I've read on game development at that time. And I have to say I loved this game, which I think I managed to finish (though not in every map configuration).
In any case, thank you very much for all the information you're providing, because although I work in IT today, I never really moved in that world, and the computing of the 80s/90s seems as obscure as can be to me. I have a few regrets about not having had the chance to work in that world at that time (even if the working conditions and pay indeed didn't seem up to scratch — go and understand why the stars are always those of cinema, music, fashion... and rarely the creative people, especially in games).
Anyway, I'm pouring my heart out a bit, but I really wanted to tell you that I sincerely think computing and the games world of today owe you more than it seems, and that you're doing a public service by sharing your memories and knowledge, because in 100, 1,000 or 10,000 years you'll be part of history, and historians and archaeologists will be delighted to have a few rare testimonies from that era of the beginnings of computing.
Bye,
Yan

### #110 genesis8 — 5 Mar 2012, 01:58

Hello, a most interesting read.
A side question: who owns the rights to the game? You as programmers, or, as I suppose, Ubi Soft?
Not being a Mac user (nobody can be perfect; I'm already Breton), I can't remember whether there were other Amstrad CPC emulators than CPC++? Would it be possible to have the sources too? Not for me, but I'm sure others would be interested.
I enjoyed playing DotC on the PC, probably on my PC1512, but I don't think I played the CPC version at the time.
If someone were to improve the CPC version (among other things the princess bug) and/or do a CPC+ port, may I make a humble suggestion: do it on a site like SourceForge, where you can use a tool like Subversion, so that those interested can see the code, or even help.
And when I've had some sleep, I think I'll even take the time to write a news item on my site, which is always behind. And if I have courage to spare, a summary of the information given by our two friends, which I'll post here before publishing to avoid writing too much nonsense.

### #111 dlfrsilver — 5 Mar 2012, 01:59

> defendexit wrote: For the dump, yes, several people have offered, thanks, but there's a geographical problem. Anyone in Paris?

Present! I live not far from Paris (77), and I'm equipped to dump the disks (I've sent you a PM). I can also come over in person if needed.

### #112 MacDeath26 — 5 Mar 2012, 12:30

> No worries, we haven't lost anything. At worst there are still the listings if the disks are unreadable.

It's impressive to see that you throw nothing away... and that there was no water damage on top of it all. Or an angry ex... It's Christmas come early.

> There are also personal files on these disks.

Mode 1 porn? :)

> ...historians and archaeologists will be delighted to have a few rare testimonies from that era of the beginnings of computing.

It's true that Ubisoft, now a world giant, started on the CPC (Zombi) and relied heavily on that machine to grow. Infogrames (now Atari) too, though they had their setbacks. For the French, having an 8-bit market largely dominated by a machine as user-friendly as the CPC must have played a part, I think. The CPC allowing graphics to be converted from the Atari ST and PC CGA/EGA, and being well suited to adventure games... it helped develop a "Made in France" touch, I find. Oh, and even the Thomson TO8/MO6 to some extent... Whereas in other European countries, with a much more fragmented 8-bit market (Spectrums, MSX, C64, etc.) and machines not necessarily simple graphically or otherwise, the talent pool takes a hit and so do development costs. A semi-amateur coder only needed a fully equipped, not too expensive CPC 6128. The Spectrum, well, graphically it's not great. The C64 doesn't come with a drive as standard and its BASIC is a bit obscure too. The MSX had several specifications and lots of models never equipped the same way (RAM, drives, sound chips, video...), which killed the range, I find.
As for Cinemaware, I'm no longer sure who got the catalogue rights; they were partnered with NEC for a while, I think. [He then quotes a passage from the French Wikipedia article on Cinemaware: the 2000 relaunch of the name by Lars Fuhrken-Batista, the remastered Defender of the Crown and other titles on GBA, PC, Mac and PlayStation in 2002–2003, new games up to 2008, and the company's purchase by eGames in 2005.] Whoa, it's getting complicated, lol.

> I can't remember whether there were other Amstrad CPC emulators than CPC++

Like WinAPE?

### #113 Papy cpc — 5 Mar 2012, 13:24

> genesis8 wrote: Not being a Mac user [...] I can't remember whether there were other Amstrad CPC emulators than CPC++?

Hi Emmanuel, on the Mac there's Arnold. Originally developed by Kevin Thacker; the Mac OS port was done by Richard Bannister.

### #114 cpcplusplus — 5 Mar 2012, 14:52

Very cool, this thread! I'll look for the missing file (DIVERS.ASM) and post it.

### #115 cpcplusplus — 5 Mar 2012, 14:54

Here it is! I got it out through CPC++'s printer-port emulation. [DIVERS.ASM attached.]

### #116 cpcplusplus — 5 Mar 2012, 14:58

> On the Mac there's Arnold. Originally developed by Kevin Thacker; the Mac OS port was done by Richard Bannister.

I also worked with Richard at the time. I even sent him the CPC++ source when he did the Arnold port. I also exchanged a lot with Kevin on emulation details (especially the CRTC). I ought to release the CPC++ source. My problem is that I don't have time to deal with it.
Bye

### #117 cpcplusplus — 5 Mar 2012, 15:03

> Um, the Minitel thing was a joke, eh?

OK, I'll put it back in the cupboard. :)

### #118 TotO — 5 Mar 2012, 19:49

> genesis8 wrote: ...I can't remember whether there were other Amstrad CPC emulators than CPC++?

I use MacCPC.

### #119 Megachur — 5 Mar 2012, 20:53

> cpcplusplus wrote: Here it is! I got it out through CPC++'s printer-port emulation.

Thank you!

### #120 Kukulcan — 5 Mar 2012, 22:25

Personally I loved the game so much that I still have the original disk at home, even though I no longer have a drive to use it, hehe. In any case, hats off for the magnificent software that was "Defender of the Crown".

### #121 MIC — 5 Mar 2012, 22:35

Apart from XOR, who cracked this game?? With today's compressors it should fit on 2 sides.

### #122 Kukulcan — 5 Mar 2012, 22:47

> MIC wrote: Apart from XOR, who cracked this game?? With today's compressors it should fit on 2 sides.

Then again, sector-level storage with size-6 sectors is rather nice; you can see straight away how much it lets you store:
- Side A: 41 tracks of 8K (but only 6K really used) = 246K, + 4.5K for track 0 = 251.5K
- Side B: the same = 251.5K
- Total = 503K (compared with the standard format's 180 × 2 = 360K, you can see the gain straight away).

Since the author is kind enough to visit the forum, it would be interesting to know whether, for the size-6 sectors, it was 6144 bytes stored out of 8192, or 6250 bytes, since we know that working directly on a CPC to write the data, it's impossible to write the full 8K (for duplicator machines and the like, we have dumps with complete size-6 (8K), size-7 (16K) and size-8 (32K) sectors).

### #123 MIC — 5 Mar 2012, 23:50

The game publishers subcontracted making the box packaging and writing the disks; maybe there's a way to get hold of the machines. A duplicator: my next purchase. :)

### #124 cpcplusplus — 6 Mar 2012, 06:16

> In any case, hats off for the magnificent software that was "Defender of the Crown".

Thank you!

> ...it would be interesting to know whether, for the size-6 sectors, it was 6144 bytes stored out of 8192, or 6250 bytes...

I stored 6000 bytes per track. I don't remember testing whether I could put more. I don't remember the mod I'd made to interrupt the write either. I really must go down to the cellar. :)
Also, I've found three other source files that were missing from the archive: EVENT.ASM, JOUTE.ASM and RAID.ASM. I'm uploading them too.

### #125 MacDeath26 — 6 Mar 2012, 07:25

Well, the file does seem to be filling out. I think it would be good to define volunteers for the various reworkings and remasterings. As for the various tasks to do or possible things:

Old CPC:
- A version without protection, intended for "modern" 720K 3½" drives (why still bother with 3"?) and the HxC floppy emulator.
- Support for both drives... so it's easy to use a 3½" as drive B.
- Fix the few little bugs, of course (so we can see the saucy maiden giving us the eye by the fireside).
- Use 128K of RAM (fewer loads, perhaps optional) to optimise playing comfort.
- The same version but in other languages... for that you'd need to hack the texts from the other versions, at least English, Spanish and German (if there is one), because a good modern Amstrad game should have all of those... On CPCwiki some people are indeed interested and can help, at least on that front. Not sure we'll find a ready-made Greek version... :)
- A ROM or hard-disk version might be nice too.
- Beyond that, nothing prevents more advanced mods: more mini-games, more wargame aspects, etc... or even changed content: overscan pages (probably more feasible with 128K of RAM or a ROM version), somewhat more explicit love scenes... :)

Amstrad Plus:
- Of course the same things as on the old CPC (128K RAM, 720K disks and 3½"... or even ROM or cartridge).
- But with at least "redone" graphics: a richer palette since it's the Plus of course, rasters, patches/animations in hardware sprites, mouse cursor in a hardware sprite too... or even a bit of overscan here and there. All these little demoscene tricks can really give graphics worthy of an Amiga (with wide pixels...), but they can noticeably make the game heavier too.
- Perhaps some music or sound effects via DMA.
- Also see whether supporting "modern" mice would be useful or even possible. Likewise some common modern expansion cards, such as 512K RAM, a mouse port like the Symbiface 2, or whatever...

### #126 TotO — 6 Mar 2012, 19:07

> MacDeath26 wrote: I think it would be good to define volunteers for the various reworkings and remasterings.

Let those who "volunteered" for other projects keep their commitments first before moving on to something else.

> ...or even changed content: overscan pages [...], somewhat more explicit love scenes...

In that case you'll have to make another game...

### #127 Papy cpc — 6 Mar 2012, 20:08

> TotO wrote: In that case you'll have to make another game...

That's really harsh. You know he doesn't have time. He's already got enough work filling pages and pages on the forums reinventing the wheel. :)

### #128 Megachur — 7 Mar 2012, 20:21

As for me, I played the game again last night. What I think needs improving:
- the various animations before and during the action sequences (slightly bigger graphics and more frames, plus optimising the display code)
- the scenes missing compared with the Amiga version
- using the extra 64K to improve loading times

And you?

### #129 Kukulcan — 7 Mar 2012, 20:59

> cpcplusplus wrote: I stored 6000 bytes per track. [...]

Many thanks for the information.

### #130 Megachur — 23 Mar 2012, 07:15

While trying to compile the ASM files, I can't find:
a) EXECARTE (which should be in DIVERS.ASM according to LINK.ASM) and which is used in MAIN.ASM
b) EXEINTRO, which is used in SQUELET.ASM

Thanks for your help!

### #131 cpcplusplus — 27 Mar 2012, 22:58

> While trying to compile the ASM files, I can't find: a) EXECARTE [...] b) EXEINTRO [...]

EXECARTE and EXEINTRO are in SQUELET.ASM, but the version I'd uploaded was corrupt. I've redone the transfer and this version seems OK. Sorry for the errors.

### #132 Megachur — 28 Mar 2012, 07:40

> cpcplusplus wrote: EXECARTE and EXEINTRO are in SQUELET.ASM, but the version I'd uploaded was corrupt. [...]

No need to be sorry; thank you for the quick answer -> I did think something was missing!

### #133 TotO — 28 Mar 2012, 08:19

> Megachur wrote: [smileys]

Does it work?

### #134 Megachur — 29 Mar 2012, 19:53

> TotO wrote: Does it work?

Yes, it's fine: I can assemble all the programs with WinAPE. I was then able to run the MAIN.BIN file... though I had to put the original disk in afterwards... to see whether it worked, and... it works perfectly!!!
I think I need to adapt DISC.ASM to switch it to file loading... rather than the current loading of 6K sectors (8K in the code)!
Question for the author: do you have a DISC.ASM that reads files rather than sectors?

### #135 genesis8 — 29 Mar 2012, 23:37

[genesis8 posts the draft of the news item he plans to publish on his site, asking the authors to check it for mistakes and asking whether he may include a zip of the sources and the pictures from the thread. The draft summarises the thread so far: the CPC version (Ubi Soft, 1989) of Kellyn Beeck's 1986 Cinemaware game was made in about 6 months by Brice Rive (code and copy protection; also author of the CPC++ emulator for the Mac), Laurent Boucher (graphics, mostly in OCP Advanced Art Studio) and Grégory Clément (sound). It recaps the details given above: the earlier game EXIT and its Discology copy, the royalties, the barracks phone-box bug fixing, the uncopyable single-disk sector format, the Minitel transfer program, the 64K RAM limit (32K code, 32K screen) chosen so the game also runs on the CPC 464, development without any source or graphics from other versions (just hours of playing the Atari ST version and a short article about the game), the ST graphics extracted by Tsuno, Laurent's colour choices, and EXIT's "un-drawing" picture compression. It adds that with 128K Brice would have reduced disk access, animated the sprites in the jousts and fixed the bug that greatly reduces the appearance of princesses, that the game has no cheats, and that there is a recent iPhone/iPad version.]

Link: <http://itunes.apple.com/app/defender-of-the-crown/id447552008?mt=8>

### #136 NiNxPe — 30 Mar 2012, 10:53

> Megachur wrote: [...] I think I need to adapt DISC.ASM to switch it to file loading... rather than the current loading of 6K sectors (8K in the code)! Question for the author: do you have a DISC.ASM that reads files rather than sectors?

Um...... wouldn't that mean a CPC+ version is on the horizon, by any chance? :)

### #137 TotO — 30 Mar 2012, 11:30

It would already be good if someone could fix the CPC version.

### #138 NiNxPe — 30 Mar 2012, 18:12

> TotO wrote: It would already be good if someone could fix the CPC version.

OK, yeah, fine, maybe I was dreaming a bit (too much?) there.

### #139 Megachur — 30 Mar 2012, 20:49

Right, I've put in file loading using the system vectors... But as soon as the music data loads at &A200, I get a "bad command" on the next load... If I load at &A100 it works without a problem... The LAST variable is defined as `LAST EQU #B100`. The first music file (THEME.MUS) is &590 long -> &A200 + &580 = &A780! Is that too far up in memory for the file-loading system vectors &BC77, &BC83 and &BC7A?!
Note: this morning I found the answer in a document -> AMSDOS reserves memory from &A700, and the system from &A6FC...

### #140 NiNxPe — 30 Mar 2012, 21:13

> Megachur wrote: Right, I've put in file loading using the system vectors... [...]

I hope you get an answer. It still smells of great motivation!!!

### #141 Phenix — 30 Mar 2012, 21:34

I've just put online the interview with Brice and Laurent done by Kawickboy: <http://amstrad.eu/modules/smartsection/item.php?itemid=250>

### #142 MacDeath26 — 31 Mar 2012, 02:04

Nice interview.

### #143 Megachur — 1 Apr 2012, 07:49

Right, back to the subject... here's a zip with 4 DSKs. Loading by files (with the AMSDOS system vectors). The .BIN files have been assembled; the other files were added to the 4 DSKs with ManageDsk! I tested it this morning and everything works! Now we need to see what we want to improve and optimise, and put a team together!

### #144 hERMOL — 1 Apr 2012, 09:32

Right, I'm splitting the topic; it was starting to get too messy with Prince of Persia... <http://cpcrulez.fr/forum/viewtopic.php?f=4&t=4829&p=19760#p19760>

### #145 TotO — 1 Apr 2012, 10:31

> Megachur wrote: Right, back to the subject... here's a zip with 4 DSKs. [...] I tested it this morning and everything works!

Congratulations!

### #146 Megachur — 1 Apr 2012, 10:56

> hERMOL wrote: Right, I'm splitting the topic; it was starting to get too messy with Prince of Persia...

Yeah, some topics totally drift off sometimes!!!

### #147 genesis8 — 1 Apr 2012, 23:36

Well, I've finally posted the news item on my site, with a few corrections to the text posted here. There's still time for me to fix any error you point out.

### #148 Megachur — 3 Apr 2012, 06:00

Message to the authors: do you authorise publishing any changes to the original source code?
Message to everyone: I've opened another topic to look at the changes to make to the original code: <http://cpcrulez.fr/forum/viewtopic.php?f=4&t=4830>

### #149 Longshot — 3 Apr 2012, 13:53

> I'm "horrified" to see how the CPC conversion went. Basically they had you sign a contract and left you to figure out how to produce the game!

Sadly it was often like that in the 80s. And that's when you were lucky enough to sign a real contract... You can't say the companies of the time helped authors much either. Ubi, with its "development studio" at the château at the end of the 80s, paid 20,000 francs per conversion. That seemed nice, except that the shifting "specifications" of the games being "converted" made it barely profitable in the end.

> Only crazy 25-year-olds (yes, we were old) would agree to work for free for months with no guarantee of earning enough to pay their rent. [...]

Living on programming and fresh water...

> After DotC I worked on three other projects with Ubi, doing their protection: Skateball [...]

On that subject, Ubi had sent me a protection to test. I sent them back the protection cracked, and that's how I got to know Rubi, who sent me back the game with another, stronger protection of his own. It seems the first protection I'd seen was the one for the version intended for the English market...

### #150 kawickboy — 3 Apr 2012, 13:58

Why make different protections for different countries? Apart from the fact that in France we sometimes had protections that only aimed to beat Discology, which was the main product in France, while next door an ordinary English ProCopy could copy the game — what was the point?

### #151 cpcplusplus — 4 Apr 2012, 21:08

> Message to the authors: do you authorise publishing any changes to the original source code?

Yes, no problem.

### #152 Megachur — 7 Apr 2012, 11:14

I've completely fixed the princess bug!!! There were actually several bugs, and some things were missing too (like at the wedding, when the lord withdraws). Enjoy -> delivered in the other topic!!!

### #153 MacDeath26 — 7 Apr 2012, 12:02

Nice, you've just fixed another atrocity caused by the French army... :)

### #154 Megachur — 7 Apr 2012, 13:20

> MacDeath26 wrote: Nice, you've just fixed another atrocity caused by the French army...

Have you tested it?

### #155 Megachur — 10 May 2012, 19:24

By the way, a few days ago I posted (in the other "Improvements DoTC" thread) a new optimised version... It's an intermediate version with the original gameplay/graphics, before improvements! Thanks in advance for your tests and feedback!

### #156 marcel — 2 Nov 2016, 14:32

Hi, I'm arriving long after this thread was alive, but it was a real pleasure to read. If the authors are still around: well done for your work and a huge thank you for sharing it and the anecdotes. THANK YOU

### #157 dlfrsilver — 2 Nov 2016, 14:56

Yes, I'd like to thank them too: thank you Brice and Laurent, it's really very kind of you!!!

### #158 MUSICMAN3512 — 15 Feb 2017, 06:45

Sorry to dig up a topic more than 4 years old... So here's a Plus version of the DotC screens, from the old-CPC version supplied in this thread:

Image: <http://cpcrulez.fr/im4/2/DOTC_Screens.png>

### #159 TotO — 15 Feb 2017, 09:03

Magnificent. You're completely forgiven!

### #160 boissetar — 15 Feb 2017, 12:44

Magnificent. I hope we'll one day see a CPC+ version with these graphics. Also very happy to see TotO on a forum again.

### #161 remax — 15 Feb 2017, 14:04

Ah... now there's a real "PLUS".

### #162 MUSICMAN3512 — 15 Feb 2017, 22:17

> remax wrote: Ah... now there's a real "PLUS"

Lol, I was going to say that.

### #163 EricM — 16 Feb 2017, 16:45

Magnificent — what more ("PLUS") can I say? BRAVO

### #164 genesis8 — 16 Feb 2017, 20:32

I confirm, it's "trognon" (too cute).

### #165 MUSICMAN3512 — 19 Feb 2017, 04:31

By the way, has anyone managed to open the 2 .dsk files that are supposed to contain the sprites? Because I can't. Meanwhile, 2 more screens:

Images: <http://cpcrulez.fr/im4/2/LadyAnne1.png>, <http://cpcrulez.fr/im4/2/Feu_de_camps.png>

### #166 Megachur — 19 Feb 2017, 08:36

Have a look with these. [Attachments: DoTC_decompress_spr_file.asm and DoTC_decompress_def_file.asm, plus system_load_file.asm and system_write_file.asm, which go in a ../include folder.]
--> I think the screens converted to CPC+ are great too! A pity I don't have a Plus to see them for real...

### #167 Megachur — 19 Feb 2017, 08:39

Oh, and also: there are several princess screens in the Amiga version! 4? --> In fact there are quite a lot of extra screens that don't exist on the CPC at all! For example, see <http://panda.net.au/dotc/>, or <http://hol.abime.net/4379/screenshot>, or better still for the Amiga version: <http://www.mobygames.com/game/defender-of-the-crown/screenshots>

### #168 hERMOL — 19 Feb 2017, 12:36

A DotC extended version in sight?

### #169 kawickboy — 19 Feb 2017, 12:40

Pretty. Some screens even look better than on the ST. Has the bug that prevented rescuing the princesses been fixed?

### #170 MUSICMAN3512 — 19 Feb 2017, 19:11

> kawickboy wrote: Pretty. Some screens even look better than on the ST.

Yes, I preferred to avoid the easy way. Actually, it's precisely the princesses I find a bit botched/rushed in the Atari ST version.

### #171 MUSICMAN3512 — 19 Feb 2017, 22:11

Right, come on, while I'm on a roll:

Images: <http://cpcrulez.fr/im4/2/Lady%20Rosalind.png>, <http://cpcrulez.fr/im4/2/Lady%20Rebecca.png>, <http://cpcrulez.fr/im4/2/Lady%20Katherine1.png>, <http://cpcrulez.fr/im4/2/Lady%20Anne1.png>

### #172 MUSICMAN3512 — 20 Feb 2017, 03:11

I promise I'll stop for today:

Images: <http://cpcrulez.fr/im4/2/End.png>, <http://cpcrulez.fr/im4/2/Residential%20Building.png>, <http://cpcrulez.fr/im4/2/Stained%20Glass.png>, <http://cpcrulez.fr/im4/2/Finale.png>, <http://cpcrulez.fr/im4/2/Horse%20batlle.png>

### #173 Megachur — 20 Feb 2017, 07:37

@MUSICMAN3512: did you manage to recover DotC's "original" SPR and SCR files with the sources I posted?

### #174 MUSICMAN3512 — 20 Feb 2017, 08:06

No, sadly. ASM and I don't get along!

### #175 garvalf — 21 Feb 2017, 21:08

Those colours... it's splendid!! It's true it's prettier than the ST version. (I played it on the Amiga.)

### #176 MUSICMAN3512 — 23 Feb 2017, 02:49

> Megachur wrote: @MUSICMAN3512: did you manage to recover DotC's "original" SPR and SCR files with the sources I posted?

Would it be possible to have screenshots (.png for example)?

### #177 Megachur — 24 Feb 2017, 08:21

@MUSICMAN3512: I hope I'm not mistaken, but here's what I found (screens + sprites). [Attachments: Original_Screen_DEF.7z and Original_Screen_SPR.7z.]

### #178 Guybrush — 25 Feb 2017, 15:54

Hi, a little test on the old CPC, with Rhino's software (too little used, in my opinion), in mode 0 with 64 colours (it doesn't flicker too much). No retouching, quick transfers; it can no doubt be done much better, but you can clearly make out a brunette (Katharine.gif), a chestnut-haired one (Rebecca.gif), a redhead (Rosalind.gif) and a blonde (Anne.gif). Animated eyes as a bonus. [The four GIFs are attachments.]

### #179 dlfrsilver — 2 Mar 2017, 10:27

Just sublime!!!!

### #180 garvalf — 4 Mar 2017, 00:08

Superb. That's it, I'm in love!

### #181 Xavier — 5 Mar 2017, 05:07

Yes, very beautiful indeed. But seeing these drawings, I wonder whether these portraits would gain from being a little closer to the customs of the time... Hair was long, but it was inconceivable to appear bare-headed or with a dishevelled mane: <http://www.leblogducheveu.com/2012/03/les-femmes-et-leurs-cheveux-au-moyen.html>
It all depends on the circumstances of the scene, but well... I'm nitpicking a bit. Because: an indoor scene, dim lighting and a nightgown (just one model!)... You shouldn't have come in without knocking... and without an appointment! :)
