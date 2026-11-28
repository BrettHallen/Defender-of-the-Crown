BATBACK  DEFB EVENT_SIDE,"BATBACK .DEF"
BATSPR   DEFB EVENT_SIDE,"BATSPR  .SPR"
PLOTTERS DEFB EVENT_SIDE,"PLOTTERS.DEF"

ROBGIVE  DEFB 5,8,28
         DEFB "Robin has sent ",#FC," men to fight at your side.",#FF

EFFECTIF
         DEFB 16,1,22
         DEFB "Men remaining",#F9
         DEFB "Your           Enemy "
         DEFB "army           army  "
         DEFB #F9
         DEFB #FB,"  Soldiers  ",#FB,#F9
         DEFB #FB,"  Knights   ",#FB,#F9
         DEFB #FB," Catapults  ",#FB,#FF

OPTIONS
         DEFB 1,1,13
         DEFB "Tactics?",#F9
         DEFB #FE,"Outflank     ",#FE
         DEFB #FD
         DEFB #FD
         DEFB #FD
         DEFB #FD
         DEFB #FD
         DEFB #FF

HALFTXT
         DEFW HALFTXT1
         DEFW HALFTXT2
         DEFW HALFTXT0
HALFTXT0
         DEFB 4,10,30
         DEFB "Just after the taxes were collected, your sheriff was "
         DEFB "ambushed by Normans... You lose half "
         DEFB "your income, ",#FC," gold pieces, this month.",#FF
HALFTXT1
         DEFB 4,10,30
         DEFB "Norman outlaws have attacked a Saxon tax collector. "
         DEFB "Sir ",#FD," loses half his income, ",#FC
         DEFB " gold pieces, this month.",#FF
HALFTXT2
         DEFB 4,10,30
         DEFB "Robin's men have attacked the Normans. Sir ",#FD
         DEFB " loses half his income, ",#FC
         DEFB " gold pieces, this month.",#FF

CATATXT
         DEFW CATAP1
         DEFW CATAP2
         DEFW CATAP0
CATAP0
         DEFB 4,10,30
         DEFB "Norman spies have sabotaged your catapults. The fabulous "
         DEFB "siege engines are reduced to splinters.",#FF
CATAP1
         DEFB 4,10,30
         DEFB "Norman spies have sabotaged some catapults. Sir ",#FD
         DEFB " loses all his siege weapons.",#FF
CATAP2
         DEFB 4,10,30
         DEFB "Robin and his men have attacked Sir ",#FD,". They stole his "
         DEFB "supplies and destroyed his catapults.",#FF

REVOTXT
         DEFW REVOLT1
         DEFW REVOLT1
         DEFW REVOLT0
REVOLT0
         DEFB 4,10,30
         DEFB "Traitors have stirred up a revolt in your home. You lose "
         DEFB #FC," soldiers retaking your castle.",#FF
REVOLT1
         DEFB 4,10,30
         DEFB "The vassals have revolted against Sir ",#FD
         DEFB ". He loses ",#FC," soldiers retaking his castle.",#FF
DESETXT0
         DEFB 4,10,30
         DEFB #FC," soldiers have deserted your ranks to join the army of "
         DEFB "Sir ",#FD,".",#FF
DESETXT1
         DEFB 4,10,30
         DEFB #FC," soldiers have deserted Sir ",#FD
         DEFB " to join your army.",#FF
DESETXT2
         DEFB 4,10,30
         DEFB #FC," soldiers have deserted Sir ",#FD
         DEFB " to join the army of Sir ",#FD,".",#FF

VIKITXT
         DEFW VIKING1
         DEFW VIKING1
         DEFW VIKING0
VIKING0
         DEFB 4,10,30
         DEFB "A Viking raid threatens your lands. Your army drives off "
         DEFB "the threat, but you lose ",#FC," men in the fighting.",#FF
VIKING1
         DEFB 4,10,30
         DEFB "Sir ",#FD," has lost ",#FC," men in a Viking raid.",#FF

DANETXT
         DEFW DANES1
         DEFW DANES1
         DEFW DANES0
DANES0
         DEFB 4,10,30
         DEFB "The Danes invade England, spreading devastation "
         DEFB "across the land of ",#FD,". Your influence is lost "
         DEFB "in the chaos.",#FF
DANES1
         DEFB 4,10,30
         DEFB "The Danes invade and take the land of ",#FD
         DEFB " from Sir ",#FD,".",#FF
CHANTXT0
         DEFB 4,10,30
         DEFB "Norman spies have sown the seeds of unrest. "
         DEFB "The vassals revolt in ",#FD," and Sir ",#FD
         DEFB " arrives as their new master.",#FF
CHANTXT1
         DEFB 4,10,30
         DEFB "Tired of his tyranny, the vassals of ",#FD," rise up "
         DEFB "against Sir ",#FD,", and Sir ",#FD," arrives as their "
         DEFB "new master.",#FF
CHANTXT2
         DEFB 4,10,30
         DEFB "Tired of his tyranny, the vassals of ",#FD," rise up "
         DEFB "against Sir ",#FD," and beg for your protection.",#FF

NOINTXT  DEFW NOINTXT1
         DEFW NOINTXT2
         DEFW NOINTXT0
NOINTXT0
         DEFB 4,10,30
         DEFB "A plot stirs up the region of ",#FD,". The vassals "
         DEFB "refuse to pay their taxes.",#FF
NOINTXT1
         DEFB 4,10,30
         DEFB "Turned against Sir ",#FD,", the vassals of the region of ",#FD
         DEFB " refuse to pay their taxes this month.",#FF
NOINTXT2
         DEFB 4,10,30
         DEFB "Sir ",#FD," tries to raise the taxes in the region of "
         DEFB #FD,". The vassals refuse to pay this month.",#FF

KNIGTXT
         DEFW KNIGTXT1
         DEFW KNIGTXT2
         DEFW KNIGTXT0
KNIGTXT0
         DEFB 4,10,30
         DEFB "Three German knights come to join your army."
         DEFB #FF
KNIGTXT1
         DEFB 4,10,30
         DEFB "Three German knights come to join the army of Sir "
         DEFB #FD,".",#FF
KNIGTXT2
         DEFB 4,10,30
         DEFB "Three French knights join the army of Sir ",#FD,".",#FF

MONETXT
         DEFW MONETXT1
         DEFW MONETXT2
         DEFW MONETXT0
MONETXT0
         DEFB 4,10,30
         DEFB "Robin has robbed a Norman caravan. He sends twenty "
         DEFB "gold pieces to help your cause.",#FF
MONETXT1
         DEFB 4,10,30
         DEFB "Loyal vassals of Sir ",#FD," send him twenty "
         DEFB "gold pieces in aid.",#FF
MONETXT2
         DEFB 4,10,30
         DEFB "Sir ",#FD," has plundered a Saxon estate, taking "
         DEFB "twenty gold pieces.",#FF
