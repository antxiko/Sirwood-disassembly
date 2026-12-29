# Secrets and bugs

## There are two endings

The castle has six items. The wizard carries the sixth.

**If you beat him while carrying five**, he drops it. You pick it up and the hero steps into the light.

![the good ending](imagenes/final_bueno.gif)

**If you beat him with any other number**, you both vanish, and the one who appears under the light is **the wizard**.

![the bad ending](imagenes/final_malo.gif)

*Both scenes start with the wizard one hit away from falling. That, and how many items are being carried, was written in memory first.*

Both end with the same GAME OVER, and the game never warns you. It is easy to end up with the bad one, because the last three items do not show on the scoreboard.

## The three black slots

![the forest](imagenes/marcador_1.png)

![the cave](imagenes/marcador_2.png)

![the castle](imagenes/marcador_3.png)

*Top, the game with all six items. Bottom, with the colours put in.*

The fourth, fifth and sixth **are drawn**. But those three slots are set to black on black, so nothing shows. It happens in all three phases.

There are versions of the tape going around marked **"f FX"**. We have compared them with the original: all they change is those colours, 12 bytes in the forest, 21 in the cave and 24 in the castle.

## The score never reaches side B

When they start, the cave and the castle check whether a corner of memory says **AIGOR**. If it does, they carry on with the score and high score stored after it. We tried it by writing it there by hand, and it works.

The forest has the routine that writes it. But **nothing ever calls it**. So every phase starts from zero.

## It crosses off the wrong one

Each enemy drops its item only once. To make sure, when you pick one up the game crosses it off a list. But it does not look at whose it was: **it crosses off the first one left**.

If you skip the first and take the second one's item, it crosses off the first. The second will drop it again if you leave its area and come back.

*The list part is checked. We have not gone as far as getting all six from the same enemy.*

## Nobody can touch you

There is a memory cell (0x91E9 in the forest) which, when it is not zero, means **no enemy can touch you**. No key turns it on. It looks like something the authors used for testing.

## Three pictures a second

That is what we measured on our emulator in the forest. Each one is drawn from scratch, with up to four layers of scenery. That is why it is slow.
