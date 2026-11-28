;
;TEXTS
;
TOURNOIS
         DEFB 1,9,38
         DEFB "- THE TOURNAMENT -",#F9,#F9
         DEFB "Sir ",#FD," invites"
         DEFB " the knights to Ashby, where the joust"
         DEFB " is being held. It is a day of"
         DEFB " celebration, but the hatreds of war"
         DEFB " remain in everyone's mind."
         DEFB #FF
;
FORFAME
         DEFB 1,10,38
         DEFB "You will fight for glory against Sir ",#FD,#FF
;
STAKES
         DEFB 9,10,20
         DEFB "Choose the stakes",#F9
         DEFB #FE,"   Fame   ",#FE,#F9
         DEFB #FE,"   Land   ",#FE,#FF
;
NOTHIS
         DEFB 1,10,38
         DEFB "This region does not belong to your opponent.",#FF
;
NOTEMPTY
         DEFB 1,10,38
         DEFB "You cannot fight for a region that contains"
         DEFB " a castle.",#FF
;
FORREG
         DEFB 5,10,28
         DEFB "Sir ",#FD," has staked the region of ",#FD,".",#FF
;
FORLEAD
         DEFB 1,10,38
         DEFB "You are staking your fame against Sir ",#FD,".",#FF
;
JOUTVICT
         DEFB 1,5,38
         DEFB "-THE CHAMPION-",#F9
         DEFB "The joust is over, and you are proclaimed champion"
         DEFB " of the tournament. Your skill remains unbeaten, and your"
         DEFB " strength unequalled. News of your victory spreads"
         DEFB " throughout the kingdom...",#FF
;
JOUTSEL
         DEFB 1,1,24
         DEFB #FD,#FD,#FD
         DEFB #FD,#FD,#FD
         DEFB #FD,#FD,#FD
         DEFB #FD,#FD,#FD
         DEFB #FD,#FD,#FD
         DEFB #FD,#FD,#FD
         DEFB #FD,#FD,#FD
         DEFB #FD,#FD,#FD
         DEFB #FD,#FD,#FD
         DEFB #FE,"Read Map",#FE,#FF
;
TXTKILL
         DEFB 3,5,34
         DEFB "-DISGRACE-",#F9
         DEFB "A foul blow brings down your opponent's horse."
         DEFB " It is a black day for all who bear your "
         DEFB "name. You have broken the laws of chivalry and "
         DEFB "are banished from the tournament. Stripped of your lands, "
         DEFB "you return to a castle that now stands empty.",#FF
;
TXTLOST
         DEFB 3,5,34
         DEFB "-DEFEAT-",#F9
         DEFB "Your lance missed the centre of your opponent's "
         DEFB "shield, giving him the chance to unseat you."
         DEFB " So ends your day in the lists at Ashby. You are not"
         DEFB " the champion, but your exploits will live in everyone's mind. "
         DEFB "On the way home, you swear to return and "
         DEFB "win glory at Ashby.",#FF
;
TXTWON
         DEFB 3,5,34
         DEFB "-VICTORY-",#F9
         DEFB "With a mighty blow, you unseat your opponent "
         DEFB "and make him bite the dust to the cheers "
         DEFB "of the crowd.",#FF
;
TXTNUL
         DEFB 3,5,34
         DEFB "-A DRAW-",#F9
         DEFB "Charging at each other, both knights miss "
         DEFB "their mark and stay in the saddle. They ride round the lists and "
         DEFB "take up position for another attempt. Prepare yourself "
         DEFB "for another joust.",#FF

;
TXTVICT
         DEFB 5,8,30
         DEFB "The crowd acclaims your victory in the joust over Sir ",#FD,".",#FF
;
