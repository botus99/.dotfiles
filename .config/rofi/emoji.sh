#!/bin/sh
# =========================================================================== #
# Name:        emoji.sh
# Author:      botus99
# Created:     2026-03-08
# Description: use rofi for selecting emojis
# =========================================================================== #

dir="$HOME/.config/rofi"
theme='emoji'

# GNU cut doesn't grok UTF-8.
EMOJI=$(sed '1,/^exit/d' $0 | rofi -dmenu -i -l 10 -fn Symbola:size=20 -theme ${dir}/${theme}.rasi | grep -Po '^[^ ]*')
if [ "$EMOJI" ]; then
	printf %s "$EMOJI" | xclip -i
	sleep 0.1
	xdotool click 2
	exit $?
fi

# this list was created with...
# curl -sL 'https://raw.githubusercontent.com/milesj/emojibase/master/packages/data/en/data.raw.json' | jq -r '.[] | .emoji + "  " + (.label | ascii_upcase) + "  " + ((.tags // []) | map("#" + .) | join(" "))'

exit 1
🇦  REGIONAL INDICATOR A  
🇧  REGIONAL INDICATOR B  
🇨  REGIONAL INDICATOR C  
🇩  REGIONAL INDICATOR D  
🇪  REGIONAL INDICATOR E  
🇫  REGIONAL INDICATOR F  
🇬  REGIONAL INDICATOR G  
🇭  REGIONAL INDICATOR H  
🇮  REGIONAL INDICATOR I  
🇯  REGIONAL INDICATOR J  
🇰  REGIONAL INDICATOR K  
🇱  REGIONAL INDICATOR L  
🇲  REGIONAL INDICATOR M  
🇳  REGIONAL INDICATOR N  
🇴  REGIONAL INDICATOR O  
🇵  REGIONAL INDICATOR P  
🇶  REGIONAL INDICATOR Q  
🇷  REGIONAL INDICATOR R  
🇸  REGIONAL INDICATOR S  
🇹  REGIONAL INDICATOR T  
🇺  REGIONAL INDICATOR U  
🇻  REGIONAL INDICATOR V  
🇼  REGIONAL INDICATOR W  
🇽  REGIONAL INDICATOR X  
🇾  REGIONAL INDICATOR Y  
🇿  REGIONAL INDICATOR Z  
😀  GRINNING FACE  #cheerful #cheery #face #grin #grinning #happy #laugh #nice #smile #smiling #teeth
😃  GRINNING FACE WITH BIG EYES  #awesome #big #eyes #face #grin #grinning #happy #mouth #open #smile #smiling #teeth #yay
😄  GRINNING FACE WITH SMILING EYES  #eye #eyes #face #grin #grinning #happy #laugh #lol #mouth #open #smile #smiling
😁  BEAMING FACE WITH SMILING EYES  #beaming #eye #eyes #face #grin #grinning #happy #nice #smile #smiling #teeth
😆  GRINNING SQUINTING FACE  #closed #eyes #face #grinning #haha #hahaha #happy #laugh #lol #mouth #open #rofl #smile #smiling #squinting
😅  GRINNING FACE WITH SWEAT  #cold #dejected #excited #face #grinning #mouth #nervous #open #smile #smiling #stress #stressed #sweat
🤣  ROLLING ON THE FLOOR LAUGHING  #crying #face #floor #funny #haha #happy #hehe #hilarious #joy #laugh #lmao #lol #rofl #roflmao #rolling #tear
😂  FACE WITH TEARS OF JOY  #crying #face #feels #funny #haha #happy #hehe #hilarious #joy #laugh #lmao #lol #rofl #roflmao #tear
🙂  SLIGHTLY SMILING FACE  #face #happy #slightly #smile #smiling
🙃  UPSIDE-DOWN FACE  #face #hehe #smile #upside-down
🫠  MELTING FACE  #disappear #dissolve #embarrassed #face #haha #heat #hot #liquid #lol #melt #melting #sarcasm #sarcastic
🫫  CRACKING FACE  #breaking #crumbling #masking #resilience #reveal #tension #transformation
😉  WINKING FACE  #face #flirt #heartbreaker #sexy #slide #tease #wink #winking #winks
😊  SMILING FACE WITH SMILING EYES  #blush #eye #eyes #face #glad #satisfied #smile #smiling
😇  SMILING FACE WITH HALO  #angel #angelic #angels #blessed #face #fairy #fairytale #fantasy #halo #happy #innocent #peaceful #smile #smiling #spirit #tale
🥰  SMILING FACE WITH HEARTS  #3 #adore #crush #face #heart #hearts #ily #love #romance #smile #smiling #you
😍  SMILING FACE WITH HEART-EYES  #143 #bae #eye #face #feels #heart-eyes #hearts #ily #kisses #love #romance #romantic #smile #xoxo
🤩  STAR-STRUCK  #excited #eyes #face #grinning #smile #star #starry-eyed #wow
😘  FACE BLOWING A KISS  #adorbs #bae #blowing #face #flirt #heart #ily #kiss #love #lover #miss #muah #romantic #smooch #xoxo #you
😗  KISSING FACE  #143 #date #dating #face #flirt #ily #kiss #love #smooch #smooches #xoxo #you
☺️  SMILING FACE  #face #happy #outlined #relaxed #smile #smiling
😚  KISSING FACE WITH CLOSED EYES  #143 #bae #blush #closed #date #dating #eye #eyes #face #flirt #ily #kisses #kissing #smooches #xoxo
😙  KISSING FACE WITH SMILING EYES  #143 #closed #date #dating #eye #eyes #face #flirt #ily #kiss #kisses #kissing #love #night #smile #smiling
🥲  SMILING FACE WITH TEAR  #face #glad #grateful #happy #joy #pain #proud #relieved #smile #smiley #smiling #tear #touched
😋  FACE SAVORING FOOD  #delicious #eat #face #food #full #hungry #savor #smile #smiling #tasty #um #yum #yummy
😛  FACE WITH TONGUE  #awesome #cool #face #nice #party #stuck-out #sweet #tongue
😜  WINKING FACE WITH TONGUE  #crazy #epic #eye #face #funny #joke #loopy #nutty #party #stuck-out #tongue #wacky #weirdo #wink #winking #yolo
🤪  ZANY FACE  #crazy #eye #eyes #face #goofy #large #small #zany
😝  SQUINTING FACE WITH TONGUE  #closed #eye #eyes #face #gross #horrible #omg #squinting #stuck-out #taste #tongue #whatever #yolo
🤑  MONEY-MOUTH FACE  #face #money #money-mouth #mouth #paid
🤗  SMILING FACE WITH OPEN HANDS  #face #hands #hug #hugging #open #smiling
🤭  FACE WITH HAND OVER MOUTH  #face #giggle #giggling #hand #mouth #oops #realization #secret #shock #sudden #surprise #whoops
🫢  FACE WITH OPEN EYES AND HAND OVER MOUTH  #amazement #awe #disbelief #embarrass #eyes #face #gasp #hand #mouth #omg #open #over #quiet #scared #shock #surprise
🫣  FACE WITH PEEKING EYE  #captivated #embarrass #eye #face #hide #hiding #peek #peeking #peep #scared #shy #stare
🤫  SHUSHING FACE  #face #quiet #shh #shush #shushing
🤔  THINKING FACE  #chin #consider #face #hmm #ponder #pondering #thinking #wondering
🫡  SALUTING FACE  #OK #face #good #luck #ma’am #respect #salute #saluting #sir #troops #yes
🤐  ZIPPER-MOUTH FACE  #face #keep #mouth #quiet #secret #shut #zip #zipper #zipper-mouth
🤨  FACE WITH RAISED EYEBROW  #disapproval #disbelief #distrust #emoji #eyebrow #face #hmm #mild #raised #skeptic #skeptical #skepticism #surprise #what
😐  NEUTRAL FACE  #awkward #blank #deadpan #expressionless #face #fine #jealous #meh #neutral #oh #shade #straight #unamused #unhappy #unimpressed #whatever
😑  EXPRESSIONLESS FACE  #awkward #dead #expressionless #face #fine #inexpressive #jealous #meh #not #oh #omg #straight #uh #unhappy #unimpressed #whatever
😶  FACE WITHOUT MOUTH  #awkward #blank #expressionless #face #mouth #mouthless #mute #quiet #secret #silence #silent #speechless
🫥  DOTTED LINE FACE  #depressed #disappear #dotted #face #hidden #hide #introvert #invisible #line #meh #whatever #wtv
😶‍🌫️  FACE IN CLOUDS  #absentminded #clouds #face #fog #head
😏  SMIRKING FACE  #boss #dapper #face #flirt #homie #kidding #leer #shade #slick #sly #smirk #smug #snicker #suave #suspicious #swag
😒  UNAMUSED FACE  #... #bored #face #fine #jealous #jel #jelly #pissed #smh #ugh #uhh #unamused #unhappy #weird #whatever
🙄  FACE WITH ROLLING EYES  #eyeroll #eyes #face #rolling #shade #ugh #whatever
😬  GRIMACING FACE  #awk #awkward #dentist #face #grimace #grimacing #grinning #smile #smiling
😮‍💨  FACE EXHALING  #blow #blowing #exhale #exhaling #exhausted #face #gasp #groan #relief #sigh #smiley #smoke #whisper #whistle
🤥  LYING FACE  #face #liar #lie #lying #pinocchio
🫨  SHAKING FACE  #crazy #daze #earthquake #face #omg #panic #shaking #shock #surprise #vibrate #whoa #wow
🙂‍↔️  HEAD SHAKING HORIZONTALLY  #head #horizontally #no #shake #shaking
🙂‍↕️  HEAD SHAKING VERTICALLY  #head #nod #shaking #vertically #yes
😌  RELIEVED FACE  #calm #face #peace #relief #relieved #zen
😔  PENSIVE FACE  #awful #bored #dejected #died #disappointed #face #losing #lost #pensive #sad #sucks
😪  SLEEPY FACE  #crying #face #good #night #sad #sleep #sleeping #sleepy #tired
🤤  DROOLING FACE  #drooling #face
😴  SLEEPING FACE  #bed #bedtime #face #good #goodnight #nap #night #sleep #sleeping #tired #whatever #yawn #zzz
🫩  FACE WITH BAGS UNDER EYES  #bags #bored #exhausted #eyes #face #fatigued #late #sleepy #tired #weary
😷  FACE WITH MEDICAL MASK  #cold #dentist #dermatologist #doctor #dr #face #germs #mask #medical #medicine #sick
🤒  FACE WITH THERMOMETER  #face #ill #sick #thermometer
🤕  FACE WITH HEAD-BANDAGE  #bandage #face #head-bandage #hurt #injury #ouch
🤢  NAUSEATED FACE  #face #gross #nasty #nauseated #sick #vomit
🤮  FACE VOMITING  #barf #ew #face #gross #puke #sick #spew #throw #up #vomit #vomiting
🤧  SNEEZING FACE  #face #fever #flu #gesundheit #sick #sneeze #sneezing
🥵  HOT FACE  #dying #face #feverish #heat #hot #panting #red-faced #stroke #sweating #tongue
🥶  COLD FACE  #blue #blue-faced #cold #face #freezing #frostbite #icicles #subzero #teeth
🥴  WOOZY FACE  #dizzy #drunk #eyes #face #intoxicated #mouth #tipsy #uneven #wavy #woozy
😵  FACE WITH CROSSED-OUT EYES  #crossed-out #dead #dizzy #eyes #face #feels #knocked #out #sick #tired
😵‍💫  FACE WITH SPIRAL EYES  #confused #dizzy #eyes #face #hypnotized #omg #smiley #spiral #trouble #whoa #woah #woozy
🤯  EXPLODING HEAD  #blown #explode #exploding #head #mind #mindblown #no #shocked #way
🤠  COWBOY HAT FACE  #cowboy #cowgirl #face #hat
🥳  PARTYING FACE  #bday #birthday #celebrate #celebration #excited #face #happy #hat #hooray #horn #party #partying
🥸  DISGUISED FACE  #disguise #eyebrow #face #glasses #incognito #moustache #mustache #nose #person #spy #tache #tash
😎  SMILING FACE WITH SUNGLASSES  #awesome #beach #bright #bro #chilling #cool #face #rad #relaxed #shades #slay #smile #style #sunglasses #swag #win
🤓  NERD FACE  #brainy #clever #expert #face #geek #gifted #glasses #intelligent #nerd #smart
🧐  FACE WITH MONOCLE  #classy #face #fancy #monocle #rich #stuffy #wealthy
😕  CONFUSED FACE  #befuddled #confused #confusing #dunno #face #frown #hm #meh #not #sad #sorry #sure
🫤  FACE WITH DIAGONAL MOUTH  #confused #confusion #diagonal #disappointed #doubt #doubtful #face #frustrated #frustration #meh #mouth #skeptical #unsure #whatever #wtv
😟  WORRIED FACE  #anxious #butterflies #face #nerves #nervous #sad #stress #stressed #surprised #worried #worry
🙁  SLIGHTLY FROWNING FACE  #face #frown #frowning #sad #slightly
☹️  FROWNING FACE  #face #frown #frowning #sad
😮  FACE WITH OPEN MOUTH  #believe #face #forgot #mouth #omg #open #shocked #surprised #sympathy #unbelievable #unreal #whoa #wow #you
😯  HUSHED FACE  #epic #face #hushed #omg #stunned #surprised #whoa #woah
😲  ASTONISHED FACE  #astonished #cost #face #no #omg #shocked #totally #way
😳  FLUSHED FACE  #amazed #awkward #crazy #dazed #dead #disbelief #embarrassed #face #flushed #geez #heat #hot #impressed #jeez #what #wow
🫪  DISTORTED FACE  #anxiety #bloated #panic #shocked #surprised #vulnerable
🥺  PLEADING FACE  #begging #big #eyes #face #mercy #not #pleading #please #pretty #puppy #sad #why
🥹  FACE HOLDING BACK TEARS  #admiration #aww #back #cry #embarrassed #face #feelings #grateful #gratitude #holding #joy #please #proud #resist #sad #tears
😦  FROWNING FACE WITH OPEN MOUTH  #caught #face #frown #frowning #guard #mouth #open #scared #scary #surprise #what #wow
😧  ANGUISHED FACE  #anguished #face #forgot #scared #scary #stressed #surprise #unhappy #what #wow
😨  FEARFUL FACE  #afraid #anxious #blame #face #fear #fearful #scared #worried
😰  ANXIOUS FACE WITH SWEAT  #anxious #blue #cold #eek #face #mouth #nervous #open #rushed #scared #sweat #yikes
😥  SAD BUT RELIEVED FACE  #anxious #call #close #complicated #disappointed #face #not #relieved #sad #sweat #time #whew
😢  CRYING FACE  #awful #cry #crying #face #feels #miss #sad #tear #triste #unhappy
😭  LOUDLY CRYING FACE  #bawling #cry #crying #face #loudly #sad #sob #tear #tears #unhappy
😱  FACE SCREAMING IN FEAR  #epic #face #fear #fearful #munch #scared #scream #screamer #screaming #shocked #surprised #woah
😖  CONFOUNDED FACE  #annoyed #confounded #confused #cringe #distraught #face #feels #frustrated #mad #sad
😣  PERSEVERING FACE  #concentrate #concentration #face #focus #headache #persevere #persevering
😞  DISAPPOINTED FACE  #awful #blame #dejected #disappointed #face #fail #losing #sad #unhappy
😓  DOWNCAST FACE WITH SWEAT  #close #cold #downcast #face #feels #headache #nervous #sad #scared #sweat #yikes
😩  WEARY FACE  #crying #face #fail #feels #hungry #mad #nooo #sad #sleepy #tired #unhappy #weary
😫  TIRED FACE  #cost #face #feels #nap #sad #sneeze #tired
🥱  YAWNING FACE  #bedtime #bored #face #goodnight #nap #night #sleep #sleepy #tired #whatever #yawn #yawning #zzz
😤  FACE WITH STEAM FROM NOSE  #anger #angry #face #feels #fume #fuming #furious #fury #mad #nose #steam #triumph #unhappy #won
😡  ENRAGED FACE  #anger #angry #enraged #face #feels #mad #maddening #pouting #rage #red #shade #unhappy #upset
😠  ANGRY FACE  #anger #angry #blame #face #feels #frustrated #mad #maddening #rage #shade #unhappy #upset
🤬  FACE WITH SYMBOLS ON MOUTH  #censor #cursing #cussing #face #mad #mouth #pissed #swearing #symbols
😈  SMILING FACE WITH HORNS  #demon #devil #evil #face #fairy #fairytale #fantasy #horns #purple #shade #smile #smiling #tale
👿  ANGRY FACE WITH HORNS  #angry #demon #devil #evil #face #fairy #fairytale #fantasy #horns #imp #mischievous #purple #shade #tale
💀  SKULL  #body #dead #death #face #fairy #fairytale #i’m #lmao #monster #tale #yolo
☠️  SKULL AND CROSSBONES  #bone #crossbones #dead #death #face #monster #skull
💩  PILE OF POO  #bs #comic #doo #dung #face #fml #monster #pile #poo #poop #smelly #smh #stink #stinks #stinky #turd
🤡  CLOWN FACE  #clown #face
👹  OGRE  #creature #devil #face #fairy #fairytale #fantasy #mask #monster #scary #tale
👺  GOBLIN  #angry #creature #face #fairy #fairytale #fantasy #mask #mean #monster #tale
👻  GHOST  #boo #creature #excited #face #fairy #fairytale #fantasy #halloween #haunting #monster #scary #silly #tale
👽  ALIEN  #creature #extraterrestrial #face #fairy #fairytale #fantasy #monster #space #tale #ufo
👾  ALIEN MONSTER  #alien #creature #extraterrestrial #face #fairy #fairytale #fantasy #game #gamer #games #monster #pixelated #space #tale #ufo
🤖  ROBOT  #face #monster
😺  GRINNING CAT  #animal #cat #face #grinning #mouth #open #smile #smiling
😸  GRINNING CAT WITH SMILING EYES  #animal #cat #eye #eyes #face #grin #grinning #smile #smiling
😹  CAT WITH TEARS OF JOY  #animal #cat #face #joy #laugh #laughing #lol #tear #tears
😻  SMILING CAT WITH HEART-EYES  #animal #cat #eye #face #heart #heart-eyes #love #smile #smiling
😼  CAT WITH WRY SMILE  #animal #cat #face #ironic #smile #wry
😽  KISSING CAT  #animal #cat #closed #eye #eyes #face #kiss #kissing
🙀  WEARY CAT  #animal #cat #face #oh #surprised #weary
😿  CRYING CAT  #animal #cat #cry #crying #face #sad #tear
😾  POUTING CAT  #animal #cat #face #pouting
🙈  SEE-NO-EVIL MONKEY  #embarrassed #evil #face #forbidden #forgot #gesture #hide #monkey #no #omg #prohibited #scared #secret #smh #watch
🙉  HEAR-NO-EVIL MONKEY  #animal #ears #evil #face #forbidden #gesture #hear #listen #monkey #no #not #prohibited #secret #shh #tmi
🙊  SPEAK-NO-EVIL MONKEY  #animal #evil #face #forbidden #gesture #monkey #no #not #oops #prohibited #quiet #secret #speak #stealth
💌  LOVE LETTER  #heart #letter #love #mail #romance #valentine
💘  HEART WITH ARROW  #143 #adorbs #arrow #cupid #date #emotion #heart #ily #love #romance #valentine
💝  HEART WITH RIBBON  #143 #anniversary #emotion #heart #ily #kisses #ribbon #valentine #xoxo
💖  SPARKLING HEART  #143 #emotion #excited #good #heart #ily #kisses #morning #night #sparkle #sparkling #xoxo
💗  GROWING HEART  #143 #emotion #excited #growing #heart #heartpulse #ily #kisses #muah #nervous #pulse #xoxo
💓  BEATING HEART  #143 #beating #cardio #emotion #heart #heartbeat #ily #love #pulsating #pulse
💞  REVOLVING HEARTS  #143 #adorbs #anniversary #emotion #heart #hearts #revolving
💕  TWO HEARTS  #143 #anniversary #date #dating #emotion #heart #hearts #ily #kisses #love #loving #two #xoxo
💟  HEART DECORATION  #143 #decoration #emotion #heart #hearth #purple #white
❣️  HEART EXCLAMATION  #bang #exclamation #heart #heavy #mark #punctuation
💔  BROKEN HEART  #break #broken #crushed #emotion #heart #heartbroken #lonely #sad
❤️‍🔥  HEART ON FIRE  #burn #fire #heart #love #lust #sacred
❤️‍🩹  MENDING HEART  #healthier #heart #improving #mending #recovering #recuperating #well
❤️  RED HEART  #emotion #heart #love #red
🩷  PINK HEART  #143 #adorable #cute #emotion #heart #ily #like #love #pink #special #sweet
🧡  ORANGE HEART  #143 #heart #orange
💛  YELLOW HEART  #143 #cardiac #emotion #heart #ily #love #yellow
💚  GREEN HEART  #143 #emotion #green #heart #ily #love #romantic
💙  BLUE HEART  #143 #blue #emotion #heart #ily #love #romance
🩵  LIGHT BLUE HEART  #143 #blue #cute #cyan #emotion #heart #ily #light #like #love #sky #special #teal
💜  PURPLE HEART  #143 #bestest #emotion #heart #ily #love #purple
🤎  BROWN HEART  #143 #brown #heart
🖤  BLACK HEART  #black #evil #heart #wicked
🩶  GREY HEART  #143 #emotion #gray #grey #heart #ily #love #silver #slate #special
🤍  WHITE HEART  #143 #heart #white
💋  KISS MARK  #dating #emotion #heart #kiss #kissing #lips #mark #romance #sexy
💯  HUNDRED POINTS  #100 #TRUE #a+ #agree #clearly #definitely #faithful #fleek #full #hundred #keep #perfect #point #score #truth #yup
💢  ANGER SYMBOL  #anger #angry #comic #mad #symbol #upset
🫯  FIGHT CLOUD  #argument #brawl #debate #disagreement #fight #ruckus #wrestle
💥  COLLISION  #bomb #boom #collide #comic #explode
💫  DIZZY  #comic #shining #shooting #star #stars
💦  SWEAT DROPLETS  #comic #drip #droplet #droplets #drops #splashing #squirt #sweat #water #wet #work #workout
💨  DASHING AWAY  #away #cloud #comic #dash #dashing #fart #fast #go #gone #gotta #running #smoke
🕳️  HOLE  #hole
💬  SPEECH BALLOON  #balloon #bubble #comic #dialog #message #sms #speech #talk #text #typing
👁️‍🗨️  EYE IN SPEECH BUBBLE  #balloon #bubble #eye #speech #witness
🗨️  LEFT SPEECH BUBBLE  #balloon #bubble #dialog #left #speech
🗯️  RIGHT ANGER BUBBLE  #anger #angry #balloon #bubble #mad #right
💭  THOUGHT BALLOON  #balloon #bubble #cartoon #cloud #comic #daydream #decisions #dream #idea #invent #invention #realize #think #thoughts #wonder
💤  ZZZ  #comic #good #goodnight #night #sleep #sleeping #sleepy #tired #zzz
👋  WAVING HAND  #bye #cya #g2g #greetings #gtg #hand #hello #hey #hi #later #outtie #ttfn #ttyl #wave #yo #you
🤚  RAISED BACK OF HAND  #back #backhand #hand #raised
🖐️  HAND WITH FINGERS SPLAYED  #finger #fingers #hand #raised #splayed #stop
✋  RAISED HAND  #5 #five #hand #high #raised #stop
🖖  VULCAN SALUTE  #Vulcan #finger #hand #hands #salute
🫱  RIGHTWARDS HAND  #hand #handshake #hold #reach #right #rightward #rightwards #shake
🫲  LEFTWARDS HAND  #hand #handshake #hold #left #leftward #leftwards #reach #shake
🫳  PALM DOWN HAND  #dismiss #down #drop #dropped #hand #palm #pick #shoo #up
🫴  PALM UP HAND  #beckon #catch #come #hand #hold #know #lift #me #offer #palm #tell
🫷  LEFTWARDS PUSHING HAND  #block #five #halt #hand #high #hold #leftward #leftwards #pause #push #pushing #refuse #slap #stop #wait
🫸  RIGHTWARDS PUSHING HAND  #block #five #halt #hand #high #hold #pause #push #pushing #refuse #rightward #rightwards #slap #stop #wait
👌  OK HAND  #OK #awesome #bet #dope #fleek #fosho #got #gotcha #hand #legit #okay #pinch #rad #sure #sweet #three
🤌  PINCHED FINGERS  #fingers #gesture #hand #hold #huh #interrogation #patience #pinched #relax #sarcastic #ugh #what #zip
🤏  PINCHING HAND  #amount #bit #fingers #hand #little #pinching #small #sort
✌️  VICTORY HAND  #hand #peace #v #victory
🤞  CROSSED FINGERS  #cross #crossed #finger #fingers #hand #luck
🫰  HAND WITH INDEX FINGER AND THUMB CROSSED  #<3 #crossed #expensive #finger #hand #heart #index #love #money #snap #thumb
🤟  LOVE-YOU GESTURE  #ILY #fingers #gesture #hand #love #love-you #three #you
🤘  SIGN OF THE HORNS  #finger #hand #horns #rock-on #sign
🤙  CALL ME HAND  #Shaka #call #hand #hang #loose #me
👈  BACKHAND INDEX POINTING LEFT  #backhand #finger #hand #index #left #point #pointing
👉  BACKHAND INDEX POINTING RIGHT  #backhand #finger #hand #index #point #pointing #right
👆  BACKHAND INDEX POINTING UP  #backhand #finger #hand #index #point #pointing #up
🖕  MIDDLE FINGER  #finger #hand #middle
👇  BACKHAND INDEX POINTING DOWN  #backhand #down #finger #hand #index #point #pointing
☝️  INDEX POINTING UP  #finger #hand #index #point #pointing #this #up
🫵  INDEX POINTING AT THE VIEWER  #at #finger #hand #index #pointing #poke #viewer #you
👍  THUMBS UP  #+1 #good #hand #like #thumb #up #yes
👎  THUMBS DOWN  #-1 #bad #dislike #down #good #hand #no #nope #thumb #thumbs
🫹  LEFTWARDS THUMB SIGN  #grip #left #neutral #point #that #this
🫺  RIGHTWARDS THUMB SIGN  #grip #neutral #point #right #that #this
✊  RAISED FIST  #clenched #fist #hand #punch #raised #solidarity
👊  ONCOMING FIST  #absolutely #agree #boom #bro #bruh #bump #clenched #correct #fist #hand #knuckle #oncoming #pound #punch #rock #ttyl
🤛  LEFT-FACING FIST  #fist #left-facing #leftwards
🤜  RIGHT-FACING FIST  #fist #right-facing #rightwards
👏  CLAPPING HANDS  #applause #approval #awesome #clap #congrats #congratulations #excited #good #great #hand #homie #job #nice #prayed #well #yay
🙌  RAISING HANDS  #celebration #gesture #hand #hands #hooray #praise #raised #raising
🫶  HEART HANDS  #<3 #hands #heart #love #you
👐  OPEN HANDS  #hand #hands #hug #jazz #open #swerve
🤲  PALMS UP TOGETHER  #cupped #dua #hands #palms #pray #prayer #together #up #wish
🤝  HANDSHAKE  #agreement #deal #hand #meeting #shake
🙏  FOLDED HANDS  #appreciate #ask #beg #blessed #bow #cmon #five #folded #gesture #hand #high #please #pray #thanks #thx
✍️  WRITING HAND  #hand #write #writing
💅  NAIL POLISH  #bored #care #cosmetics #done #makeup #manicure #nail #polish #whatever
🤳  SELFIE  #camera #phone
💪  FLEXED BICEPS  #arm #beast #bench #biceps #bodybuilder #bro #curls #flex #gains #gym #jacked #muscle #press #ripped #strong #weightlift
🦾  MECHANICAL ARM  #accessibility #arm #mechanical #prosthetic
🦿  MECHANICAL LEG  #accessibility #leg #mechanical #prosthetic
🦵  LEG  #bent #foot #kick #knee #limb
🦶  FOOT  #ankle #feet #kick #stomp
👂  EAR  #body #ears #hear #hearing #listen #listening #sound
🦻  EAR WITH HEARING AID  #accessibility #aid #ear #hard #hearing
👃  NOSE  #body #noses #nosey #odor #smell #smells
🧠  BRAIN  #intelligent #smart
🫀  ANATOMICAL HEART  #anatomical #beat #cardiology #heart #heartbeat #organ #pulse #real #red
🫁  LUNGS  #breath #breathe #exhalation #inhalation #lung #organ #respiration
🦷  TOOTH  #dentist #pearly #teeth #white
🦴  BONE  #bones #dog #skeleton #wishbone
👀  EYES  #body #eye #face #googly #look #looking #omg #peep #see #seeing
👁️  EYE  #1 #body #one
👅  TONGUE  #body #lick #slurp
👄  MOUTH  #beauty #body #kiss #kissing #lips #lipstick
🫦  BITING LIP  #anxious #bite #biting #fear #flirt #flirting #kiss #lip #lipstick #nervous #sexy #uncomfortable #worried #worry
👶  BABY  #babies #children #goo #infant #newborn #pregnant #young
🧒  CHILD  #bright-eyed #grandchild #kid #young #younger
👦  BOY  #bright-eyed #child #grandson #kid #son #young #younger
👧  GIRL  #Virgo #bright-eyed #child #daughter #granddaughter #kid #young #younger #zodiac
🧑  PERSON  #adult
👱  PERSON: BLOND HAIR  #blond #blond-haired #human #person
👨  MAN  #adult #bro
🧔  PERSON: BEARD  #beard #bearded #person #whiskers
🧔‍♂️  MAN: BEARD  #beard #bearded #man #whiskers
🧔‍♀️  WOMAN: BEARD  #beard #bearded #whiskers #woman
👨‍🦰  MAN: RED HAIR  #adult #bro #man #red hair
👨‍🦱  MAN: CURLY HAIR  #adult #bro #curly hair #man
👨‍🦳  MAN: WHITE HAIR  #adult #bro #man #white hair
👨‍🦲  MAN: BALD  #adult #bald #bro #man
👩  WOMAN  #adult #lady
👩‍🦰  WOMAN: RED HAIR  #adult #lady #red hair #woman
🧑‍🦰  PERSON: RED HAIR  #adult #person #red hair
👩‍🦱  WOMAN: CURLY HAIR  #adult #curly hair #lady #woman
🧑‍🦱  PERSON: CURLY HAIR  #adult #curly hair #person
👩‍🦳  WOMAN: WHITE HAIR  #adult #lady #white hair #woman
🧑‍🦳  PERSON: WHITE HAIR  #adult #person #white hair
👩‍🦲  WOMAN: BALD  #adult #bald #lady #woman
🧑‍🦲  PERSON: BALD  #adult #bald #person
👱‍♀️  WOMAN: BLOND HAIR  #blond #blond-haired #blonde #hair #woman
👱‍♂️  MAN: BLOND HAIR  #blond #blond-haired #hair #man
🧓  OLDER PERSON  #adult #elderly #grandparent #old #person #wise
👴  OLD MAN  #adult #bald #elderly #gramps #grandfather #grandpa #man #old #wise
👵  OLD WOMAN  #adult #elderly #grandma #grandmother #granny #lady #old #wise #woman
🙍  PERSON FROWNING  #annoyed #disappointed #disgruntled #disturbed #frown #frowning #frustrated #gesture #irritated #person #upset
🙍‍♂️  MAN FROWNING  #annoyed #disappointed #disgruntled #disturbed #frown #frowning #frustrated #gesture #irritated #man #upset
🙍‍♀️  WOMAN FROWNING  #annoyed #disappointed #disgruntled #disturbed #frown #frowning #frustrated #gesture #irritated #upset #woman
🙎  PERSON POUTING  #disappointed #downtrodden #frown #grimace #person #pouting #scowl #sulk #upset #whine
🙎‍♂️  MAN POUTING  #disappointed #downtrodden #frown #grimace #man #pouting #scowl #sulk #upset #whine
🙎‍♀️  WOMAN POUTING  #disappointed #downtrodden #frown #grimace #pouting #scowl #sulk #upset #whine #woman
🙅  PERSON GESTURING NO  #NO #forbidden #gesture #hand #not #person #prohibit
🙅‍♂️  MAN GESTURING NO  #NO #forbidden #gesture #hand #man #not #prohibit
🙅‍♀️  WOMAN GESTURING NO  #NO #forbidden #gesture #hand #not #prohibit #woman
🙆  PERSON GESTURING OK  #OK #exercise #gesture #gesturing #hand #omg #person
🙆‍♂️  MAN GESTURING OK  #OK #exercise #gesture #gesturing #hand #man #omg
🙆‍♀️  WOMAN GESTURING OK  #OK #exercise #gesture #gesturing #hand #omg #woman
💁  PERSON TIPPING HAND  #fetch #flick #flip #gossip #hand #person #sarcasm #sarcastic #sassy #seriously #tipping #whatever
💁‍♂️  MAN TIPPING HAND  #fetch #flick #flip #gossip #hand #man #sarcasm #sarcastic #sassy #seriously #tipping #whatever
💁‍♀️  WOMAN TIPPING HAND  #fetch #flick #flip #gossip #hand #sarcasm #sarcastic #sassy #seriously #tipping #whatever #woman
🙋  PERSON RAISING HAND  #gesture #hand #here #know #me #person #pick #question #raise #raising
🙋‍♂️  MAN RAISING HAND  #gesture #hand #here #know #man #me #pick #question #raise #raising
🙋‍♀️  WOMAN RAISING HAND  #gesture #hand #here #know #me #pick #question #raise #raising #woman
🧏  DEAF PERSON  #accessibility #deaf #ear #gesture #hear #person
🧏‍♂️  DEAF MAN  #accessibility #deaf #ear #gesture #hear #man
🧏‍♀️  DEAF WOMAN  #accessibility #deaf #ear #gesture #hear #woman
🙇  PERSON BOWING  #apology #ask #beg #bow #bowing #favor #forgive #gesture #meditate #meditation #person #pity #regret #sorry
🙇‍♂️  MAN BOWING  #apology #ask #beg #bow #bowing #favor #forgive #gesture #man #meditate #meditation #pity #regret #sorry
🙇‍♀️  WOMAN BOWING  #apology #ask #beg #bow #bowing #favor #forgive #gesture #meditate #meditation #pity #regret #sorry #woman
🤦  PERSON FACEPALMING  #again #bewilder #disbelief #exasperation #facepalm #no #not #oh #omg #person #shock #smh
🤦‍♂️  MAN FACEPALMING  #again #bewilder #disbelief #exasperation #facepalm #man #no #not #oh #omg #shock #smh
🤦‍♀️  WOMAN FACEPALMING  #again #bewilder #disbelief #exasperation #facepalm #no #not #oh #omg #shock #smh #woman
🤷  PERSON SHRUGGING  #doubt #dunno #guess #idk #ignorance #indifference #knows #maybe #person #shrug #shrugging #whatever #who
🤷‍♂️  MAN SHRUGGING  #doubt #dunno #guess #idk #ignorance #indifference #knows #man #maybe #shrug #shrugging #whatever #who
🤷‍♀️  WOMAN SHRUGGING  #doubt #dunno #guess #idk #ignorance #indifference #knows #maybe #shrug #shrugging #whatever #who #woman
🧑‍⚕️  HEALTH WORKER  #doctor #health #healthcare #nurse #therapist #worker
👨‍⚕️  MAN HEALTH WORKER  #doctor #health #healthcare #man #nurse #therapist #worker
👩‍⚕️  WOMAN HEALTH WORKER  #doctor #health #healthcare #nurse #therapist #woman #worker
🧑‍🎓  STUDENT  #graduate
👨‍🎓  MAN STUDENT  #graduate #man #student
👩‍🎓  WOMAN STUDENT  #graduate #student #woman
🧑‍🏫  TEACHER  #instructor #lecturer #professor
👨‍🏫  MAN TEACHER  #instructor #lecturer #man #professor #teacher
👩‍🏫  WOMAN TEACHER  #instructor #lecturer #professor #teacher #woman
🧑‍⚖️  JUDGE  #justice #law #scales
👨‍⚖️  MAN JUDGE  #judge #justice #law #man #scales
👩‍⚖️  WOMAN JUDGE  #judge #justice #law #scales #woman
🧑‍🌾  FARMER  #gardener #rancher
👨‍🌾  MAN FARMER  #farmer #gardener #man #rancher
👩‍🌾  WOMAN FARMER  #farmer #gardener #rancher #woman
🧑‍🍳  COOK  #chef
👨‍🍳  MAN COOK  #chef #cook #man
👩‍🍳  WOMAN COOK  #chef #cook #woman
🧑‍🔧  MECHANIC  #electrician #plumber #tradesperson
👨‍🔧  MAN MECHANIC  #electrician #man #mechanic #plumber #tradesperson
👩‍🔧  WOMAN MECHANIC  #electrician #mechanic #plumber #tradesperson #woman
🧑‍🏭  FACTORY WORKER  #assembly #factory #industrial #worker
👨‍🏭  MAN FACTORY WORKER  #assembly #factory #industrial #man #worker
👩‍🏭  WOMAN FACTORY WORKER  #assembly #factory #industrial #woman #worker
🧑‍💼  OFFICE WORKER  #architect #business #manager #office #white-collar #worker
👨‍💼  MAN OFFICE WORKER  #architect #business #man #manager #office #white-collar #worker
👩‍💼  WOMAN OFFICE WORKER  #architect #business #manager #office #white-collar #woman #worker
🧑‍🔬  SCIENTIST  #biologist #chemist #engineer #mathematician #physicist
👨‍🔬  MAN SCIENTIST  #biologist #chemist #engineer #man #mathematician #physicist #scientist
👩‍🔬  WOMAN SCIENTIST  #biologist #chemist #engineer #mathematician #physicist #scientist #woman
🧑‍💻  TECHNOLOGIST  #coder #computer #developer #inventor #software
👨‍💻  MAN TECHNOLOGIST  #coder #computer #developer #inventor #man #software #technologist
👩‍💻  WOMAN TECHNOLOGIST  #coder #computer #developer #inventor #software #technologist #woman
🧑‍🎤  SINGER  #actor #entertainer #rock #rockstar #star
👨‍🎤  MAN SINGER  #actor #entertainer #man #rock #rockstar #singer #star
👩‍🎤  WOMAN SINGER  #actor #entertainer #rock #rockstar #singer #star #woman
🧑‍🎨  ARTIST  #palette
👨‍🎨  MAN ARTIST  #artist #man #palette
👩‍🎨  WOMAN ARTIST  #artist #palette #woman
🧑‍✈️  PILOT  #plane
👨‍✈️  MAN PILOT  #man #pilot #plane
👩‍✈️  WOMAN PILOT  #pilot #plane #woman
🧑‍🚀  ASTRONAUT  #rocket #space
👨‍🚀  MAN ASTRONAUT  #astronaut #man #rocket #space
👩‍🚀  WOMAN ASTRONAUT  #astronaut #rocket #space #woman
🧑‍🚒  FIREFIGHTER  #fire #firetruck
👨‍🚒  MAN FIREFIGHTER  #fire #firefighter #firetruck #man
👩‍🚒  WOMAN FIREFIGHTER  #fire #firefighter #firetruck #woman
👮  POLICE OFFICER  #apprehend #arrest #citation #cop #law #officer #over #police #pulled #undercover
👮‍♂️  MAN POLICE OFFICER  #apprehend #arrest #citation #cop #law #man #officer #over #police #pulled #undercover
👮‍♀️  WOMAN POLICE OFFICER  #apprehend #arrest #citation #cop #law #officer #over #police #pulled #undercover #woman
🕵️  DETECTIVE  #sleuth #spy
🕵️‍♂️  MAN DETECTIVE  #detective #man #sleuth #spy
🕵️‍♀️  WOMAN DETECTIVE  #detective #sleuth #spy #woman
💂  GUARD  #buckingham #helmet #london #palace
💂‍♂️  MAN GUARD  #buckingham #guard #helmet #london #man #palace
💂‍♀️  WOMAN GUARD  #buckingham #guard #helmet #london #palace #woman
🥷  NINJA  #assassin #fight #fighter #hidden #person #secret #skills #sly #soldier #stealth #war
👷  CONSTRUCTION WORKER  #build #construction #fix #hardhat #hat #man #person #rebuild #remodel #repair #work #worker
👷‍♂️  MAN CONSTRUCTION WORKER  #build #construction #fix #hardhat #hat #man #rebuild #remodel #repair #work #worker
👷‍♀️  WOMAN CONSTRUCTION WORKER  #build #construction #fix #hardhat #hat #man #rebuild #remodel #repair #woman #work #worker
🫅  PERSON WITH CROWN  #crown #monarch #noble #person #regal #royal #royalty
🤴  PRINCE  #crown #fairy #fairytale #fantasy #king #royal #royalty #tale
👸  PRINCESS  #crown #fairy #fairytale #fantasy #queen #royal #royalty #tale
👳  PERSON WEARING TURBAN  #person #turban #wearing
👳‍♂️  MAN WEARING TURBAN  #man #turban #wearing
👳‍♀️  WOMAN WEARING TURBAN  #turban #wearing #woman
👲  PERSON WITH SKULLCAP  #Chinese #cap #gua #guapi #hat #mao #person #pi #skullcap
🧕  WOMAN WITH HEADSCARF  #bandana #head #headscarf #hijab #kerchief #mantilla #tichel #woman
🤵  PERSON IN TUXEDO  #formal #person #tuxedo #wedding
🤵‍♂️  MAN IN TUXEDO  #formal #groom #man #tuxedo #wedding
🤵‍♀️  WOMAN IN TUXEDO  #formal #tuxedo #wedding #woman
👰  PERSON WITH VEIL  #person #veil #wedding
👰‍♂️  MAN WITH VEIL  #man #veil #wedding
👰‍♀️  WOMAN WITH VEIL  #bride #veil #wedding #woman
🤰  PREGNANT WOMAN  #pregnant #woman
🫃  PREGNANT MAN  #belly #bloated #full #man #overeat #pregnant
🫄  PREGNANT PERSON  #belly #bloated #full #overeat #person #pregnant #stuffed
🤱  BREAST-FEEDING  #baby #breast #feeding #mom #mother #nursing #woman
👩‍🍼  WOMAN FEEDING BABY  #baby #feed #feeding #mom #mother #nanny #newborn #nursing #woman
👨‍🍼  MAN FEEDING BABY  #baby #dad #father #feed #feeding #man #nanny #newborn #nursing
🧑‍🍼  PERSON FEEDING BABY  #baby #feed #feeding #nanny #newborn #nursing #parent
👼  BABY ANGEL  #angel #baby #church #face #fairy #fairytale #fantasy #tale
🎅  SANTA CLAUS  #Christmas #celebration #claus #fairy #fantasy #father #holiday #merry #santa #tale #xmas
🤶  MRS. CLAUS  #Christmas #Mrs #celebration #claus #fairy #fantasy #holiday #merry #mother #santa #tale #xmas
🧑‍🎄  MX CLAUS  #Christmas #Mx #celebration #claus #fairy #fantasy #holiday #merry #santa #tale #xmas
🦸  SUPERHERO  #good #hero #superpower
🦸‍♂️  MAN SUPERHERO  #good #hero #man #superhero #superpower
🦸‍♀️  WOMAN SUPERHERO  #good #hero #heroine #superhero #superpower #woman
🦹  SUPERVILLAIN  #bad #criminal #evil #superpower #villain
🦹‍♂️  MAN SUPERVILLAIN  #bad #criminal #evil #man #superpower #supervillain #villain
🦹‍♀️  WOMAN SUPERVILLAIN  #bad #criminal #evil #superpower #supervillain #villain #woman
🧙  MAGE  #fantasy #magic #play #sorcerer #sorceress #sorcery #spell #summon #witch #wizard
🧙‍♂️  MAN MAGE  #fantasy #mage #magic #man #play #sorcerer #sorceress #sorcery #spell #summon #witch #wizard
🧙‍♀️  WOMAN MAGE  #fantasy #mage #magic #play #sorcerer #sorceress #sorcery #spell #summon #witch #wizard #woman
🧚  FAIRY  #fairytale #fantasy #myth #person #pixie #tale #wings
🧚‍♂️  MAN FAIRY  #Oberon #Puck #fairy #fairytale #fantasy #man #myth #person #pixie #tale #wings
🧚‍♀️  WOMAN FAIRY  #Titania #fairy #fairytale #fantasy #myth #person #pixie #tale #wings #woman
🧛  VAMPIRE  #Dracula #blood #fangs #halloween #scary #supernatural #teeth #undead
🧛‍♂️  MAN VAMPIRE  #blood #fangs #halloween #man #scary #supernatural #teeth #undead #vampire
🧛‍♀️  WOMAN VAMPIRE  #blood #fangs #halloween #scary #supernatural #teeth #undead #vampire #woman
🧜  MERPERSON  #creature #fairytale #folklore #ocean #sea #siren #trident
🧜‍♂️  MERMAN  #Neptune #Poseidon #Triton #creature #fairytale #folklore #ocean #sea #siren #trident
🧜‍♀️  MERMAID  #creature #fairytale #folklore #merwoman #ocean #sea #siren #trident
🧝  ELF  #elves #enchantment #fantasy #folklore #magic #magical #myth
🧝‍♂️  MAN ELF  #elf #elves #enchantment #fantasy #folklore #magic #magical #man #myth
🧝‍♀️  WOMAN ELF  #elf #elves #enchantment #fantasy #folklore #magic #magical #myth #woman
🧞  GENIE  #djinn #fantasy #jinn #lamp #myth #rub #wishes
🧞‍♂️  MAN GENIE  #djinn #fantasy #genie #jinn #lamp #man #myth #rub #wishes
🧞‍♀️  WOMAN GENIE  #djinn #fantasy #genie #jinn #lamp #myth #rub #wishes #woman
🧟  ZOMBIE  #apocalypse #dead #halloween #horror #scary #undead #walking
🧟‍♂️  MAN ZOMBIE  #apocalypse #dead #halloween #horror #man #scary #undead #walking #zombie
🧟‍♀️  WOMAN ZOMBIE  #apocalypse #dead #halloween #horror #scary #undead #walking #woman #zombie
🧌  TROLL  #fairy #fantasy #monster #tale #trolling
🫈  HAIRY CREATURE  #bigfoot #cryptid #forest #giant #hairy #sasquatch #woodwose #yeti
💆  PERSON GETTING MASSAGE  #face #getting #headache #massage #person #relax #relaxing #salon #soothe #spa #tension #therapy #treatment
💆‍♂️  MAN GETTING MASSAGE  #face #getting #headache #man #massage #relax #relaxing #salon #soothe #spa #tension #therapy #treatment
💆‍♀️  WOMAN GETTING MASSAGE  #face #getting #headache #massage #relax #relaxing #salon #soothe #spa #tension #therapy #treatment #woman
💇  PERSON GETTING HAIRCUT  #barber #beauty #chop #cosmetology #cut #groom #hair #haircut #parlor #person #shears #style
💇‍♂️  MAN GETTING HAIRCUT  #barber #beauty #chop #cosmetology #cut #groom #hair #haircut #man #parlor #person #shears #style
💇‍♀️  WOMAN GETTING HAIRCUT  #barber #beauty #chop #cosmetology #cut #groom #hair #haircut #parlor #person #shears #style #woman
🚶  PERSON WALKING  #amble #gait #hike #man #pace #pedestrian #person #stride #stroll #walk #walking
🚶‍♂️  MAN WALKING  #amble #gait #hike #man #pace #pedestrian #stride #stroll #walk #walking
🚶‍♀️  WOMAN WALKING  #amble #gait #hike #man #pace #pedestrian #stride #stroll #walk #walking #woman
🚶‍➡️  PERSON WALKING: FACING RIGHT  #amble #facing #gait #hike #man #pace #pedestrian #person #right #stride #stroll #walk #walking
🚶‍♀️‍➡️  WOMAN WALKING: FACING RIGHT  #amble #facing #gait #hike #man #pace #pedestrian #right #stride #stroll #walk #walking #woman
🚶‍♂️‍➡️  MAN WALKING: FACING RIGHT  #amble #facing #gait #hike #man #pace #pedestrian #right #stride #stroll #walk #walking
🧍  PERSON STANDING  #person #stand #standing
🧍‍♂️  MAN STANDING  #man #stand #standing
🧍‍♀️  WOMAN STANDING  #stand #standing #woman
🧎  PERSON KNEELING  #kneel #kneeling #knees #person
🧎‍♂️  MAN KNEELING  #kneel #kneeling #knees #man
🧎‍♀️  WOMAN KNEELING  #kneel #kneeling #knees #woman
🧎‍➡️  PERSON KNEELING: FACING RIGHT  #facing #kneel #kneeling #knees #person #right
🧎‍♀️‍➡️  WOMAN KNEELING: FACING RIGHT  #facing #kneel #kneeling #knees #right #woman
🧎‍♂️‍➡️  MAN KNEELING: FACING RIGHT  #facing #kneel #kneeling #knees #man #right
🧑‍🦯  PERSON WITH WHITE CANE  #accessibility #blind #cane #person #probing #white
🧑‍🦯‍➡️  PERSON WITH WHITE CANE: FACING RIGHT  #accessibility #blind #cane #facing #person #probing #right #white
👨‍🦯  MAN WITH WHITE CANE  #accessibility #blind #cane #man #probing #white
👨‍🦯‍➡️  MAN WITH WHITE CANE: FACING RIGHT  #accessibility #blind #cane #facing #man #probing #right #white
👩‍🦯  WOMAN WITH WHITE CANE  #accessibility #blind #cane #probing #white #woman
👩‍🦯‍➡️  WOMAN WITH WHITE CANE: FACING RIGHT  #accessibility #blind #cane #facing #probing #right #white #woman
🧑‍🦼  PERSON IN MOTORIZED WHEELCHAIR  #accessibility #motorized #person #wheelchair
🧑‍🦼‍➡️  PERSON IN MOTORIZED WHEELCHAIR: FACING RIGHT  #accessibility #facing #motorized #person #right #wheelchair
👨‍🦼  MAN IN MOTORIZED WHEELCHAIR  #accessibility #man #motorized #wheelchair
👨‍🦼‍➡️  MAN IN MOTORIZED WHEELCHAIR: FACING RIGHT  #accessibility #facing #man #motorized #right #wheelchair
👩‍🦼  WOMAN IN MOTORIZED WHEELCHAIR  #accessibility #motorized #wheelchair #woman
👩‍🦼‍➡️  WOMAN IN MOTORIZED WHEELCHAIR: FACING RIGHT  #accessibility #facing #motorized #right #wheelchair #woman
🧑‍🦽  PERSON IN MANUAL WHEELCHAIR  #accessibility #manual #person #wheelchair
🧑‍🦽‍➡️  PERSON IN MANUAL WHEELCHAIR: FACING RIGHT  #accessibility #facing #manual #person #right #wheelchair
👨‍🦽  MAN IN MANUAL WHEELCHAIR  #accessibility #man #manual #wheelchair
👨‍🦽‍➡️  MAN IN MANUAL WHEELCHAIR: FACING RIGHT  #accessibility #facing #man #manual #right #wheelchair
👩‍🦽  WOMAN IN MANUAL WHEELCHAIR  #accessibility #manual #wheelchair #woman
👩‍🦽‍➡️  WOMAN IN MANUAL WHEELCHAIR: FACING RIGHT  #accessibility #facing #manual #right #wheelchair #woman
🏃  PERSON RUNNING  #fast #hurry #marathon #move #person #quick #race #racing #run #rush #speed
🏃‍♂️  MAN RUNNING  #fast #hurry #man #marathon #move #quick #race #racing #run #rush #speed
🏃‍♀️  WOMAN RUNNING  #fast #hurry #marathon #move #quick #race #racing #run #rush #speed #woman
🏃‍➡️  PERSON RUNNING: FACING RIGHT  #facing #fast #hurry #marathon #move #person #quick #race #racing #right #run #rush #speed
🏃‍♀️‍➡️  WOMAN RUNNING: FACING RIGHT  #facing #fast #hurry #marathon #move #quick #race #racing #right #run #rush #speed #woman
🏃‍♂️‍➡️  MAN RUNNING: FACING RIGHT  #facing #fast #hurry #man #marathon #move #quick #race #racing #right #run #rush #speed
🧑‍🩰  BALLET DANCER  #ballet #dancer
💃  WOMAN DANCING  #dance #dancer #dancing #elegant #festive #flair #flamenco #groove #let’s #salsa #tango #woman
🕺  MAN DANCING  #dance #dancer #dancing #elegant #festive #flair #flamenco #groove #let’s #man #salsa #tango
🕴️  PERSON IN SUIT LEVITATING  #business #levitating #person #suit
👯  PEOPLE WITH BUNNY EARS  #bestie #bff #bunny #counterpart #dancer #double #ear #identical #pair #party #partying #people #soulmate #twin #twinsies
👯‍♂️  MEN WITH BUNNY EARS  #bestie #bff #bunny #counterpart #dancer #double #ear #identical #men #pair #party #partying #people #soulmate #twin #twinsies
👯‍♀️  WOMEN WITH BUNNY EARS  #bestie #bff #bunny #counterpart #dancer #double #ear #identical #pair #party #partying #people #soulmate #twin #twinsies #women
🧖  PERSON IN STEAMY ROOM  #day #luxurious #pamper #person #relax #room #sauna #spa #steam #steambath #unwind
🧖‍♂️  MAN IN STEAMY ROOM  #day #luxurious #man #pamper #relax #room #sauna #spa #steam #steambath #unwind
🧖‍♀️  WOMAN IN STEAMY ROOM  #day #luxurious #pamper #relax #room #sauna #spa #steam #steambath #unwind #woman
🧗  PERSON CLIMBING  #climb #climber #climbing #mountain #person #rock #scale #up
🧗‍♂️  MAN CLIMBING  #climb #climber #climbing #man #mountain #rock #scale #up
🧗‍♀️  WOMAN CLIMBING  #climb #climber #climbing #mountain #rock #scale #up #woman
🤺  PERSON FENCING  #fencer #fencing #person #sword
🏇  HORSE RACING  #horse #jockey #racehorse #racing #riding #sport
⛷️  SKIER  #ski #snow
🏂  SNOWBOARDER  #ski #snow #snowboard #sport
🏌️  PERSON GOLFING  #ball #birdie #caddy #driving #golf #golfing #green #person #pga #putt #range #tee
🏌️‍♂️  MAN GOLFING  #ball #birdie #caddy #driving #golf #golfing #green #man #pga #putt #range #tee
🏌️‍♀️  WOMAN GOLFING  #ball #birdie #caddy #driving #golf #golfing #green #pga #putt #range #tee #woman
🏄  PERSON SURFING  #beach #ocean #person #sport #surf #surfer #surfing #swell #waves
🏄‍♂️  MAN SURFING  #beach #man #ocean #sport #surf #surfer #surfing #swell #waves
🏄‍♀️  WOMAN SURFING  #beach #ocean #person #sport #surf #surfer #surfing #swell #waves
🚣  PERSON ROWING BOAT  #boat #canoe #cruise #fishing #lake #oar #paddle #person #raft #river #row #rowboat #rowing
🚣‍♂️  MAN ROWING BOAT  #boat #canoe #cruise #fishing #lake #man #oar #paddle #raft #river #row #rowboat #rowing
🚣‍♀️  WOMAN ROWING BOAT  #boat #canoe #cruise #fishing #lake #oar #paddle #raft #river #row #rowboat #rowing #woman
🏊  PERSON SWIMMING  #freestyle #person #sport #swim #swimmer #swimming #triathlon
🏊‍♂️  MAN SWIMMING  #freestyle #man #sport #swim #swimmer #swimming #triathlon
🏊‍♀️  WOMAN SWIMMING  #freestyle #man #sport #swim #swimmer #swimming #triathlon
⛹️  PERSON BOUNCING BALL  #athletic #ball #basketball #bouncing #championship #dribble #net #person #player #throw
⛹️‍♂️  MAN BOUNCING BALL  #athletic #ball #basketball #bouncing #championship #dribble #man #net #player #throw
⛹️‍♀️  WOMAN BOUNCING BALL  #athletic #ball #basketball #bouncing #championship #dribble #net #player #throw #woman
🏋️  PERSON LIFTING WEIGHTS  #barbell #bodybuilder #deadlift #lifter #lifting #person #powerlifting #weight #weightlifter #weights #workout
🏋️‍♂️  MAN LIFTING WEIGHTS  #barbell #bodybuilder #deadlift #lifter #lifting #man #powerlifting #weight #weightlifter #weights #workout
🏋️‍♀️  WOMAN LIFTING WEIGHTS  #barbell #bodybuilder #deadlift #lifter #lifting #powerlifting #weight #weightlifter #weights #woman #workout
🚴  PERSON BIKING  #bicycle #bicyclist #bike #biking #cycle #cyclist #person #riding #sport
🚴‍♂️  MAN BIKING  #bicycle #bicyclist #bike #biking #cycle #cyclist #man #riding #sport
🚴‍♀️  WOMAN BIKING  #bicycle #bicyclist #bike #biking #cycle #cyclist #riding #sport #woman
🚵  PERSON MOUNTAIN BIKING  #bicycle #bicyclist #bike #biking #cycle #cyclist #mountain #person #riding #sport
🚵‍♂️  MAN MOUNTAIN BIKING  #bicycle #bicyclist #bike #biking #cycle #cyclist #man #mountain #riding #sport
🚵‍♀️  WOMAN MOUNTAIN BIKING  #bicycle #bicyclist #bike #biking #cycle #cyclist #mountain #riding #sport #woman
🤸  PERSON CARTWHEELING  #active #cartwheel #cartwheeling #excited #flip #gymnastics #happy #person #somersault
🤸‍♂️  MAN CARTWHEELING  #active #cartwheel #cartwheeling #excited #flip #gymnastics #happy #man #somersault
🤸‍♀️  WOMAN CARTWHEELING  #active #cartwheel #cartwheeling #excited #flip #gymnastics #happy #somersault #woman
🤼  PEOPLE WRESTLING  #combat #duel #grapple #people #ring #tournament #wrestle #wrestling
🤼‍♂️  MEN WRESTLING  #combat #duel #grapple #men #ring #tournament #wrestle #wrestling
🤼‍♀️  WOMEN WRESTLING  #combat #duel #grapple #ring #tournament #women #wrestle #wrestling
🤽  PERSON PLAYING WATER POLO  #person #playing #polo #sport #swimming #water #waterpolo
🤽‍♂️  MAN PLAYING WATER POLO  #man #playing #polo #sport #swimming #water #waterpolo
🤽‍♀️  WOMAN PLAYING WATER POLO  #playing #polo #sport #swimming #water #waterpolo #woman
🤾  PERSON PLAYING HANDBALL  #athletics #ball #catch #chuck #handball #hurl #lob #person #pitch #playing #sport #throw #toss
🤾‍♂️  MAN PLAYING HANDBALL  #athletics #ball #catch #chuck #handball #hurl #lob #man #pitch #playing #sport #throw #toss
🤾‍♀️  WOMAN PLAYING HANDBALL  #athletics #ball #catch #chuck #handball #hurl #lob #pitch #playing #sport #throw #toss #woman
🤹  PERSON JUGGLING  #act #balance #balancing #handle #juggle #juggling #manage #multitask #person #skill
🤹‍♂️  MAN JUGGLING  #act #balance #balancing #handle #juggle #juggling #man #manage #multitask #skill
🤹‍♀️  WOMAN JUGGLING  #act #balance #balancing #handle #juggle #juggling #manage #multitask #skill #woman
🧘  PERSON IN LOTUS POSITION  #cross #legged #legs #lotus #meditation #peace #person #position #relax #serenity #yoga #yogi #zen
🧘‍♂️  MAN IN LOTUS POSITION  #cross #legged #legs #lotus #man #meditation #peace #position #relax #serenity #yoga #yogi #zen
🧘‍♀️  WOMAN IN LOTUS POSITION  #cross #legged #legs #lotus #meditation #peace #position #relax #serenity #woman #yoga #yogi #zen
🛀  PERSON TAKING BATH  #bath #bathtub #person #taking #tub
🛌  PERSON IN BED  #bed #bedtime #good #goodnight #hotel #nap #night #person #sleep #tired #zzz
🧑‍🤝‍🧑  PEOPLE HOLDING HANDS  #bae #bestie #bff #couple #dating #flirt #friends #hand #hold #people #twins
👭  WOMEN HOLDING HANDS  #bae #bestie #bff #couple #dating #flirt #friends #girls #hand #hold #sisters #twins #women
👫  WOMAN AND MAN HOLDING HANDS  #bae #bestie #bff #couple #dating #flirt #friends #hand #hold #man #twins #woman
👬  MEN HOLDING HANDS  #bae #bestie #bff #boys #brothers #couple #dating #flirt #friends #hand #hold #men #twins
💏  KISS  #anniversary #babe #bae #couple #date #dating #heart #love #mwah #person #romance #together #xoxo
👩‍❤️‍💋‍👨  KISS: WOMAN, MAN  #anniversary #babe #bae #couple #date #dating #heart #kiss #love #man #mwah #person #romance #together #woman #xoxo
👨‍❤️‍💋‍👨  KISS: MAN, MAN  #anniversary #babe #bae #couple #date #dating #heart #kiss #love #man #mwah #person #romance #together #xoxo
👩‍❤️‍💋‍👩  KISS: WOMAN, WOMAN  #anniversary #babe #bae #couple #date #dating #heart #kiss #love #mwah #person #romance #together #woman #xoxo
💑  COUPLE WITH HEART  #anniversary #babe #bae #couple #dating #heart #kiss #love #person #relationship #romance #together #you
👩‍❤️‍👨  COUPLE WITH HEART: WOMAN, MAN  #anniversary #babe #bae #couple #dating #heart #kiss #love #man #person #relationship #romance #together #woman #you
👨‍❤️‍👨  COUPLE WITH HEART: MAN, MAN  #anniversary #babe #bae #couple #dating #heart #kiss #love #man #person #relationship #romance #together #you
👩‍❤️‍👩  COUPLE WITH HEART: WOMAN, WOMAN  #anniversary #babe #bae #couple #dating #heart #kiss #love #person #relationship #romance #together #woman #you
👨‍👩‍👦  FAMILY: MAN, WOMAN, BOY  #boy #child #family #man #woman
👨‍👩‍👧  FAMILY: MAN, WOMAN, GIRL  #child #family #girl #man #woman
👨‍👩‍👧‍👦  FAMILY: MAN, WOMAN, GIRL, BOY  #boy #child #family #girl #man #woman
👨‍👩‍👦‍👦  FAMILY: MAN, WOMAN, BOY, BOY  #boy #child #family #man #woman
👨‍👩‍👧‍👧  FAMILY: MAN, WOMAN, GIRL, GIRL  #child #family #girl #man #woman
👨‍👨‍👦  FAMILY: MAN, MAN, BOY  #boy #child #family #man
👨‍👨‍👧  FAMILY: MAN, MAN, GIRL  #child #family #girl #man
👨‍👨‍👧‍👦  FAMILY: MAN, MAN, GIRL, BOY  #boy #child #family #girl #man
👨‍👨‍👦‍👦  FAMILY: MAN, MAN, BOY, BOY  #boy #child #family #man
👨‍👨‍👧‍👧  FAMILY: MAN, MAN, GIRL, GIRL  #child #family #girl #man
👩‍👩‍👦  FAMILY: WOMAN, WOMAN, BOY  #boy #child #family #woman
👩‍👩‍👧  FAMILY: WOMAN, WOMAN, GIRL  #child #family #girl #woman
👩‍👩‍👧‍👦  FAMILY: WOMAN, WOMAN, GIRL, BOY  #boy #child #family #girl #woman
👩‍👩‍👦‍👦  FAMILY: WOMAN, WOMAN, BOY, BOY  #boy #child #family #woman
👩‍👩‍👧‍👧  FAMILY: WOMAN, WOMAN, GIRL, GIRL  #child #family #girl #woman
👨‍👦  FAMILY: MAN, BOY  #boy #child #family #man
👨‍👦‍👦  FAMILY: MAN, BOY, BOY  #boy #child #family #man
👨‍👧  FAMILY: MAN, GIRL  #child #family #girl #man
👨‍👧‍👦  FAMILY: MAN, GIRL, BOY  #boy #child #family #girl #man
👨‍👧‍👧  FAMILY: MAN, GIRL, GIRL  #child #family #girl #man
👩‍👦  FAMILY: WOMAN, BOY  #boy #child #family #woman
👩‍👦‍👦  FAMILY: WOMAN, BOY, BOY  #boy #child #family #woman
👩‍👧  FAMILY: WOMAN, GIRL  #child #family #girl #woman
👩‍👧‍👦  FAMILY: WOMAN, GIRL, BOY  #boy #child #family #girl #woman
👩‍👧‍👧  FAMILY: WOMAN, GIRL, GIRL  #child #family #girl #woman
🗣️  SPEAKING HEAD  #face #head #silhouette #speak #speaking
👤  BUST IN SILHOUETTE  #bust #mysterious #shadow #silhouette
👥  BUSTS IN SILHOUETTE  #bff #bust #busts #everyone #friend #friends #people #silhouette
🫂  PEOPLE HUGGING  #comfort #embrace #farewell #friendship #goodbye #hello #hug #hugging #love #people #thanks
👪  FAMILY  #child
🧑‍🧑‍🧒  FAMILY: ADULT, ADULT, CHILD  #adult #child #family
🧑‍🧑‍🧒‍🧒  FAMILY: ADULT, ADULT, CHILD, CHILD  #adult #child #family
🧑‍🧒  FAMILY: ADULT, CHILD  #adult #child #family
🧑‍🧒‍🧒  FAMILY: ADULT, CHILD, CHILD  #adult #child #family
👣  FOOTPRINTS  #barefoot #clothing #footprint #omw #print #walk
🫆  FINGERPRINT  #clue #crime #detective #forensics #identity #mystery #print #safety #trace
🏻  LIGHT SKIN TONE  #1–2 #light #skin #tone #type
🏼  MEDIUM-LIGHT SKIN TONE  #3 #medium-light #skin #tone #type
🏽  MEDIUM SKIN TONE  #4 #medium #skin #tone #type
🏾  MEDIUM-DARK SKIN TONE  #5 #medium-dark #skin #tone #type
🏿  DARK SKIN TONE  #6 #dark #skin #tone #type
🦰  RED HAIR  #ginger #hair #red #redhead
🦱  CURLY HAIR  #afro #curly #hair #ringlets
🦳  WHITE HAIR  #gray #hair #old #white
🦲  BALD  #chemotherapy #hair #hairless #no #shaven
🐵  MONKEY FACE  #animal #banana #face #monkey
🐒  MONKEY  #animal #banana
🦍  GORILLA  #animal
🦧  ORANGUTAN  #animal #ape #monkey
🐶  DOG FACE  #adorbs #animal #dog #face #pet #puppies #puppy
🐕  DOG  #animal #animals #dogs #pet
🦮  GUIDE DOG  #accessibility #animal #blind #dog #guide
🐕‍🦺  SERVICE DOG  #accessibility #animal #assistance #dog #service
🐩  POODLE  #animal #dog #fluffy
🐺  WOLF  #animal #face
🦊  FOX  #animal #face
🦝  RACCOON  #animal #curious #sly
🐱  CAT FACE  #animal #cat #face #kitten #kitty #pet
🐈  CAT  #animal #animals #cats #kitten #pet
🐈‍⬛  BLACK CAT  #animal #black #cat #feline #halloween #meow #unlucky
🦁  LION  #Leo #alpha #animal #face #mane #order #rawr #roar #safari #strong #zodiac
🐯  TIGER FACE  #animal #big #cat #face #predator #tiger
🐅  TIGER  #animal #big #cat #predator #zoo
🐆  LEOPARD  #animal #big #cat #predator #zoo
🐴  HORSE FACE  #animal #dressage #equine #face #farm #horse #horses
🫎  MOOSE  #alces #animal #antlers #elk #mammal
🫏  DONKEY  #animal #ass #burro #hinny #mammal #mule #stubborn
🐎  HORSE  #animal #equestrian #farm #racehorse #racing
🦄  UNICORN  #face
🦓  ZEBRA  #animal #stripe
🦌  DEER  #animal
🦬  BISON  #animal #buffalo #herd #wisent
🐮  COW FACE  #animal #cow #face #farm #milk #moo
🐂  OX  #Taurus #animal #animals #bull #farm #zodiac
🐃  WATER BUFFALO  #animal #buffalo #water #zoo
🐄  COW  #animal #animals #farm #milk #moo
🐷  PIG FACE  #animal #bacon #face #farm #pig #pork
🐖  PIG  #animal #bacon #farm #pork #sow
🐗  BOAR  #animal #pig
🐽  PIG NOSE  #animal #face #farm #nose #pig #smell #snout
🐏  RAM  #Aries #animal #horns #male #sheep #zodiac #zoo
🐑  EWE  #animal #baa #farm #female #fluffy #lamb #sheep #wool
🐐  GOAT  #Capricorn #animal #farm #milk #zodiac
🐪  CAMEL  #animal #desert #dromedary #hump #one
🐫  TWO-HUMP CAMEL  #animal #bactrian #camel #desert #hump #two #two-hump
🦙  LLAMA  #alpaca #animal #guanaco #vicuña #wool
🦒  GIRAFFE  #animal #spots
🐘  ELEPHANT  #animal
🦣  MAMMOTH  #animal #extinction #large #tusk #wooly
🦏  RHINOCEROS  #animal
🦛  HIPPOPOTAMUS  #animal #hippo
🐭  MOUSE FACE  #animal #face #mouse
🐁  MOUSE  #animal #animals
🐀  RAT  #animal
🐹  HAMSTER  #animal #face #pet
🐰  RABBIT FACE  #animal #bunny #face #pet #rabbit
🐇  RABBIT  #animal #bunny #pet
🐿️  CHIPMUNK  #animal #squirrel
🦫  BEAVER  #animal #dam #teeth
🦔  HEDGEHOG  #animal #spiny
🦇  BAT  #animal #vampire
🐻  BEAR  #animal #face #grizzly #growl #honey
🐻‍❄️  POLAR BEAR  #animal #arctic #bear #polar #white
🐨  KOALA  #animal #australia #bear #down #face #marsupial #under
🐼  PANDA  #animal #bamboo #face
🦥  SLOTH  #lazy #slow
🦦  OTTER  #animal #fishing #playful
🦨  SKUNK  #animal #stink
🦘  KANGAROO  #animal #joey #jump #marsupial
🦡  BADGER  #animal #honey #pester
🐾  PAW PRINTS  #feet #paw #paws #print #prints
🦃  TURKEY  #bird #gobble #thanksgiving
🐔  CHICKEN  #animal #bird #ornithology
🐓  ROOSTER  #animal #bird #ornithology
🐣  HATCHING CHICK  #animal #baby #bird #chick #egg #hatching
🐤  BABY CHICK  #animal #baby #bird #chick #ornithology
🐥  FRONT-FACING BABY CHICK  #animal #baby #bird #chick #front-facing #newborn #ornithology
🐦  BIRD  #animal #ornithology
🐧  PENGUIN  #animal #antarctica #bird #ornithology
🕊️  DOVE  #bird #fly #ornithology #peace
🦅  EAGLE  #animal #bird #ornithology
🦆  DUCK  #animal #bird #ornithology
🦢  SWAN  #animal #bird #cygnet #duckling #ornithology #ugly
🦉  OWL  #animal #bird #ornithology #wise
🦤  DODO  #animal #bird #extinction #large #ornithology
🪶  FEATHER  #bird #flight #light #plumage
🦩  FLAMINGO  #animal #bird #flamboyant #ornithology #tropical
🦚  PEACOCK  #animal #bird #colorful #ornithology #ostentatious #peahen #pretty #proud
🦜  PARROT  #animal #bird #ornithology #pirate #talk
🪽  WING  #angelic #ascend #aviation #bird #fly #flying #heavenly #mythology #soar
🐦‍⬛  BLACK BIRD  #animal #beak #bird #black #caw #corvid #crow #ornithology #raven #rook
🪿  GOOSE  #animal #bird #duck #flock #fowl #gaggle #gander #geese #honk #ornithology #silly
🐦‍🔥  PHOENIX  #ascend #ascension #emerge #fantasy #firebird #glory #immortal #rebirth #reincarnation #reinvent #renewal #revival #revive #rise #transform
🐸  FROG  #animal #face
🐊  CROCODILE  #animal #zoo
🐢  TURTLE  #animal #terrapin #tortoise
🦎  LIZARD  #animal #reptile
🐍  SNAKE  #Ophiuchus #animal #bearer #serpent #zodiac
🐲  DRAGON FACE  #animal #dragon #face #fairy #fairytale #tale
🐉  DRAGON  #animal #fairy #fairytale #knights #tale
🦕  SAUROPOD  #brachiosaurus #brontosaurus #dinosaur #diplodocus
🦖  T-REX  #Rex #T #Tyrannosaurus #dinosaur
🐳  SPOUTING WHALE  #animal #beach #face #ocean #spouting #whale
🐋  WHALE  #animal #beach #ocean
🐬  DOLPHIN  #animal #beach #flipper #ocean
🫍  ORCA  #marine #ocean #whale
🦭  SEAL  #animal #lion #ocean #sea
🐟  FISH  #Pisces #animal #dinner #fishes #fishing #zodiac
🐠  TROPICAL FISH  #animal #fish #fishes #tropical
🐡  BLOWFISH  #animal #fish
🦈  SHARK  #animal #fish
🐙  OCTOPUS  #animal #creature #ocean
🐚  SPIRAL SHELL  #animal #beach #conch #sea #shell #spiral
🪸  CORAL  #change #climate #ocean #reef #sea
🪼  JELLYFISH  #animal #aquarium #burn #invertebrate #jelly #life #marine #ocean #ouch #plankton #sea #sting #stinger #tentacles
🦀  CRAB  #Cancer #zodiac
🦞  LOBSTER  #animal #bisque #claws #seafood
🦐  SHRIMP  #food #shellfish #small
🦑  SQUID  #animal #food #mollusk
🦪  OYSTER  #diving #pearl
🐌  SNAIL  #animal #escargot #garden #nature #slug
🦋  BUTTERFLY  #insect #pretty
🫌  MONARCH BUTTERFLY  #caterpillar #change #fragile #hope #insect #metamorphosis #migration #transformation
🐛  BUG  #animal #garden #insect
🐜  ANT  #animal #garden #insect
🐝  HONEYBEE  #animal #bee #bumblebee #honey #insect #nature #spring
🪲  BEETLE  #animal #bug #insect
🐞  LADY BEETLE  #animal #beetle #garden #insect #lady #ladybird #ladybug #nature
🦗  CRICKET  #Orthoptera #animal #bug #grasshopper #insect
🪳  COCKROACH  #animal #insect #pest #roach
🕷️  SPIDER  #animal #insect
🕸️  SPIDER WEB  #spider #web
🦂  SCORPION  #Scorpio #Scorpius #zodiac
🦟  MOSQUITO  #bite #disease #fever #insect #malaria #pest #virus
🪰  FLY  #animal #disease #insect #maggot #pest #rotting
🪱  WORM  #animal #annelid #earthworm #parasite
🦠  MICROBE  #amoeba #bacteria #science #virus
💐  BOUQUET  #anniversary #birthday #date #flower #love #plant #romance
🌸  CHERRY BLOSSOM  #blossom #cherry #flower #plant #spring #springtime
💮  WHITE FLOWER  #flower #white
🪷  LOTUS  #Buddhism #Hinduism #beauty #calm #flower #peace #purity #serenity
🏵️  ROSETTE  #plant
🌹  ROSE  #beauty #elegant #flower #love #plant #red #valentine
🥀  WILTED FLOWER  #dying #flower #wilted
🌺  HIBISCUS  #flower #plant
🌻  SUNFLOWER  #flower #outdoors #plant #sun
🌼  BLOSSOM  #buttercup #dandelion #flower #plant
🌷  TULIP  #blossom #flower #growth #plant
🪻  HYACINTH  #bloom #bluebonnet #flower #indigo #lavender #lilac #lupine #plant #purple #shrub #snapdragon #spring #violet
🌱  SEEDLING  #plant #sapling #sprout #young
🪴  POTTED PLANT  #decor #grow #house #nurturing #plant #pot #potted
🌲  EVERGREEN TREE  #christmas #evergreen #forest #pine #tree
🌳  DECIDUOUS TREE  #deciduous #forest #green #habitat #shedding #tree
🌴  PALM TREE  #beach #palm #plant #tree #tropical
🌵  CACTUS  #desert #drought #nature #plant
🌾  SHEAF OF RICE  #ear #grain #grains #plant #rice #sheaf
🌿  HERB  #leaf #plant
☘️  SHAMROCK  #irish #plant
🍀  FOUR LEAF CLOVER  #4 #clover #four #four-leaf #irish #leaf #lucky #plant
🍁  MAPLE LEAF  #falling #leaf #maple
🍂  FALLEN LEAF  #autumn #fall #fallen #falling #leaf
🍃  LEAF FLUTTERING IN WIND  #blow #flutter #fluttering #leaf #wind
🪹  EMPTY NEST  #branch #empty #home #nest #nesting
🪺  NEST WITH EGGS  #bird #branch #egg #eggs #nest #nesting
🍄  MUSHROOM  #fungus #toadstool
🪾  LEAFLESS TREE  #bare #barren #branches #dead #drought #leafless #tree #trunk #winter #wood
🍇  GRAPES  #Dionysus #fruit #grape
🍈  MELON  #cantaloupe #fruit
🍉  WATERMELON  #fruit
🍊  TANGERINE  #c #citrus #fruit #nectarine #orange #vitamin
🍋  LEMON  #citrus #fruit #sour
🍋‍🟩  LIME  #acidity #citrus #cocktail #fruit #garnish #key #margarita #mojito #refreshing #salsa #sour #tangy #tequila #tropical #zest
🍌  BANANA  #fruit #potassium
🍍  PINEAPPLE  #colada #fruit #pina #tropical
🥭  MANGO  #food #fruit #tropical
🍎  RED APPLE  #apple #diet #food #fruit #health #red #ripe
🍏  GREEN APPLE  #apple #fruit #green
🍐  PEAR  #fruit
🍑  PEACH  #fruit
🍒  CHERRIES  #berries #cherry #fruit #red
🍓  STRAWBERRY  #berry #fruit
🫐  BLUEBERRIES  #berries #berry #bilberry #blue #blueberry #food #fruit
🥝  KIWI FRUIT  #food #fruit #kiwi
🍅  TOMATO  #food #fruit #vegetable
🫒  OLIVE  #food
🥥  COCONUT  #colada #palm #piña
🥑  AVOCADO  #food #fruit
🍆  EGGPLANT  #aubergine #vegetable
🥔  POTATO  #food #vegetable
🥕  CARROT  #food #vegetable
🌽  EAR OF CORN  #corn #crops #ear #farm #maize #maze
🌶️  HOT PEPPER  #hot #pepper
🫑  BELL PEPPER  #bell #capsicum #food #pepper #vegetable
🥒  CUCUMBER  #food #pickle #vegetable
🫝  PICKLE  #brine #condiment #cucumber #ferment #gherkin #relish #trouble
🥬  LEAFY GREEN  #bok #burgers #cabbage #choy #green #kale #leafy #lettuce #salad
🥦  BROCCOLI  #cabbage #wild
🧄  GARLIC  #flavoring
🧅  ONION  #flavoring
🥜  PEANUTS  #food #nut #peanut #vegetable
🫘  BEANS  #food #kidney #legume #small
🌰  CHESTNUT  #almond #plant
🫚  GINGER ROOT  #beer #ginger #health #herb #natural #root #spice
🫛  PEA POD  #beans #beanstalk #edamame #legume #pea #pod #soybean #vegetable #veggie
🍄‍🟫  BROWN MUSHROOM  #food #fungi #fungus #mushroom #nature #pizza #portobello #shiitake #shroom #spore #sprout #toppings #truffle #vegetable #vegetarian #veggie
🫜  ROOT VEGETABLE  #beet #food #garden #radish #root #salad #turnip #vegetable #vegetarian
🍞  BREAD  #carbs #food #grain #loaf #restaurant #toast #wheat
🥐  CROISSANT  #bread #breakfast #crescent #food #french #roll
🥖  BAGUETTE BREAD  #baguette #bread #food #french
🫓  FLATBREAD  #arepa #bread #food #gordita #lavash #naan #pita
🥨  PRETZEL  #convoluted #twisted
🥯  BAGEL  #bakery #bread #breakfast #schmear
🥞  PANCAKES  #breakfast #crêpe #food #hotcake #pancake
🧇  WAFFLE  #breakfast #indecisive #iron
🧀  CHEESE WEDGE  #cheese #wedge
🍖  MEAT ON BONE  #bone #meat
🍗  POULTRY LEG  #bone #chicken #drumstick #hungry #leg #poultry #turkey
🥩  CUT OF MEAT  #chop #cut #lambchop #meat #porkchop #red #steak
🥓  BACON  #breakfast #food #meat
🍔  HAMBURGER  #burger #eat #fast #food #hungry
🍟  FRENCH FRIES  #fast #food #french #fries
🍕  PIZZA  #cheese #food #hungry #pepperoni #slice
🌭  HOT DOG  #dog #frankfurter #hot #hotdog #sausage
🥪  SANDWICH  #bread
🌮  TACO  #mexican
🌯  BURRITO  #mexican #wrap
🫔  TAMALE  #food #mexican #pamonha #wrapped
🥙  STUFFED FLATBREAD  #falafel #flatbread #food #gyro #kebab #stuffed
🧆  FALAFEL  #chickpea #meatball
🥚  EGG  #breakfast #food
🍳  COOKING  #breakfast #easy #egg #fry #frying #over #pan #restaurant #side #sunny #up
🥘  SHALLOW PAN OF FOOD  #casserole #food #paella #pan #shallow
🍲  POT OF FOOD  #food #pot #soup #stew
🫕  FONDUE  #cheese #chocolate #food #melted #pot #ski
🥣  BOWL WITH SPOON  #bowl #breakfast #cereal #congee #oatmeal #porridge #spoon
🥗  GREEN SALAD  #food #green #salad
🍿  POPCORN  #corn #movie #pop
🧈  BUTTER  #dairy
🧂  SALT  #condiment #flavor #mad #salty #shaker #taste #upset
🥫  CANNED FOOD  #can #canned #food
🍱  BENTO BOX  #bento #box #food
🍘  RICE CRACKER  #cracker #food #rice
🍙  RICE BALL  #Japanese #ball #food #rice
🍚  COOKED RICE  #cooked #food #rice
🍛  CURRY RICE  #curry #food #rice
🍜  STEAMING BOWL  #bowl #chopsticks #food #noodle #pho #ramen #soup #steaming
🍝  SPAGHETTI  #food #meatballs #pasta #restaurant
🍠  ROASTED SWEET POTATO  #food #potato #roasted #sweet
🍢  ODEN  #food #kebab #restaurant #seafood #skewer #stick
🍣  SUSHI  #food
🍤  FRIED SHRIMP  #fried #prawn #shrimp #tempura
🍥  FISH CAKE WITH SWIRL  #cake #fish #food #pastry #restaurant #swirl
🥮  MOON CAKE  #autumn #cake #festival #moon #yuèbǐng
🍡  DANGO  #Japanese #dessert #skewer #stick #sweet
🥟  DUMPLING  #empanada #gyōza #jiaozi #pierogi #potsticker
🥠  FORTUNE COOKIE  #cookie #fortune #prophecy
🥡  TAKEOUT BOX  #box #chopsticks #delivery #food #oyster #pail #takeout
🍦  SOFT ICE CREAM  #cream #dessert #food #ice #icecream #restaurant #serve #soft #sweet
🍧  SHAVED ICE  #dessert #ice #restaurant #shaved #sweet
🍨  ICE CREAM  #cream #dessert #food #ice #restaurant #sweet
🍩  DOUGHNUT  #breakfast #dessert #donut #food #sweet
🍪  COOKIE  #chip #chocolate #dessert #sweet
🎂  BIRTHDAY CAKE  #bday #birthday #cake #celebration #dessert #happy #pastry #sweet
🍰  SHORTCAKE  #cake #dessert #pastry #slice #sweet
🧁  CUPCAKE  #bakery #dessert #sprinkles #sugar #sweet #treat
🥧  PIE  #apple #filling #fruit #meat #pastry #pumpkin #slice
🍫  CHOCOLATE BAR  #bar #candy #chocolate #dessert #halloween #sweet #tooth
🍬  CANDY  #cavities #dessert #halloween #restaurant #sweet #tooth #wrapper
🍭  LOLLIPOP  #candy #dessert #food #restaurant #sweet
🍮  CUSTARD  #dessert #pudding #sweet
🍯  HONEY POT  #barrel #bear #food #honey #honeypot #jar #pot #sweet
🍼  BABY BOTTLE  #babies #baby #birth #born #bottle #drink #infant #milk #newborn
🥛  GLASS OF MILK  #drink #glass #milk
☕  HOT BEVERAGE  #beverage #cafe #caffeine #chai #coffee #drink #hot #morning #steaming #tea
🫖  TEAPOT  #brew #drink #food #pot #tea
🍵  TEACUP WITHOUT HANDLE  #beverage #cup #drink #handle #oolong #tea #teacup
🍶  SAKE  #bar #beverage #bottle #cup #drink #restaurant
🍾  BOTTLE WITH POPPING CORK  #bar #bottle #cork #drink #popping
🍷  WINE GLASS  #alcohol #bar #beverage #booze #club #drink #drinking #drinks #glass #restaurant #wine
🍸  COCKTAIL GLASS  #alcohol #bar #booze #club #cocktail #drink #drinking #drinks #glass #mad #martini #men
🍹  TROPICAL DRINK  #alcohol #bar #booze #club #cocktail #drink #drinking #drinks #drunk #mai #party #tai #tropical #tropics
🍺  BEER MUG  #alcohol #ale #bar #beer #booze #drink #drinking #drinks #mug #octoberfest #oktoberfest #pint #stein #summer
🍻  CLINKING BEER MUGS  #alcohol #bar #beer #booze #bottoms #cheers #clink #clinking #drinking #drinks #mugs
🥂  CLINKING GLASSES  #celebrate #clink #clinking #drink #glass #glasses
🥃  TUMBLER GLASS  #glass #liquor #scotch #shot #tumbler #whiskey #whisky
🫗  POURING LIQUID  #accident #drink #empty #glass #liquid #oops #pour #pouring #spill #water
🥤  CUP WITH STRAW  #cup #drink #juice #malt #soda #soft #straw #water
🧋  BUBBLE TEA  #boba #bubble #food #milk #pearl #tea
🧃  BEVERAGE BOX  #beverage #box #juice #straw #sweet
🧉  MATE  #drink
🧊  ICE  #cold #cube #iceberg
🥢  CHOPSTICKS  #hashi #jeotgarak #kuaizi
🍽️  FORK AND KNIFE WITH PLATE  #cooking #dinner #eat #fork #knife #plate
🍴  FORK AND KNIFE  #breakfast #breaky #cooking #cutlery #delicious #dinner #eat #feed #food #fork #hungry #knife #lunch #restaurant #yum #yummy
🥄  SPOON  #eat #tableware
🔪  KITCHEN KNIFE  #chef #cooking #hocho #kitchen #knife #tool #weapon
🫙  JAR  #condiment #container #empty #nothing #sauce #store
🏺  AMPHORA  #Aquarius #cooking #drink #jug #tool #weapon #zodiac
🌍  GLOBE SHOWING EUROPE-AFRICA  #Africa #Europe #Europe-Africa #earth #globe #showing #world
🌎  GLOBE SHOWING AMERICAS  #Americas #earth #globe #showing #world
🌏  GLOBE SHOWING ASIA-AUSTRALIA  #Asia #Asia-Australia #Australia #earth #globe #showing #world
🌐  GLOBE WITH MERIDIANS  #earth #globe #internet #meridians #web #world #worldwide
🗺️  WORLD MAP  #map #world
🗾  MAP OF JAPAN  #Japan #map
🧭  COMPASS  #direction #magnetic #navigation #orienteering
🏔️  SNOW-CAPPED MOUNTAIN  #cold #mountain #snow #snow-capped
⛰️  MOUNTAIN  #mountain
🛘  LANDSLIDE  #avalanche #danger #disaster #earthquake #mountain #mudslide #rocks
🌋  VOLCANO  #eruption #mountain #nature
🗻  MOUNT FUJI  #fuji #mount #mountain #nature
🏕️  CAMPING  #camping
🏖️  BEACH WITH UMBRELLA  #beach #umbrella
🏜️  DESERT  #desert
🏝️  DESERT ISLAND  #desert #island
🏞️  NATIONAL PARK  #national #park
🏟️  STADIUM  #stadium
🏛️  CLASSICAL BUILDING  #building #classical
🏗️  BUILDING CONSTRUCTION  #building #construction #crane
🧱  BRICK  #bricks #clay #mortar #wall
🪨  ROCK  #boulder #heavy #solid #stone #tough
🪵  WOOD  #log #lumber #timber
🛖  HUT  #home #house #roundhouse #shelter #yurt
🏘️  HOUSES  #house
🏚️  DERELICT HOUSE  #derelict #home #house
🏠  HOUSE  #building #country #heart #home #ranch #settle #simple #suburban #suburbia #where
🏡  HOUSE WITH GARDEN  #building #country #garden #heart #home #house #ranch #settle #simple #suburban #suburbia #where
🏢  OFFICE BUILDING  #building #city #cubical #job #office
🏣  JAPANESE POST OFFICE  #Japanese #building #office #post
🏤  POST OFFICE  #European #building #office #post
🏥  HOSPITAL  #building #doctor #medicine
🏦  BANK  #building
🏨  HOTEL  #building
🏩  LOVE HOTEL  #building #hotel #love
🏪  CONVENIENCE STORE  #24 #building #convenience #hours #store
🏫  SCHOOL  #building
🏬  DEPARTMENT STORE  #building #department #store
🏭  FACTORY  #building
🏯  JAPANESE CASTLE  #Japanese #building #castle
🏰  CASTLE  #European #building
💒  WEDDING  #chapel #hitched #nuptials #romance
🗼  TOKYO TOWER  #Tokyo #tower
🗽  STATUE OF LIBERTY  #Liberty #Statue #liberty #new #ny #nyc #statue #york
⛪  CHURCH  #Christian #bless #chapel #cross #religion
🕌  MOSQUE  #Muslim #islam #masjid #religion
🛕  HINDU TEMPLE  #hindu #temple
🕍  SYNAGOGUE  #Jew #Jewish #judaism #religion #temple
⛩️  SHINTO SHRINE  #religion #shinto #shrine
🕋  KAABA  #Muslim #hajj #islam #religion #umrah
⛲  FOUNTAIN  #fountain
⛺  TENT  #camping
🌁  FOGGY  #fog
🌃  NIGHT WITH STARS  #night #star #stars
🏙️  CITYSCAPE  #city
🌄  SUNRISE OVER MOUNTAINS  #morning #mountains #over #sun #sunrise
🌅  SUNRISE  #morning #nature #sun
🌆  CITYSCAPE AT DUSK  #at #building #city #cityscape #dusk #evening #landscape #sun #sunset
🌇  SUNSET  #building #dusk #sun
🌉  BRIDGE AT NIGHT  #at #bridge #night
♨️  HOT SPRINGS  #hot #hotsprings #springs #steaming
🎠  CAROUSEL HORSE  #carousel #entertainment #horse
🛝  PLAYGROUND SLIDE  #amusement #park #play #playground #playing #slide #sliding #theme
🎡  FERRIS WHEEL  #amusement #ferris #park #theme #wheel
🎢  ROLLER COASTER  #amusement #coaster #park #roller #theme
💈  BARBER POLE  #barber #cut #fresh #haircut #pole #shave
🎪  CIRCUS TENT  #circus #tent
🚂  LOCOMOTIVE  #caboose #engine #railway #steam #train #trains #travel
🚃  RAILWAY CAR  #car #electric #railway #train #tram #travel #trolleybus
🚄  HIGH-SPEED TRAIN  #high-speed #railway #shinkansen #speed #train
🚅  BULLET TRAIN  #bullet #high-speed #nose #railway #shinkansen #speed #train #travel
🚆  TRAIN  #arrived #choo #railway
🚇  METRO  #subway #travel
🚈  LIGHT RAIL  #arrived #light #monorail #rail #railway
🚉  STATION  #railway #train
🚊  TRAM  #trolleybus
🚝  MONORAIL  #vehicle
🚞  MOUNTAIN RAILWAY  #car #mountain #railway #trip
🚋  TRAM CAR  #bus #car #tram #trolley #trolleybus
🚌  BUS  #school #vehicle
🚍  ONCOMING BUS  #bus #cars #oncoming
🚎  TROLLEYBUS  #bus #tram #trolley
🚐  MINIBUS  #bus #drive #van #vehicle
🚑  AMBULANCE  #emergency #vehicle
🚒  FIRE ENGINE  #engine #fire #truck
🚓  POLICE CAR  #5–0 #car #cops #patrol #police
🚔  ONCOMING POLICE CAR  #car #oncoming #police
🚕  TAXI  #cab #cabbie #car #drive #vehicle #yellow
🚖  ONCOMING TAXI  #cab #cabbie #cars #drove #hail #oncoming #taxi #yellow
🚗  AUTOMOBILE  #car #driving #vehicle
🚘  ONCOMING AUTOMOBILE  #automobile #car #cars #drove #oncoming #vehicle
🚙  SPORT UTILITY VEHICLE  #car #drive #recreational #sport #sportutility #utility #vehicle
🛻  PICKUP TRUCK  #automobile #car #flatbed #pick-up #pickup #transportation #truck
🚚  DELIVERY TRUCK  #car #delivery #drive #truck #vehicle
🚛  ARTICULATED LORRY  #articulated #car #drive #lorry #move #semi #truck #vehicle
🚜  TRACTOR  #vehicle
🏎️  RACING CAR  #car #racing #zoom
🏍️  MOTORCYCLE  #racing
🛵  MOTOR SCOOTER  #motor #scooter
🦽  MANUAL WHEELCHAIR  #accessibility #manual #wheelchair
🦼  MOTORIZED WHEELCHAIR  #accessibility #motorized #wheelchair
🛺  AUTO RICKSHAW  #auto #rickshaw #tuk
🚲  BICYCLE  #bike #class #cycle #cycling #cyclist #gang #ride #spin #spinning
🛴  KICK SCOOTER  #kick #scooter
🛹  SKATEBOARD  #board #skate #skater #wheels
🛼  ROLLER SKATE  #blades #roller #skate #skates #sport
🚏  BUS STOP  #bus #busstop #stop
🛣️  MOTORWAY  #highway #road
🛤️  RAILWAY TRACK  #railway #track #train
🛢️  OIL DRUM  #drum #oil
⛽  FUEL PUMP  #diesel #fuel #fuelpump #gas #gasoline #pump #station
🛞  WHEEL  #car #circle #tire #turn #vehicle
🚨  POLICE CAR LIGHT  #alarm #alert #beacon #car #emergency #light #police #revolving #siren
🚥  HORIZONTAL TRAFFIC LIGHT  #horizontal #intersection #light #signal #stop #stoplight #traffic
🚦  VERTICAL TRAFFIC LIGHT  #drove #intersection #light #signal #stop #stoplight #traffic #vertical
🛑  STOP SIGN  #octagonal #sign #stop
🚧  CONSTRUCTION  #barrier
🛙  LIGHTHOUSE  #beacon #enlightenment #guidance #hope #light #maritime #navigation #sea #signal
⚓  ANCHOR  #ship #tool
🛟  RING BUOY  #buoy #float #life #lifesaver #preserver #rescue #ring #safety #save #saver #swim
⛵  SAILBOAT  #boat #resort #sailing #sea #yacht
🛶  CANOE  #boat
🚤  SPEEDBOAT  #billionaire #boat #lake #luxury #millionaire #summer #travel
🛳️  PASSENGER SHIP  #passenger #ship
⛴️  FERRY  #boat #passenger
🛥️  MOTOR BOAT  #boat #motor #motorboat
🚢  SHIP  #boat #passenger #travel
✈️  AIRPLANE  #aeroplane #fly #flying #jet #plane #travel
🛩️  SMALL AIRPLANE  #aeroplane #airplane #plane #small
🛫  AIRPLANE DEPARTURE  #aeroplane #airplane #check-in #departure #departures #plane
🛬  AIRPLANE ARRIVAL  #aeroplane #airplane #arrival #arrivals #arriving #landing #plane
🪂  PARACHUTE  #hang-glide #parasail #skydive
💺  SEAT  #chair
🚁  HELICOPTER  #copter #roflcopter #travel #vehicle
🚟  SUSPENSION RAILWAY  #railway #suspension
🚠  MOUNTAIN CABLEWAY  #cable #cableway #gondola #lift #mountain #ski
🚡  AERIAL TRAMWAY  #aerial #cable #car #gondola #ropeway #tramway
🛰️  SATELLITE  #space
🚀  ROCKET  #launch #rockets #space #travel
🛸  FLYING SAUCER  #UFO #aliens #extra #flying #saucer #terrestrial
🛎️  BELLHOP BELL  #bell #bellhop #hotel
🧳  LUGGAGE  #bag #packing #roller #suitcase #travel
⌛  HOURGLASS DONE  #done #hourglass #sand #time #timer
⏳  HOURGLASS NOT DONE  #done #flowing #hourglass #hours #not #sand #timer #waiting #yolo
⌚  WATCH  #clock #time
⏰  ALARM CLOCK  #alarm #clock #hours #hrs #late #time #waiting
⏱️  STOPWATCH  #clock #time
⏲️  TIMER CLOCK  #clock #timer
🕰️  MANTELPIECE CLOCK  #clock #mantelpiece #time
🕛  TWELVE O’CLOCK  #12 #12:00 #clock #o’clock #time #twelve
🕧  TWELVE-THIRTY  #12 #12:30 #30 #clock #thirty #time #twelve
🕐  ONE O’CLOCK  #1 #1:00 #clock #one #o’clock #time
🕜  ONE-THIRTY  #1 #1:30 #30 #clock #one #thirty #time
🕑  TWO O’CLOCK  #2 #2:00 #clock #o’clock #time #two
🕝  TWO-THIRTY  #2 #2:30 #30 #clock #thirty #time #two
🕒  THREE O’CLOCK  #3 #3:00 #clock #o’clock #three #time
🕞  THREE-THIRTY  #3 #30 #3:30 #clock #thirty #three #time
🕓  FOUR O’CLOCK  #4 #4:00 #clock #four #o’clock #time
🕟  FOUR-THIRTY  #30 #4 #4:30 #clock #four #thirty #time
🕔  FIVE O’CLOCK  #5 #5:00 #clock #five #o’clock #time
🕠  FIVE-THIRTY  #30 #5 #5:30 #clock #five #thirty #time
🕕  SIX O’CLOCK  #6 #6:00 #clock #o’clock #six #time
🕡  SIX-THIRTY  #30 #6 #6:30 #clock #six #thirty
🕖  SEVEN O’CLOCK  #0 #7 #7:00 #clock #o’clock #seven
🕢  SEVEN-THIRTY  #30 #7 #7:30 #clock #seven #thirty
🕗  EIGHT O’CLOCK  #8 #8:00 #clock #eight #o’clock #time
🕣  EIGHT-THIRTY  #30 #8 #8:30 #clock #eight #thirty #time
🕘  NINE O’CLOCK  #9 #9:00 #clock #nine #o’clock #time
🕤  NINE-THIRTY  #30 #9 #9:30 #clock #nine #thirty #time
🕙  TEN O’CLOCK  #0 #10 #10:00 #clock #o’clock #ten
🕥  TEN-THIRTY  #10 #10:30 #30 #clock #ten #thirty #time
🕚  ELEVEN O’CLOCK  #11 #11:00 #clock #eleven #o’clock #time
🕦  ELEVEN-THIRTY  #11 #11:30 #30 #clock #eleven #thirty #time
🌑  NEW MOON  #dark #moon #new #space
🌒  WAXING CRESCENT MOON  #crescent #dreams #moon #space #waxing
🌓  FIRST QUARTER MOON  #first #moon #quarter #space
🌔  WAXING GIBBOUS MOON  #gibbous #moon #space #waxing
🌕  FULL MOON  #full #moon #space
🌖  WANING GIBBOUS MOON  #gibbous #moon #space #waning
🌗  LAST QUARTER MOON  #last #moon #quarter #space
🌘  WANING CRESCENT MOON  #crescent #moon #space #waning
🌙  CRESCENT MOON  #crescent #moon #ramadan #space
🌚  NEW MOON FACE  #face #moon #new #space
🌛  FIRST QUARTER MOON FACE  #face #first #moon #quarter #space
🌜  LAST QUARTER MOON FACE  #dreams #face #last #moon #quarter
🌡️  THERMOMETER  #weather
☀️  SUN  #bright #rays #space #sunny #weather
🌝  FULL MOON FACE  #bright #face #full #moon
🌞  SUN WITH FACE  #beach #bright #day #face #heat #shine #sun #sunny #sunshine #weather
🪐  RINGED PLANET  #planet #ringed #saturn #saturnine
⭐  STAR  #astronomy #medium #stars #white
🌟  GLOWING STAR  #glittery #glow #glowing #night #shining #sparkle #star #win
🌠  SHOOTING STAR  #falling #night #shooting #space #star
🌌  MILKY WAY  #milky #space #way
☁️  CLOUD  #weather
⛅  SUN BEHIND CLOUD  #behind #cloud #cloudy #sun #weather
⛈️  CLOUD WITH LIGHTNING AND RAIN  #cloud #lightning #rain #thunder #thunderstorm
🌤️  SUN BEHIND SMALL CLOUD  #behind #cloud #sun #weather
🌥️  SUN BEHIND LARGE CLOUD  #behind #cloud #sun #weather
🌦️  SUN BEHIND RAIN CLOUD  #behind #cloud #rain #sun #weather
🌧️  CLOUD WITH RAIN  #cloud #rain #weather
🌨️  CLOUD WITH SNOW  #cloud #cold #snow #weather
🌩️  CLOUD WITH LIGHTNING  #cloud #lightning #weather
🌪️  TORNADO  #cloud #weather #whirlwind
🌫️  FOG  #cloud #weather
🌬️  WIND FACE  #blow #cloud #face #wind
🌀  CYCLONE  #dizzy #hurricane #twister #typhoon #weather
🌈  RAINBOW  #gay #genderqueer #glbt #glbtq #lesbian #lgbt #lgbtq #lgbtqia #nature #pride #queer #rain #trans #transgender #weather
🌂  CLOSED UMBRELLA  #closed #clothing #rain #umbrella
☂️  UMBRELLA  #clothing #rain
☔  UMBRELLA WITH RAIN DROPS  #clothing #drop #drops #rain #umbrella #weather
⛱️  UMBRELLA ON GROUND  #ground #rain #sun #umbrella
⚡  HIGH VOLTAGE  #danger #electric #electricity #high #lightning #nature #thunder #thunderbolt #voltage #zap
❄️  SNOWFLAKE  #cold #snow #weather
☃️  SNOWMAN  #cold #man #snow
⛄  SNOWMAN WITHOUT SNOW  #cold #man #snow #snowman
☄️  COMET  #space
🪋  METEOR  #apocalypse #falling #fireball #gravity #rock #space #star
🔥  FIRE  #af #burn #flame #hot #lit #litaf #tool
💧  DROPLET  #cold #comic #drop #nature #sad #sweat #tear #water #weather
🌊  WATER WAVE  #nature #ocean #surf #surfer #surfing #water #wave
🎃  JACK-O-LANTERN  #celebration #halloween #jack #lantern #pumpkin
🎄  CHRISTMAS TREE  #Christmas #celebration #tree
🎆  FIREWORKS  #boom #celebration #entertainment #yolo
🎇  SPARKLER  #boom #celebration #fireworks #sparkle
🧨  FIRECRACKER  #dynamite #explosive #fire #fireworks #light #pop #popping #spark
✨  SPARKLES  #* #magic #sparkle #star
🎈  BALLOON  #birthday #celebrate #celebration
🎉  PARTY POPPER  #awesome #birthday #celebrate #celebration #excited #hooray #party #popper #tada #woohoo
🎊  CONFETTI BALL  #ball #celebrate #celebration #confetti #party #woohoo
🎋  TANABATA TREE  #Japanese #banner #celebration #tanabata #tree
🎍  PINE DECORATION  #Japanese #bamboo #celebration #decoration #pine #plant
🎎  JAPANESE DOLLS  #Japanese #celebration #doll #dolls #festival
🎏  CARP STREAMER  #carp #celebration #streamer
🎐  WIND CHIME  #bell #celebration #chime #wind
🎑  MOON VIEWING CEREMONY  #celebration #ceremony #moon #viewing
🧧  RED ENVELOPE  #envelope #gift #good #hóngbāo #lai #luck #money #red #see
🎀  RIBBON  #celebration
🎁  WRAPPED GIFT  #birthday #bow #box #celebration #christmas #gift #present #surprise #wrapped
🎗️  REMINDER RIBBON  #celebration #reminder #ribbon
🎟️  ADMISSION TICKETS  #admission #ticket #tickets
🎫  TICKET  #admission #stub
🎖️  MILITARY MEDAL  #award #celebration #medal #military
🏆  TROPHY  #champion #champs #prize #slay #sport #victory #win #winning
🏅  SPORTS MEDAL  #award #gold #medal #sports #winner
🥇  1ST PLACE MEDAL  #1st #first #gold #medal #place
🥈  2ND PLACE MEDAL  #2nd #medal #place #second #silver
🥉  3RD PLACE MEDAL  #3rd #bronze #medal #place #third
⚽  SOCCER BALL  #ball #football #futbol #soccer #sport
⚾  BASEBALL  #ball #sport
🥎  SOFTBALL  #ball #glove #sports #underarm
🏀  BASKETBALL  #ball #hoop #sport
🏐  VOLLEYBALL  #ball #game
🏈  AMERICAN FOOTBALL  #american #ball #bowl #football #sport #super
🏉  RUGBY FOOTBALL  #ball #football #rugby #sport
🎾  TENNIS  #ball #racquet #sport
🥏  FLYING DISC  #disc #flying #ultimate
🎳  BOWLING  #ball #game #sport #strike
🏏  CRICKET GAME  #ball #bat #cricket #game
🏑  FIELD HOCKEY  #ball #field #game #hockey #stick
🏒  ICE HOCKEY  #game #hockey #ice #puck #stick
🥍  LACROSSE  #ball #goal #sports #stick
🏓  PING PONG  #ball #bat #game #paddle #ping #pingpong #pong #table #tennis
🏸  BADMINTON  #birdie #game #racquet #shuttlecock
🥊  BOXING GLOVE  #boxing #glove
🥋  MARTIAL ARTS UNIFORM  #arts #judo #karate #martial #taekwondo #uniform
🥅  GOAL NET  #goal #net
⛳  FLAG IN HOLE  #flag #golf #hole #sport
⛸️  ICE SKATE  #ice #skate #skating
🎣  FISHING POLE  #entertainment #fish #fishing #pole #sport
🤿  DIVING MASK  #diving #mask #scuba #snorkeling
🎽  RUNNING SHIRT  #athletics #running #sash #shirt
🎿  SKIS  #ski #snow #sport
🛷  SLED  #luge #sledge #sleigh #snow #toboggan
🥌  CURLING STONE  #curling #game #rock #stone
🎯  BULLSEYE  #bull #dart #direct #entertainment #game #hit #target
🪀  YO-YO  #fluctuate #toy
🪁  KITE  #fly #soar
🔫  WATER PISTOL  #gun #handgun #pistol #revolver #tool #water #weapon
🎱  POOL 8 BALL  #8 #8ball #ball #billiard #eight #game #pool
🔮  CRYSTAL BALL  #ball #crystal #fairy #fairytale #fantasy #fortune #future #magic #tale #tool
🪄  MAGIC WAND  #magic #magician #wand #witch #wizard
🎮  VIDEO GAME  #controller #entertainment #game #video
🕹️  JOYSTICK  #game #video #videogame
🎰  SLOT MACHINE  #casino #gamble #gambling #game #machine #slot #slots
🎲  GAME DIE  #dice #die #entertainment #game
🧩  PUZZLE PIECE  #clue #interlocking #jigsaw #piece #puzzle
🧸  TEDDY BEAR  #bear #plaything #plush #stuffed #teddy #toy
🪅  PIñATA  #candy #celebrate #celebration #cinco #de #festive #mayo #party #pinada #pinata
🪩  MIRROR BALL  #ball #dance #disco #glitter #mirror #party
🪆  NESTING DOLLS  #babooshka #baboushka #babushka #doll #dolls #matryoshka #nesting #russia
♠️  SPADE SUIT  #card #game #spade #suit
♥️  HEART SUIT  #card #emotion #game #heart #hearts #suit
♦️  DIAMOND SUIT  #card #diamond #game #suit
♣️  CLUB SUIT  #card #club #clubs #game #suit
♟️  CHESS PAWN  #chess #dupe #expendable #pawn
🃏  JOKER  #card #game #wildcard
🀄  MAHJONG RED DRAGON  #dragon #game #mahjong #red
🎴  FLOWER PLAYING CARDS  #Japanese #card #cards #flower #game #playing
🎭  PERFORMING ARTS  #actor #actress #art #arts #entertainment #mask #performing #theater #theatre #thespian
🖼️  FRAMED PICTURE  #art #frame #framed #museum #painting #picture
🎨  ARTIST PALETTE  #art #artist #artsy #arty #colorful #creative #entertainment #museum #painter #painting #palette
🧵  THREAD  #needle #sewing #spool #string
🪡  SEWING NEEDLE  #embroidery #needle #sew #sewing #stitches #sutures #tailoring #thread
🧶  YARN  #ball #crochet #knit
🪢  KNOT  #cord #rope #tangled #tie #twine #twist
👓  GLASSES  #clothing #eye #eyeglasses #eyewear
🕶️  SUNGLASSES  #dark #eye #eyewear #glasses
🥽  GOGGLES  #dive #eye #protection #scuba #swimming #welding
🥼  LAB COAT  #clothes #coat #doctor #dr #experiment #jacket #lab #scientist #white
🦺  SAFETY VEST  #emergency #safety #vest
👔  NECKTIE  #clothing #employed #serious #shirt #tie
👕  T-SHIRT  #blue #casual #clothes #clothing #collar #dressed #shirt #shopping #tshirt #weekend
👖  JEANS  #blue #casual #clothes #clothing #denim #dressed #pants #shopping #trousers #weekend
🧣  SCARF  #bundle #cold #neck #up
🧤  GLOVES  #hand
🧥  COAT  #brr #bundle #cold #jacket #up
🧦  SOCKS  #stocking
👗  DRESS  #clothes #clothing #dressed #fancy #shopping
👘  KIMONO  #clothing #comfortable
🥻  SARI  #clothing #dress
🩱  ONE-PIECE SWIMSUIT  #bathing #one-piece #suit #swimsuit
🩲  BRIEFS  #bathing #one-piece #suit #swimsuit #underwear
🩳  SHORTS  #bathing #pants #suit #swimsuit #underwear
👙  BIKINI  #bathing #beach #clothing #pool #suit #swim
👚  WOMAN’S CLOTHES  #blouse #clothes #clothing #collar #dress #dressed #lady #shirt #shopping #woman #woman’s
🪭  FOLDING HAND FAN  #clack #clap #cool #cooling #dance #fan #flirt #flutter #folding #hand #hot #shy
👛  PURSE  #clothes #clothing #coin #dress #fancy #handbag #shopping
👜  HANDBAG  #bag #clothes #clothing #dress #lady #purse #shopping
👝  CLUTCH BAG  #bag #clothes #clothing #clutch #dress #handbag #pouch #purse
🛍️  SHOPPING BAGS  #bag #bags #hotel #shopping
🎒  BACKPACK  #backpacking #bag #bookbag #education #rucksack #satchel #school
🩴  THONG SANDAL  #beach #flip #flop #sandal #sandals #shoe #thong #thongs #zōri
👞  MAN’S SHOE  #brown #clothes #clothing #feet #foot #kick #man #man’s #shoe #shoes #shopping
👟  RUNNING SHOE  #athletic #clothes #clothing #fast #kick #running #shoe #shoes #shopping #sneaker #tennis
🥾  HIKING BOOT  #backpacking #boot #brown #camping #hiking #outdoors #shoe
🥿  FLAT SHOE  #ballet #comfy #flat #flats #shoe #slip-on #slipper
👠  HIGH-HEELED SHOE  #clothes #clothing #dress #fashion #heel #heels #high-heeled #shoe #shoes #shopping #stiletto #woman
👡  WOMAN’S SANDAL  #clothing #sandal #shoe #woman #woman’s
🩰  BALLET SHOES  #ballet #dance #shoes
👢  WOMAN’S BOOT  #boot #clothes #clothing #dress #shoe #shoes #shopping #woman #woman’s
🪮  HAIR PICK  #Afro #comb #groom #hair #pick
👑  CROWN  #clothing #family #king #medieval #queen #royal #royalty #win
👒  WOMAN’S HAT  #clothes #clothing #garden #hat #hats #party #woman #woman’s
🎩  TOP HAT  #clothes #clothing #fancy #formal #hat #magic #top #tophat
🎓  GRADUATION CAP  #cap #celebration #clothing #education #graduation #hat #scholar
🧢  BILLED CAP  #baseball #bent #billed #cap #dad #hat
🪖  MILITARY HELMET  #army #helmet #military #soldier #war #warrior
⛑️  RESCUE WORKER’S HELMET  #aid #cross #face #hat #helmet #rescue #worker’s
📿  PRAYER BEADS  #beads #clothing #necklace #prayer #religion
💄  LIPSTICK  #cosmetics #date #makeup
💍  RING  #diamond #engaged #engagement #married #romance #shiny #sparkling #wedding
💎  GEM STONE  #diamond #engagement #gem #jewel #money #romance #stone #wedding
🔇  MUTED SPEAKER  #mute #muted #quiet #silent #sound #speaker
🔈  SPEAKER LOW VOLUME  #low #soft #sound #speaker #volume
🔉  SPEAKER MEDIUM VOLUME  #medium #sound #speaker #volume
🔊  SPEAKER HIGH VOLUME  #high #loud #music #sound #speaker #volume
📢  LOUDSPEAKER  #address #communication #loud #public #sound
📣  MEGAPHONE  #cheering #sound
📯  POSTAL HORN  #horn #post #postal
🔔  BELL  #break #church #sound
🔕  BELL WITH SLASH  #bell #forbidden #mute #no #not #prohibited #quiet #silent #slash #sound
🎼  MUSICAL SCORE  #music #musical #note #score
🎵  MUSICAL NOTE  #music #musical #note #sound
🎶  MUSICAL NOTES  #music #musical #note #notes #sound
🎙️  STUDIO MICROPHONE  #mic #microphone #music #studio
🎚️  LEVEL SLIDER  #level #music #slider
🎛️  CONTROL KNOBS  #control #knobs #music
🎤  MICROPHONE  #karaoke #mic #music #sing #sound
🎧  HEADPHONE  #earbud #sound
📻  RADIO  #entertainment #tbt #video
🎷  SAXOPHONE  #instrument #music #sax
🎺  TRUMPET  #instrument #music
🪊  TROMBONE  #brass #instrument #jazz #music #sad #slide
🪗  ACCORDION  #box #concertina #instrument #music #squeeze #squeezebox
🎸  GUITAR  #instrument #music #strat
🎹  MUSICAL KEYBOARD  #instrument #keyboard #music #musical #piano
🎻  VIOLIN  #instrument #music
🪕  BANJO  #music #stringed
🥁  DRUM  #drumsticks #music
🪘  LONG DRUM  #beat #conga #drum #instrument #long #rhythm
🪇  MARACAS  #cha #dance #instrument #music #party #percussion #rattle #shake #shaker
🪈  FLUTE  #band #fife #flautist #instrument #marching #music #orchestra #piccolo #pipe #recorder #woodwind
🪉  HARP  #cupid #instrument #love #music #orchestra
📱  MOBILE PHONE  #cell #communication #mobile #phone #telephone
📲  MOBILE PHONE WITH ARROW  #arrow #build #call #cell #communication #mobile #phone #receive #telephone
☎️  TELEPHONE  #phone
📞  TELEPHONE RECEIVER  #communication #phone #receiver #telephone #voip
📟  PAGER  #communication
📠  FAX MACHINE  #communication #fax #machine
🔋  BATTERY  #battery
🪫  LOW BATTERY  #battery #drained #electronic #energy #low #power
🔌  ELECTRIC PLUG  #electric #electricity #plug
💻  LAPTOP  #computer #office #pc #personal
🖥️  DESKTOP COMPUTER  #computer #desktop #monitor
🖨️  PRINTER  #computer
⌨️  KEYBOARD  #computer
🖱️  COMPUTER MOUSE  #computer #mouse
🖲️  TRACKBALL  #computer
💽  COMPUTER DISK  #computer #disk #minidisk #optical
💾  FLOPPY DISK  #computer #disk #floppy
💿  OPTICAL DISK  #CD #blu-ray #computer #disk #dvd #optical
📀  DVD  #Blu-ray #DVD #cd #computer #disk #optical
🧮  ABACUS  #calculation #calculator
🎥  MOVIE CAMERA  #bollywood #camera #cinema #film #hollywood #movie #record
🎞️  FILM FRAMES  #cinema #film #frames #movie
📽️  FILM PROJECTOR  #cinema #film #movie #projector #video
🎬  CLAPPER BOARD  #action #board #clapper #movie
📺  TELEVISION  #tv #video
📷  CAMERA  #photo #selfie #snap #tbt #trip #video
📸  CAMERA WITH FLASH  #camera #flash #video
📹  VIDEO CAMERA  #camcorder #camera #tbt #video
📼  VIDEOCASSETTE  #old #school #tape #vcr #vhs #video
🔍  MAGNIFYING GLASS TILTED LEFT  #glass #lab #left #left-pointing #magnifying #science #search #tilted #tool
🔎  MAGNIFYING GLASS TILTED RIGHT  #contact #glass #lab #magnifying #right #right-pointing #science #search #tilted #tool
🕯️  CANDLE  #light
💡  LIGHT BULB  #bulb #comic #electric #idea #light
🔦  FLASHLIGHT  #electric #light #tool #torch
🏮  RED PAPER LANTERN  #bar #lantern #light #paper #red #restaurant
🪔  DIYA LAMP  #diya #lamp #light #oil
📔  NOTEBOOK WITH DECORATIVE COVER  #book #cover #decorated #decorative #education #notebook #school #writing
📕  CLOSED BOOK  #book #closed #education
📖  OPEN BOOK  #book #education #fantasy #knowledge #library #novels #open #reading
📗  GREEN BOOK  #book #education #fantasy #green #library #reading
📘  BLUE BOOK  #blue #book #education #fantasy #library #reading
📙  ORANGE BOOK  #book #education #fantasy #library #orange #reading
📚  BOOKS  #book #education #fantasy #knowledge #library #novels #reading #school #study
📓  NOTEBOOK  #notebook
📒  LEDGER  #notebook
📃  PAGE WITH CURL  #curl #document #page #paper
📜  SCROLL  #paper
📄  PAGE FACING UP  #document #facing #page #paper #up
📰  NEWSPAPER  #communication #news #paper
🗞️  ROLLED-UP NEWSPAPER  #news #newspaper #paper #rolled #rolled-up
📑  BOOKMARK TABS  #bookmark #mark #marker #tabs
🔖  BOOKMARK  #mark
🏷️  LABEL  #tag
🪙  COIN  #dollar #euro #gold #metal #money #rich #silver #treasure
💰  MONEY BAG  #bag #bank #bet #billion #cash #cost #dollar #gold #million #money #moneybag #paid #paying #pot #rich #win
🪎  TREASURE CHEST  #gem #gold #jewels #loot #money #prize #silver #valuables #wealth
💴  YEN BANKNOTE  #bank #banknote #bill #currency #money #note #yen
💵  DOLLAR BANKNOTE  #bank #banknote #bill #currency #dollar #money #note
💶  EURO BANKNOTE  #100 #bank #banknote #bill #currency #euro #money #note #rich
💷  POUND BANKNOTE  #bank #banknote #bill #billion #cash #currency #money #note #pound #pounds
💸  MONEY WITH WINGS  #bank #banknote #bill #billion #cash #dollar #fly #million #money #note #pay #wings
💳  CREDIT CARD  #bank #card #cash #charge #credit #money #pay
🧾  RECEIPT  #accounting #bookkeeping #evidence #invoice #proof
💹  CHART INCREASING WITH YEN  #bank #chart #currency #graph #growth #increasing #market #money #rise #trend #upward #yen
✉️  ENVELOPE  #e-mail #email #letter
📧  E-MAIL  #email #letter #mail
📨  INCOMING ENVELOPE  #delivering #e-mail #email #envelope #incoming #letter #mail #receive #sent
📩  ENVELOPE WITH ARROW  #arrow #communication #down #e-mail #email #envelope #letter #mail #outgoing #send #sent
📤  OUTBOX TRAY  #box #email #letter #mail #outbox #sent #tray
📥  INBOX TRAY  #box #email #inbox #letter #mail #receive #tray #zero
📦  PACKAGE  #box #communication #delivery #parcel #shipping
📫  CLOSED MAILBOX WITH RAISED FLAG  #closed #communication #flag #mail #mailbox #postbox #raised
📪  CLOSED MAILBOX WITH LOWERED FLAG  #closed #flag #lowered #mail #mailbox #postbox
📬  OPEN MAILBOX WITH RAISED FLAG  #flag #mail #mailbox #open #postbox #raised
📭  OPEN MAILBOX WITH LOWERED FLAG  #flag #lowered #mail #mailbox #open #postbox
📮  POSTBOX  #mail #mailbox
🗳️  BALLOT BOX WITH BALLOT  #ballot #box
✏️  PENCIL  #pencil
✒️  BLACK NIB  #black #nib #pen
🖋️  FOUNTAIN PEN  #fountain #pen
🖊️  PEN  #ballpoint
🖌️  PAINTBRUSH  #painting
🖍️  CRAYON  #crayon
📝  MEMO  #communication #media #notes #pencil
🪌  ERASER  #correction #delete #drawing #erase #error #mistake #remove #rub #undo #writing
💼  BRIEFCASE  #office
📁  FILE FOLDER  #file #folder
📂  OPEN FILE FOLDER  #file #folder #open
🗂️  CARD INDEX DIVIDERS  #card #dividers #index
📅  CALENDAR  #date
📆  TEAR-OFF CALENDAR  #calendar #tear-off
🗒️  SPIRAL NOTEPAD  #note #notepad #pad #spiral
🗓️  SPIRAL CALENDAR  #calendar #pad #spiral
📇  CARD INDEX  #card #index #old #rolodex #school
📈  CHART INCREASING  #chart #data #graph #growth #increasing #right #trend #up #upward
📉  CHART DECREASING  #chart #data #decreasing #down #downward #graph #negative #trend
📊  BAR CHART  #bar #chart #data #graph
📋  CLIPBOARD  #do #list #notes
📌  PUSHPIN  #collage #pin
📍  ROUND PUSHPIN  #location #map #pin #pushpin #round
📎  PAPERCLIP  #paperclip
🖇️  LINKED PAPERCLIPS  #link #linked #paperclip #paperclips
📏  STRAIGHT RULER  #angle #edge #math #ruler #straight #straightedge
📐  TRIANGULAR RULER  #angle #math #rule #ruler #set #slide #triangle #triangular
✂️  SCISSORS  #cut #cutting #paper #tool
🗃️  CARD FILE BOX  #box #card #file
🗄️  FILE CABINET  #cabinet #file #filing #paper
🗑️  WASTEBASKET  #can #garbage #trash #waste
🔒  LOCKED  #closed #lock #private
🔓  UNLOCKED  #cracked #lock #open #unlock
🔏  LOCKED WITH PEN  #ink #lock #locked #nib #pen #privacy
🔐  LOCKED WITH KEY  #bike #closed #key #lock #locked #secure
🔑  KEY  #keys #lock #major #password #unlock
🗝️  OLD KEY  #clue #key #lock #old
🪍  NET WITH HANDLE  #catch #collect #mesh #trap
🔨  HAMMER  #home #improvement #repairs #tool
🪓  AXE  #ax #chop #hatchet #split #wood
⛏️  PICK  #hammer #mining #tool
⚒️  HAMMER AND PICK  #hammer #pick #tool
🛠️  HAMMER AND WRENCH  #hammer #spanner #tool #wrench
🗡️  DAGGER  #knife #weapon
⚔️  CROSSED SWORDS  #crossed #swords #weapon
💣  BOMB  #boom #comic #dangerous #explosion #hot
🪃  BOOMERANG  #rebound #repercussion #weapon
🏹  BOW AND ARROW  #Sagittarius #archer #archery #arrow #bow #tool #weapon #zodiac
🛡️  SHIELD  #weapon
🪚  CARPENTRY SAW  #carpenter #carpentry #cut #lumber #saw #tool #trim
🔧  WRENCH  #home #improvement #spanner #tool
🪛  SCREWDRIVER  #flathead #handy #screw #tool
🔩  NUT AND BOLT  #bolt #home #improvement #nut #tool
⚙️  GEAR  #cog #cogwheel #tool
🗜️  CLAMP  #compress #tool #vice
⚖️  BALANCE SCALE  #Libra #balance #justice #scale #scales #tool #weight #zodiac
🦯  WHITE CANE  #accessibility #blind #cane #probing #white
🔗  LINK  #links
⛓️‍💥  BROKEN CHAIN  #break #breaking #broken #chain #cuffs #freedom
⛓️  CHAINS  #chain
🪝  HOOK  #catch #crook #curve #ensnare #point #selling
🧰  TOOLBOX  #box #chest #mechanic #red #tool
🧲  MAGNET  #attraction #horseshoe #magnetic #negative #positive #shape #u
🪜  LADDER  #climb #rung #step
🪏  SHOVEL  #bury #dig #garden #hole #plant #scoop #snow #spade
⚗️  ALEMBIC  #chemistry #tool
🧪  TEST TUBE  #chemist #chemistry #experiment #lab #science #test #tube
🧫  PETRI DISH  #bacteria #biologist #biology #culture #dish #lab #petri
🧬  DNA  #biologist #evolution #gene #genetics #life
🔬  MICROSCOPE  #experiment #lab #science #tool
🔭  TELESCOPE  #contact #extraterrestrial #science #tool
📡  SATELLITE ANTENNA  #aliens #antenna #contact #dish #satellite #science
💉  SYRINGE  #doctor #flu #medicine #needle #shot #sick #tool #vaccination
🩸  DROP OF BLOOD  #bleed #blood #donation #drop #injury #medicine #menstruation
💊  PILL  #doctor #drugs #medicated #medicine #pills #sick #vitamin
🩹  ADHESIVE BANDAGE  #adhesive #bandage
🩼  CRUTCH  #aid #cane #disability #help #hurt #injured #mobility #stick
🩺  STETHOSCOPE  #doctor #heart #medicine
🩻  X-RAY  #bones #doctor #medical #skeleton #skull #xray
🚪  DOOR  #back #closet #front
🛗  ELEVATOR  #accessibility #hoist #lift
🪞  MIRROR  #makeup #reflection #reflector #speculum
🪟  WINDOW  #air #frame #fresh #opening #transparent #view
🛏️  BED  #hotel #sleep
🛋️  COUCH AND LAMP  #couch #hotel #lamp
🪑  CHAIR  #seat #sit
🚽  TOILET  #bathroom
🪠  PLUNGER  #cup #force #plumber #poop #suction #toilet
🚿  SHOWER  #water
🛁  BATHTUB  #bath
🪤  MOUSE TRAP  #bait #cheese #lure #mouse #mousetrap #snare #trap
🪒  RAZOR  #sharp #shave
🧴  LOTION BOTTLE  #bottle #lotion #moisturizer #shampoo #sunscreen
🧷  SAFETY PIN  #diaper #pin #punk #rock #safety
🧹  BROOM  #cleaning #sweeping #witch
🧺  BASKET  #farming #laundry #picnic
🧻  ROLL OF PAPER  #paper #roll #toilet #towels
🪣  BUCKET  #cask #pail #vat
🧼  SOAP  #bar #bathing #clean #cleaning #lather #soapdish
🫧  BUBBLES  #bubble #burp #clean #floating #pearl #soap #underwater
🪥  TOOTHBRUSH  #bathroom #brush #clean #dental #hygiene #teeth #toiletry
🧽  SPONGE  #absorbing #cleaning #porous #soak
🧯  FIRE EXTINGUISHER  #extinguish #extinguisher #fire #quench
🛒  SHOPPING CART  #cart #shopping #trolley
🚬  CIGARETTE  #smoking
⚰️  COFFIN  #dead #death #vampire
🪦  HEADSTONE  #cemetery #dead #grave #graveyard #memorial #rip #tomb #tombstone
⚱️  FUNERAL URN  #ashes #death #funeral #urn
🧿  NAZAR AMULET  #amulet #bead #blue #charm #evil-eye #nazar #talisman
🪬  HAMSA  #Fatima #Mary #Miriam #amulet #fortune #guide #hand #palm #protect #protection
🗿  MOAI  #face #moyai #statue #stoneface #travel
🪧  PLACARD  #card #demonstration #notice #picket #plaque #protest #sign
🪪  IDENTIFICATION CARD  #ID #card #credentials #document #identification #license #security
🏧  ATM SIGN  #ATM #automated #bank #cash #money #sign #teller
🚮  LITTER IN BIN SIGN  #bin #litter #litterbin #sign
🚰  POTABLE WATER  #drinking #potable #water
♿  WHEELCHAIR SYMBOL  #access #handicap #symbol #wheelchair
🚹  MEN’S ROOM  #WC #bathroom #lavatory #man #men’s #restroom #room #toilet
🚺  WOMEN’S ROOM  #WC #bathroom #lavatory #restroom #room #toilet #woman #women’s
🚻  RESTROOM  #WC #bathroom #lavatory #toilet
🚼  BABY SYMBOL  #baby #changing #symbol
🚾  WATER CLOSET  #WC #bathroom #closet #lavatory #restroom #toilet #water
🛂  PASSPORT CONTROL  #control #passport
🛃  CUSTOMS  #packing
🛄  BAGGAGE CLAIM  #arrived #baggage #bags #case #checked #claim #journey #packing #plane #ready #travel #trip
🛅  LEFT LUGGAGE  #baggage #case #left #locker #luggage
⚠️  WARNING  #caution
🚸  CHILDREN CROSSING  #child #children #crossing #pedestrian #traffic
⛔  NO ENTRY  #do #entry #fail #forbidden #no #not #pass #prohibited #traffic
🚫  PROHIBITED  #entry #forbidden #no #not #smoke
🚳  NO BICYCLES  #bicycle #bicycles #bike #forbidden #no #not #prohibited
🚭  NO SMOKING  #forbidden #no #not #prohibited #smoke #smoking
🚯  NO LITTERING  #forbidden #litter #littering #no #not #prohibited
🚱  NON-POTABLE WATER  #dry #non-drinking #non-potable #prohibited #water
🚷  NO PEDESTRIANS  #forbidden #no #not #pedestrian #pedestrians #prohibited
📵  NO MOBILE PHONES  #cell #forbidden #mobile #no #not #phone #phones #prohibited #telephone
🔞  NO ONE UNDER EIGHTEEN  #18 #age #eighteen #forbidden #no #not #one #prohibited #restriction #underage
☢️  RADIOACTIVE  #sign
☣️  BIOHAZARD  #sign
⬆️  UP ARROW  #arrow #cardinal #direction #north #up
↗️  UP-RIGHT ARROW  #arrow #direction #intercardinal #northeast #up-right
➡️  RIGHT ARROW  #arrow #cardinal #direction #east #right
↘️  DOWN-RIGHT ARROW  #arrow #direction #down-right #intercardinal #southeast
⬇️  DOWN ARROW  #arrow #cardinal #direction #down #south
↙️  DOWN-LEFT ARROW  #arrow #direction #down-left #intercardinal #southwest
⬅️  LEFT ARROW  #arrow #cardinal #direction #left #west
↖️  UP-LEFT ARROW  #arrow #direction #intercardinal #northwest #up-left
↕️  UP-DOWN ARROW  #arrow #up-down
↔️  LEFT-RIGHT ARROW  #arrow #left-right
↩️  RIGHT ARROW CURVING LEFT  #arrow #curving #left #right
↪️  LEFT ARROW CURVING RIGHT  #arrow #curving #left #right
⤴️  RIGHT ARROW CURVING UP  #arrow #curving #right #up
⤵️  RIGHT ARROW CURVING DOWN  #arrow #curving #down #right
🔃  CLOCKWISE VERTICAL ARROWS  #arrow #arrows #clockwise #refresh #reload #vertical
🔄  COUNTERCLOCKWISE ARROWS BUTTON  #again #anticlockwise #arrow #arrows #button #counterclockwise #deja #refresh #rewindershins #vu
🔙  BACK ARROW  #BACK #arrow
🔚  END ARROW  #END #arrow
🔛  ON! ARROW  #ON! #arrow #mark
🔜  SOON ARROW  #SOON #arrow #brb #omw
🔝  TOP ARROW  #TOP #arrow #homie #up
🛐  PLACE OF WORSHIP  #place #pray #religion #worship
⚛️  ATOM SYMBOL  #atheist #atom #symbol
🕉️  OM  #Hindu #religion
✡️  STAR OF DAVID  #David #Jew #Jewish #judaism #religion #star
☸️  WHEEL OF DHARMA  #Buddhist #dharma #religion #wheel
☯️  YIN YANG  #difficult #lives #religion #tao #taoist #total #yang #yin #yinyang
✝️  LATIN CROSS  #Christian #christ #cross #latin #religion
☦️  ORTHODOX CROSS  #Christian #cross #orthodox #religion
☪️  STAR AND CRESCENT  #Muslim #crescent #islam #ramadan #religion #star
☮️  PEACE SYMBOL  #healing #peace #peaceful #symbol
🕎  MENORAH  #candelabrum #candlestick #hanukkah #jewish #judaism #religion
🔯  DOTTED SIX-POINTED STAR  #dotted #fortune #jewish #judaism #six-pointed #star
🪯  KHANDA  #Deg #Fateh #Khalsa #Khanda #Sikh #Sikhism #Tegh #religion
♈  ARIES  #horoscope #ram #zodiac
♉  TAURUS  #bull #horoscope #ox #zodiac
♊  GEMINI  #horoscope #twins #zodiac
♋  CANCER  #crab #horoscope #zodiac
♌  LEO  #horoscope #lion #zodiac
♍  VIRGO  #horoscope #zodiac
♎  LIBRA  #balance #horoscope #justice #scales #zodiac
♏  SCORPIO  #Scorpius #horoscope #scorpion #zodiac
♐  SAGITTARIUS  #archer #horoscope #zodiac
♑  CAPRICORN  #goat #horoscope #zodiac
♒  AQUARIUS  #bearer #horoscope #water #zodiac
♓  PISCES  #fish #horoscope #zodiac
⛎  OPHIUCHUS  #bearer #serpent #snake #zodiac
🔀  SHUFFLE TRACKS BUTTON  #arrow #button #crossed #shuffle #tracks
🔁  REPEAT BUTTON  #arrow #button #clockwise #repeat
🔂  REPEAT SINGLE BUTTON  #arrow #button #clockwise #once #repeat #single
▶️  PLAY BUTTON  #arrow #button #play #right #triangle
⏩  FAST-FORWARD BUTTON  #arrow #button #double #fast #fast-forward #forward
⏭️  NEXT TRACK BUTTON  #arrow #button #next #scene #track #triangle
⏯️  PLAY OR PAUSE BUTTON  #arrow #button #pause #play #right #triangle
◀️  REVERSE BUTTON  #arrow #button #left #reverse #triangle
⏪  FAST REVERSE BUTTON  #arrow #button #double #fast #reverse #rewind
⏮️  LAST TRACK BUTTON  #arrow #button #last #previous #scene #track #triangle
🔼  UPWARDS BUTTON  #arrow #button #red #up #upwards
⏫  FAST UP BUTTON  #arrow #button #double #fast #up
🔽  DOWNWARDS BUTTON  #arrow #button #down #downwards #red
⏬  FAST DOWN BUTTON  #arrow #button #double #down #fast
⏸️  PAUSE BUTTON  #bar #button #double #pause #vertical
⏹️  STOP BUTTON  #button #square #stop
⏺️  RECORD BUTTON  #button #circle #record
⏏️  EJECT BUTTON  #button #eject
🎦  CINEMA  #camera #film #movie
🔅  DIM BUTTON  #brightness #button #dim #low
🔆  BRIGHT BUTTON  #bright #brightness #button #light
📶  ANTENNA BARS  #antenna #bar #bars #cell #communication #mobile #phone #signal #telephone
🛜  WIRELESS  #broadband #computer #connectivity #hotspot #internet #network #router #smartphone #wi-fi #wifi #wlan
📳  VIBRATION MODE  #cell #communication #mobile #mode #phone #telephone #vibration
📴  MOBILE PHONE OFF  #cell #mobile #off #phone #telephone
♀️  FEMALE SIGN  #female #sign #woman
♂️  MALE SIGN  #male #man #sign
⚧️  TRANSGENDER SYMBOL  #symbol #transgender
✖️  MULTIPLY  #cancel #multiplication #sign #x #×
➕  PLUS  #+
➖  MINUS  #- #heavy #math #sign #−
➗  DIVIDE  #division #heavy #math #sign #÷
🟰  HEAVY EQUALS SIGN  #answer #equal #equality #equals #heavy #math #sign
♾️  INFINITY  #forever #unbounded #universal
‼️  DOUBLE EXCLAMATION MARK  #! #!! #bangbang #double #exclamation #mark #punctuation
⁉️  EXCLAMATION QUESTION MARK  #! #!? #? #exclamation #interrobang #mark #punctuation #question
❓  RED QUESTION MARK  #? #mark #punctuation #question #red
❔  WHITE QUESTION MARK  #? #mark #outlined #punctuation #question #white
❕  WHITE EXCLAMATION MARK  #! #bang #exclamation #mark #outlined #punctuation #white
❗  RED EXCLAMATION MARK  #! #bang #exclamation #mark #punctuation #red
〰️  WAVY DASH  #dash #punctuation #wavy
💱  CURRENCY EXCHANGE  #bank #currency #exchange #money
💲  HEAVY DOLLAR SIGN  #billion #cash #charge #currency #dollar #heavy #million #money #pay #sign
⚕️  MEDICAL SYMBOL  #aesculapius #medical #medicine #staff #symbol
♻️  RECYCLING SYMBOL  #recycle #recycling #symbol
⚜️  FLEUR-DE-LIS  #knights
🔱  TRIDENT EMBLEM  #anchor #emblem #poseidon #ship #tool #trident
📛  NAME BADGE  #badge #name
🔰  JAPANESE SYMBOL FOR BEGINNER  #Japanese #beginner #chevron #green #leaf #symbol #tool #yellow
⭕  HOLLOW RED CIRCLE  #circle #heavy #hollow #large #o #red
✅  CHECK MARK BUTTON  #button #check #checked #checkmark #complete #completed #done #fixed #mark #tick #✓
☑️  CHECK BOX WITH CHECK  #ballot #box #check #checked #done #off #tick #✓
✔️  CHECK MARK  #check #checked #checkmark #done #heavy #mark #tick #✓
❌  CROSS MARK  #cancel #cross #mark #multiplication #multiply #x #×
❎  CROSS MARK BUTTON  #button #cross #mark #multiplication #multiply #square #x #×
➰  CURLY LOOP  #curl #curly #loop
➿  DOUBLE CURLY LOOP  #curl #curly #double #loop
〽️  PART ALTERNATION MARK  #alternation #mark #part
✳️  EIGHT-SPOKED ASTERISK  #* #asterisk #eight-spoked
✴️  EIGHT-POINTED STAR  #* #eight-pointed #star
❇️  SPARKLE  #*
©️  COPYRIGHT  #C
®️  REGISTERED  #R
™️  TRADE MARK  #TM #mark #trade #trademark
🫟  SPLATTER  #drip #holi #ink #liquid #mess #paint #spill #stain
#️⃣  KEYCAP: #  #keycap
*️⃣  KEYCAP: *  #keycap
0️⃣  KEYCAP: 0  #0 #keycap #zero
1️⃣  KEYCAP: 1  #1 #keycap #one
2️⃣  KEYCAP: 2  #2 #keycap #two
3️⃣  KEYCAP: 3  #3 #keycap #three
4️⃣  KEYCAP: 4  #4 #four #keycap
5️⃣  KEYCAP: 5  #5 #five #keycap
6️⃣  KEYCAP: 6  #6 #keycap #six
7️⃣  KEYCAP: 7  #7 #keycap #seven
8️⃣  KEYCAP: 8  #8 #eight #keycap
9️⃣  KEYCAP: 9  #9 #keycap #nine
🔟  KEYCAP: 10  #keycap
🔠  INPUT LATIN UPPERCASE  #ABCD #input #latin #letters #uppercase
🔡  INPUT LATIN LOWERCASE  #abcd #input #latin #letters #lowercase
🔢  INPUT NUMBERS  #1234 #input #numbers
🔣  INPUT SYMBOLS  #% #& #input #symbols #♪ #〒
🔤  INPUT LATIN LETTERS  #abc #alphabet #input #latin #letters
🅰️  A BUTTON (BLOOD TYPE)  #blood #button #type
🆎  AB BUTTON (BLOOD TYPE)  #AB #blood #button #type
🅱️  B BUTTON (BLOOD TYPE)  #B #blood #button #type
🆑  CL BUTTON  #CL #button
🆒  COOL BUTTON  #COOL #button
🆓  FREE BUTTON  #FREE #button
ℹ️  INFORMATION  #I
🆔  ID BUTTON  #ID #button #identity
Ⓜ️  CIRCLED M  #M #circle #circled
🆕  NEW BUTTON  #NEW #button
🆖  NG BUTTON  #NG #button
🅾️  O BUTTON (BLOOD TYPE)  #O #blood #button #type
🆗  OK BUTTON  #OK #button #okay
🅿️  P BUTTON  #P #button #parking
🆘  SOS BUTTON  #SOS #button #help
🆙  UP! BUTTON  #UP #UP! #button #mark
🆚  VS BUTTON  #VS #button #versus
🈁  JAPANESE “HERE” BUTTON  #Japanese #button #here #katakana
🈂️  JAPANESE “SERVICE CHARGE” BUTTON  #Japanese #button #charge #katakana #service
🈷️  JAPANESE “MONTHLY AMOUNT” BUTTON  #Japanese #amount #button #ideograph #monthly
🈶  JAPANESE “NOT FREE OF CHARGE” BUTTON  #Japanese #button #charge #free #ideograph #not
🈯  JAPANESE “RESERVED” BUTTON  #Japanese #button #ideograph #reserved
🉐  JAPANESE “BARGAIN” BUTTON  #Japanese #bargain #button #ideograph
🈹  JAPANESE “DISCOUNT” BUTTON  #Japanese #button #discount #ideograph
🈚  JAPANESE “FREE OF CHARGE” BUTTON  #Japanese #button #charge #free #ideograph
🈲  JAPANESE “PROHIBITED” BUTTON  #Japanese #button #ideograph #prohibited
🉑  JAPANESE “ACCEPTABLE” BUTTON  #Japanese #acceptable #button #ideograph
🈸  JAPANESE “APPLICATION” BUTTON  #Japanese #application #button #ideograph
🈴  JAPANESE “PASSING GRADE” BUTTON  #Japanese #button #grade #ideograph #passing
🈳  JAPANESE “VACANCY” BUTTON  #Japanese #button #ideograph #vacancy
㊗️  JAPANESE “CONGRATULATIONS” BUTTON  #Japanese #button #congratulations #ideograph
㊙️  JAPANESE “SECRET” BUTTON  #Japanese #button #ideograph #secret
🈺  JAPANESE “OPEN FOR BUSINESS” BUTTON  #Japanese #business #button #ideograph #open
🈵  JAPANESE “NO VACANCY” BUTTON  #Japanese #button #ideograph #no #vacancy
🔴  RED CIRCLE  #circle #geometric #red
🟠  ORANGE CIRCLE  #circle #orange
🟡  YELLOW CIRCLE  #circle #yellow
🟢  GREEN CIRCLE  #circle #green
🔵  BLUE CIRCLE  #blue #circle #geometric
🟣  PURPLE CIRCLE  #circle #purple
🟤  BROWN CIRCLE  #brown #circle
⚫  BLACK CIRCLE  #black #circle #geometric
⚪  WHITE CIRCLE  #circle #geometric #white
🟥  RED SQUARE  #card #penalty #red #square
🟧  ORANGE SQUARE  #orange #square
🟨  YELLOW SQUARE  #card #penalty #square #yellow
🟩  GREEN SQUARE  #green #square
🟦  BLUE SQUARE  #blue #square
🟪  PURPLE SQUARE  #purple #square
🟫  BROWN SQUARE  #brown #square
⬛  BLACK LARGE SQUARE  #black #geometric #large #square
⬜  WHITE LARGE SQUARE  #geometric #large #square #white
◼️  BLACK MEDIUM SQUARE  #black #geometric #medium #square
◻️  WHITE MEDIUM SQUARE  #geometric #medium #square #white
◾  BLACK MEDIUM-SMALL SQUARE  #black #geometric #medium-small #square
◽  WHITE MEDIUM-SMALL SQUARE  #geometric #medium-small #square #white
▪️  BLACK SMALL SQUARE  #black #geometric #small #square
▫️  WHITE SMALL SQUARE  #geometric #small #square #white
🔶  LARGE ORANGE DIAMOND  #diamond #geometric #large #orange
🔷  LARGE BLUE DIAMOND  #blue #diamond #geometric #large
🔸  SMALL ORANGE DIAMOND  #diamond #geometric #orange #small
🔹  SMALL BLUE DIAMOND  #blue #diamond #geometric #small
🔺  RED TRIANGLE POINTED UP  #geometric #pointed #red #triangle #up
🔻  RED TRIANGLE POINTED DOWN  #down #geometric #pointed #red #triangle
💠  DIAMOND WITH A DOT  #comic #diamond #dot #geometric
🔘  RADIO BUTTON  #button #geometric #radio
🔳  WHITE SQUARE BUTTON  #button #geometric #outlined #square #white
🔲  BLACK SQUARE BUTTON  #black #button #geometric #square
🏁  CHEQUERED FLAG  #checkered #chequered #finish #flag #flags #game #race #racing #sport #win
🚩  TRIANGULAR FLAG  #construction #flag #golf #post #triangular
🎌  CROSSED FLAGS  #Japanese #celebration #cross #crossed #flags
🏴  BLACK FLAG  #black #flag #waving
🏳️  WHITE FLAG  #flag #waving #white
🏳️‍🌈  RAINBOW FLAG  #bisexual #flag #gay #genderqueer #glbt #glbtq #lesbian #lgbt #lgbtq #lgbtqia #pride #queer #rainbow #trans #transgender
🏳️‍⚧️  TRANSGENDER FLAG  #blue #flag #light #pink #transgender #white
🏴‍☠️  PIRATE FLAG  #Jolly #Roger #flag #pirate #plunder #treasure
🇦🇨  FLAG: ASCENSION ISLAND  #AC #flag
🇦🇩  FLAG: ANDORRA  #AD #flag
🇦🇪  FLAG: UNITED ARAB EMIRATES  #AE #flag
🇦🇫  FLAG: AFGHANISTAN  #AF #flag
🇦🇬  FLAG: ANTIGUA & BARBUDA  #AG #flag
🇦🇮  FLAG: ANGUILLA  #AI #flag
🇦🇱  FLAG: ALBANIA  #AL #flag
🇦🇲  FLAG: ARMENIA  #AM #flag
🇦🇴  FLAG: ANGOLA  #AO #flag
🇦🇶  FLAG: ANTARCTICA  #AQ #flag
🇦🇷  FLAG: ARGENTINA  #AR #flag
🇦🇸  FLAG: AMERICAN SAMOA  #AS #flag
🇦🇹  FLAG: AUSTRIA  #AT #flag
🇦🇺  FLAG: AUSTRALIA  #AU #flag
🇦🇼  FLAG: ARUBA  #AW #flag
🇦🇽  FLAG: ÅLAND ISLANDS  #AX #flag
🇦🇿  FLAG: AZERBAIJAN  #AZ #flag
🇧🇦  FLAG: BOSNIA & HERZEGOVINA  #BA #flag
🇧🇧  FLAG: BARBADOS  #BB #flag
🇧🇩  FLAG: BANGLADESH  #BD #flag
🇧🇪  FLAG: BELGIUM  #BE #flag
🇧🇫  FLAG: BURKINA FASO  #BF #flag
🇧🇬  FLAG: BULGARIA  #BG #flag
🇧🇭  FLAG: BAHRAIN  #BH #flag
🇧🇮  FLAG: BURUNDI  #BI #flag
🇧🇯  FLAG: BENIN  #BJ #flag
🇧🇱  FLAG: ST. BARTHéLEMY  #BL #flag
🇧🇲  FLAG: BERMUDA  #BM #flag
🇧🇳  FLAG: BRUNEI  #BN #flag
🇧🇴  FLAG: BOLIVIA  #BO #flag
🇧🇶  FLAG: CARIBBEAN NETHERLANDS  #BQ #flag
🇧🇷  FLAG: BRAZIL  #BR #flag
🇧🇸  FLAG: BAHAMAS  #BS #flag
🇧🇹  FLAG: BHUTAN  #BT #flag
🇧🇻  FLAG: BOUVET ISLAND  #BV #flag
🇧🇼  FLAG: BOTSWANA  #BW #flag
🇧🇾  FLAG: BELARUS  #BY #flag
🇧🇿  FLAG: BELIZE  #BZ #flag
🇨🇦  FLAG: CANADA  #CA #flag
🇨🇨  FLAG: COCOS (KEELING) ISLANDS  #CC #flag
🇨🇩  FLAG: CONGO - KINSHASA  #CD #flag
🇨🇫  FLAG: CENTRAL AFRICAN REPUBLIC  #CF #flag
🇨🇬  FLAG: CONGO - BRAZZAVILLE  #CG #flag
🇨🇭  FLAG: SWITZERLAND  #CH #flag
🇨🇮  FLAG: CôTE D’IVOIRE  #CI #flag
🇨🇰  FLAG: COOK ISLANDS  #CK #flag
🇨🇱  FLAG: CHILE  #CL #flag
🇨🇲  FLAG: CAMEROON  #CM #flag
🇨🇳  FLAG: CHINA  #CN #flag
🇨🇴  FLAG: COLOMBIA  #CO #flag
🇨🇵  FLAG: CLIPPERTON ISLAND  #CP #flag
🇨🇶  FLAG: SARK  #CQ #flag
🇨🇷  FLAG: COSTA RICA  #CR #flag
🇨🇺  FLAG: CUBA  #CU #flag
🇨🇻  FLAG: CAPE VERDE  #CV #flag
🇨🇼  FLAG: CURAçAO  #CW #flag
🇨🇽  FLAG: CHRISTMAS ISLAND  #CX #flag
🇨🇾  FLAG: CYPRUS  #CY #flag
🇨🇿  FLAG: CZECHIA  #CZ #flag
🇩🇪  FLAG: GERMANY  #DE #flag
🇩🇬  FLAG: DIEGO GARCIA  #DG #flag
🇩🇯  FLAG: DJIBOUTI  #DJ #flag
🇩🇰  FLAG: DENMARK  #DK #flag
🇩🇲  FLAG: DOMINICA  #DM #flag
🇩🇴  FLAG: DOMINICAN REPUBLIC  #DO #flag
🇩🇿  FLAG: ALGERIA  #DZ #flag
🇪🇦  FLAG: CEUTA & MELILLA  #EA #flag
🇪🇨  FLAG: ECUADOR  #EC #flag
🇪🇪  FLAG: ESTONIA  #EE #flag
🇪🇬  FLAG: EGYPT  #EG #flag
🇪🇭  FLAG: WESTERN SAHARA  #EH #flag
🇪🇷  FLAG: ERITREA  #ER #flag
🇪🇸  FLAG: SPAIN  #ES #flag
🇪🇹  FLAG: ETHIOPIA  #ET #flag
🇪🇺  FLAG: EUROPEAN UNION  #EU #flag
🇫🇮  FLAG: FINLAND  #FI #flag
🇫🇯  FLAG: FIJI  #FJ #flag
🇫🇰  FLAG: FALKLAND ISLANDS  #FK #flag
🇫🇲  FLAG: MICRONESIA  #FM #flag
🇫🇴  FLAG: FAROE ISLANDS  #FO #flag
🇫🇷  FLAG: FRANCE  #FR #flag
🇬🇦  FLAG: GABON  #GA #flag
🇬🇧  FLAG: UNITED KINGDOM  #GB #flag
🇬🇩  FLAG: GRENADA  #GD #flag
🇬🇪  FLAG: GEORGIA  #GE #flag
🇬🇫  FLAG: FRENCH GUIANA  #GF #flag
🇬🇬  FLAG: GUERNSEY  #GG #flag
🇬🇭  FLAG: GHANA  #GH #flag
🇬🇮  FLAG: GIBRALTAR  #GI #flag
🇬🇱  FLAG: GREENLAND  #GL #flag
🇬🇲  FLAG: GAMBIA  #GM #flag
🇬🇳  FLAG: GUINEA  #GN #flag
🇬🇵  FLAG: GUADELOUPE  #GP #flag
🇬🇶  FLAG: EQUATORIAL GUINEA  #GQ #flag
🇬🇷  FLAG: GREECE  #GR #flag
🇬🇸  FLAG: SOUTH GEORGIA & SOUTH SANDWICH ISLANDS  #GS #flag
🇬🇹  FLAG: GUATEMALA  #GT #flag
🇬🇺  FLAG: GUAM  #GU #flag
🇬🇼  FLAG: GUINEA-BISSAU  #GW #flag
🇬🇾  FLAG: GUYANA  #GY #flag
🇭🇰  FLAG: HONG KONG SAR CHINA  #HK #flag
🇭🇲  FLAG: HEARD ISLAND & MCDONALD ISLANDS  #HM #flag
🇭🇳  FLAG: HONDURAS  #HN #flag
🇭🇷  FLAG: CROATIA  #HR #flag
🇭🇹  FLAG: HAITI  #HT #flag
🇭🇺  FLAG: HUNGARY  #HU #flag
🇮🇨  FLAG: CANARY ISLANDS  #IC #flag
🇮🇩  FLAG: INDONESIA  #ID #flag
🇮🇪  FLAG: IRELAND  #IE #flag
🇮🇱  FLAG: ISRAEL  #IL #flag
🇮🇲  FLAG: ISLE OF MAN  #IM #flag
🇮🇳  FLAG: INDIA  #IN #flag
🇮🇴  FLAG: BRITISH INDIAN OCEAN TERRITORY  #IO #flag
🇮🇶  FLAG: IRAQ  #IQ #flag
🇮🇷  FLAG: IRAN  #IR #flag
🇮🇸  FLAG: ICELAND  #IS #flag
🇮🇹  FLAG: ITALY  #IT #flag
🇯🇪  FLAG: JERSEY  #JE #flag
🇯🇲  FLAG: JAMAICA  #JM #flag
🇯🇴  FLAG: JORDAN  #JO #flag
🇯🇵  FLAG: JAPAN  #JP #flag
🇰🇪  FLAG: KENYA  #KE #flag
🇰🇬  FLAG: KYRGYZSTAN  #KG #flag
🇰🇭  FLAG: CAMBODIA  #KH #flag
🇰🇮  FLAG: KIRIBATI  #KI #flag
🇰🇲  FLAG: COMOROS  #KM #flag
🇰🇳  FLAG: ST. KITTS & NEVIS  #KN #flag
🇰🇵  FLAG: NORTH KOREA  #KP #flag
🇰🇷  FLAG: SOUTH KOREA  #KR #flag
🇰🇼  FLAG: KUWAIT  #KW #flag
🇰🇾  FLAG: CAYMAN ISLANDS  #KY #flag
🇰🇿  FLAG: KAZAKHSTAN  #KZ #flag
🇱🇦  FLAG: LAOS  #LA #flag
🇱🇧  FLAG: LEBANON  #LB #flag
🇱🇨  FLAG: ST. LUCIA  #LC #flag
🇱🇮  FLAG: LIECHTENSTEIN  #LI #flag
🇱🇰  FLAG: SRI LANKA  #LK #flag
🇱🇷  FLAG: LIBERIA  #LR #flag
🇱🇸  FLAG: LESOTHO  #LS #flag
🇱🇹  FLAG: LITHUANIA  #LT #flag
🇱🇺  FLAG: LUXEMBOURG  #LU #flag
🇱🇻  FLAG: LATVIA  #LV #flag
🇱🇾  FLAG: LIBYA  #LY #flag
🇲🇦  FLAG: MOROCCO  #MA #flag
🇲🇨  FLAG: MONACO  #MC #flag
🇲🇩  FLAG: MOLDOVA  #MD #flag
🇲🇪  FLAG: MONTENEGRO  #ME #flag
🇲🇫  FLAG: ST. MARTIN  #MF #flag
🇲🇬  FLAG: MADAGASCAR  #MG #flag
🇲🇭  FLAG: MARSHALL ISLANDS  #MH #flag
🇲🇰  FLAG: NORTH MACEDONIA  #MK #flag
🇲🇱  FLAG: MALI  #ML #flag
🇲🇲  FLAG: MYANMAR (BURMA)  #MM #flag
🇲🇳  FLAG: MONGOLIA  #MN #flag
🇲🇴  FLAG: MACAO SAR CHINA  #MO #flag
🇲🇵  FLAG: NORTHERN MARIANA ISLANDS  #MP #flag
🇲🇶  FLAG: MARTINIQUE  #MQ #flag
🇲🇷  FLAG: MAURITANIA  #MR #flag
🇲🇸  FLAG: MONTSERRAT  #MS #flag
🇲🇹  FLAG: MALTA  #MT #flag
🇲🇺  FLAG: MAURITIUS  #MU #flag
🇲🇻  FLAG: MALDIVES  #MV #flag
🇲🇼  FLAG: MALAWI  #MW #flag
🇲🇽  FLAG: MEXICO  #MX #flag
🇲🇾  FLAG: MALAYSIA  #MY #flag
🇲🇿  FLAG: MOZAMBIQUE  #MZ #flag
🇳🇦  FLAG: NAMIBIA  #NA #flag
🇳🇨  FLAG: NEW CALEDONIA  #NC #flag
🇳🇪  FLAG: NIGER  #NE #flag
🇳🇫  FLAG: NORFOLK ISLAND  #NF #flag
🇳🇬  FLAG: NIGERIA  #NG #flag
🇳🇮  FLAG: NICARAGUA  #NI #flag
🇳🇱  FLAG: NETHERLANDS  #NL #flag
🇳🇴  FLAG: NORWAY  #NO #flag
🇳🇵  FLAG: NEPAL  #NP #flag
🇳🇷  FLAG: NAURU  #NR #flag
🇳🇺  FLAG: NIUE  #NU #flag
🇳🇿  FLAG: NEW ZEALAND  #NZ #flag
🇴🇲  FLAG: OMAN  #OM #flag
🇵🇦  FLAG: PANAMA  #PA #flag
🇵🇪  FLAG: PERU  #PE #flag
🇵🇫  FLAG: FRENCH POLYNESIA  #PF #flag
🇵🇬  FLAG: PAPUA NEW GUINEA  #PG #flag
🇵🇭  FLAG: PHILIPPINES  #PH #flag
🇵🇰  FLAG: PAKISTAN  #PK #flag
🇵🇱  FLAG: POLAND  #PL #flag
🇵🇲  FLAG: ST. PIERRE & MIQUELON  #PM #flag
🇵🇳  FLAG: PITCAIRN ISLANDS  #PN #flag
🇵🇷  FLAG: PUERTO RICO  #PR #flag
🇵🇸  FLAG: PALESTINIAN TERRITORIES  #PS #flag
🇵🇹  FLAG: PORTUGAL  #PT #flag
🇵🇼  FLAG: PALAU  #PW #flag
🇵🇾  FLAG: PARAGUAY  #PY #flag
🇶🇦  FLAG: QATAR  #QA #flag
🇷🇪  FLAG: RéUNION  #RE #flag
🇷🇴  FLAG: ROMANIA  #RO #flag
🇷🇸  FLAG: SERBIA  #RS #flag
🇷🇺  FLAG: RUSSIA  #RU #flag
🇷🇼  FLAG: RWANDA  #RW #flag
🇸🇦  FLAG: SAUDI ARABIA  #SA #flag
🇸🇧  FLAG: SOLOMON ISLANDS  #SB #flag
🇸🇨  FLAG: SEYCHELLES  #SC #flag
🇸🇩  FLAG: SUDAN  #SD #flag
🇸🇪  FLAG: SWEDEN  #SE #flag
🇸🇬  FLAG: SINGAPORE  #SG #flag
🇸🇭  FLAG: ST. HELENA, ASCENSION & TRISTAN DA CUNHA  #SH #flag
🇸🇮  FLAG: SLOVENIA  #SI #flag
🇸🇯  FLAG: SVALBARD & JAN MAYEN  #SJ #flag
🇸🇰  FLAG: SLOVAKIA  #SK #flag
🇸🇱  FLAG: SIERRA LEONE  #SL #flag
🇸🇲  FLAG: SAN MARINO  #SM #flag
🇸🇳  FLAG: SENEGAL  #SN #flag
🇸🇴  FLAG: SOMALIA  #SO #flag
🇸🇷  FLAG: SURINAME  #SR #flag
🇸🇸  FLAG: SOUTH SUDAN  #SS #flag
🇸🇹  FLAG: SãO TOMé & PRíNCIPE  #ST #flag
🇸🇻  FLAG: EL SALVADOR  #SV #flag
🇸🇽  FLAG: SINT MAARTEN  #SX #flag
🇸🇾  FLAG: SYRIA  #SY #flag
🇸🇿  FLAG: ESWATINI  #SZ #flag
🇹🇦  FLAG: TRISTAN DA CUNHA  #TA #flag
🇹🇨  FLAG: TURKS & CAICOS ISLANDS  #TC #flag
🇹🇩  FLAG: CHAD  #TD #flag
🇹🇫  FLAG: FRENCH SOUTHERN AND ANTARCTIC LANDS  #TF #flag
🇹🇬  FLAG: TOGO  #TG #flag
🇹🇭  FLAG: THAILAND  #TH #flag
🇹🇯  FLAG: TAJIKISTAN  #TJ #flag
🇹🇰  FLAG: TOKELAU  #TK #flag
🇹🇱  FLAG: TIMOR-LESTE  #TL #flag
🇹🇲  FLAG: TURKMENISTAN  #TM #flag
🇹🇳  FLAG: TUNISIA  #TN #flag
🇹🇴  FLAG: TONGA  #TO #flag
🇹🇷  FLAG: TüRKIYE  #TR #flag
🇹🇹  FLAG: TRINIDAD & TOBAGO  #TT #flag
🇹🇻  FLAG: TUVALU  #TV #flag
🇹🇼  FLAG: TAIWAN  #TW #flag
🇹🇿  FLAG: TANZANIA  #TZ #flag
🇺🇦  FLAG: UKRAINE  #UA #flag
🇺🇬  FLAG: UGANDA  #UG #flag
🇺🇲  FLAG: U.S. OUTLYING ISLANDS  #UM #flag
🇺🇳  FLAG: UNITED NATIONS  #UN #flag
🇺🇸  FLAG: UNITED STATES  #US #flag
🇺🇾  FLAG: URUGUAY  #UY #flag
🇺🇿  FLAG: UZBEKISTAN  #UZ #flag
🇻🇦  FLAG: VATICAN CITY  #VA #flag
🇻🇨  FLAG: ST. VINCENT & GRENADINES  #VC #flag
🇻🇪  FLAG: VENEZUELA  #VE #flag
🇻🇬  FLAG: BRITISH VIRGIN ISLANDS  #VG #flag
🇻🇮  FLAG: U.S. VIRGIN ISLANDS  #VI #flag
🇻🇳  FLAG: VIETNAM  #VN #flag
🇻🇺  FLAG: VANUATU  #VU #flag
🇼🇫  FLAG: WALLIS & FUTUNA  #WF #flag
🇼🇸  FLAG: SAMOA  #WS #flag
🇽🇰  FLAG: KOSOVO  #XK #flag
🇾🇪  FLAG: YEMEN  #YE #flag
🇾🇹  FLAG: MAYOTTE  #YT #flag
🇿🇦  FLAG: SOUTH AFRICA  #ZA #flag
🇿🇲  FLAG: ZAMBIA  #ZM #flag
🇿🇼  FLAG: ZIMBABWE  #ZW #flag
🏴󠁧󠁢󠁥󠁮󠁧󠁿  FLAG: ENGLAND  #flag #gbeng
🏴󠁧󠁢󠁳󠁣󠁴󠁿  FLAG: SCOTLAND  #flag #gbsct
🏴󠁧󠁢󠁷󠁬󠁳󠁿  FLAG: WALES  #flag #gbwls
