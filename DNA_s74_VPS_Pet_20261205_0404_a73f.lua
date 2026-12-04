-- DNA s74 VPS TEST: trace existing Common-Epic PetFishing path, no new listener.
-- Root cause of missing pet scores is NOT yet established; this is an instrumented candidate.
-- Keeps s73 rarity catalog, native Big/Shiny, timing policies and VPS queue namespace.
-- High rarity obtained route unchanged. No historical replay. Stop the old sender before loading.
-- Original base notes follow:
-- DNA s73 VPS CANDIDATE for https://dna-panda.duckdns.org ONLY.
-- Prepared after VPS staging passed. LIVE HTTPS ingest has NOT been tested.
-- DO NOT EXECUTE/SEND until the VPS server rollout is confirmed.
-- Separate VPS settings/outbox/archive namespace. Never imports or replays local/old jobs.
-- Native Big reader and archive button are retained from the local s73 base.
-- Previous local-build notes below describe its provenance, not endpoint permissions.
-- New button/confirmation has NOT been runtime-tested. Native Big reader unchanged from proven s73.
-- Use with connection+send OFF; verifies archive copies; pending retained; no replay/deletion.
-- DNA s73 LOCAL TEST CANDIDATE: native game-name Big for remote Common-Epic.
-- Not runtime-tested. Keep s72 as fallback. No production/VPS changes.
-- Scope: same existing remote events and metadata, native GetItemName(record,catalog).
-- Legendary-Forgotten obtained-text route is unchanged; explicit Big/Shiny prefixes retained.
-- No inventory lookup/matching, replay, guessed weight formula, historical scoring changes.
-- s72 archive and delivery safeguards retained. Missing/ambiguous catalog => Big unknown.
-- Never run two sending loggers. Unsaved memory in an old instance cannot be recovered here.
local FISH_RARITY = {}

-- Catalog exported 29 Nov 2026; Panther Eel explicitly overridden to Secret.
local FISH_GROUPS = {
    Common = [[
arcade tuna
ash basslet
asteroid fish
azure damsel
beanie leedsicheye
blueface sunfish
blushfin
boa angelfish
boar fish
boned arrowhead fish
brinehead fish
cactus fish
candy corn fish
charged isopod
cindersail
classic bass
classic goldfish
clownfish
coconut dotty
cold blue vinny
conspi angelfish
copperbite
coral
corazon damsel
cosmic seastar
cozy carp
cracked egg fish
crescentfin
crimsonfin goby
crowned hadal coffinfish
crystal rockfish
dead fish
desert tailfish
dusty falunder fish
easter leaf fish
easter swimmer
electric eel
elegant eel
elf guppy
emerald herring
fade tang
festive goby
floaty damsel
frostspine hake
frozen tang
galactic moonfish
gingerbread tang
gold bass
goofy santa fish
herring fish
hoola hoop bass
icecap runner
icey pufferfish
icy fish
jennifer dottyback
lava salmon
lava sharpshead
leaf fin
lettuce
magma tail fish
masked angelfish
minnow miner
mistletoe damsel
mossy vampire fish
mummified minnow
nebble fish
neon tang
new years clownfish
new years goby
night glider fish
nighthorn
nimbus guppy
obsidian prawn
old boot
orangy goby
pastel egg pufferfish
pastel rainbow sardine
patriot tang
peach bubbler
peach clownfish
pendulum ray
pixel puffer
pumpkin guppy
purp blisfish
pygmy goby
red velvet guppy
reef bluefish
reef chromis
reindeer fish
reindeer guppy
runic wispeye
sail tang
santa guppy
silver skydart
skeleton fish
skunk tilefish
slipstream fish
sona fin fish
specked butterfly
spectral chimera
spooky peafish
sprinkle fish
sprinkle wrinkfish
starback angler
starback tang
strawberry dotty
striped beakfish
stripped straw hat fish
sunband fish
sunny beakfish
sunset shrimp
temple parrotfish
tiny retro moonfish
tomato
tortilla
trench gulpe
turbo catfish
unknown fish
vintage blue tang
violet divafish
volcanic basslet
watanabei angelfish
waveback fish
white tang
yellowstate angelfish
zapfish
zoster butterfly
    ]],
    Uncommon = [[
abracagoldfish
abyshorn fish
abyssal whisker
abyssjaw
ancient arapaima
angry rocky
arowana
asteroid
azure reef crab
baby shrimp
banded butterfly
bandit angelfish
beach ball
birthday betta
blackcap basslet
bleekers damsel
blockmine fish
blue-banded goby
bluefin eel
bluehood nautilus
blumato clownfish
blushwave
boltback fish
boltfin coelacanth
bowtie blobby
brassfin minnow
buildersclub fish
bytebug
cactus dorey
cactus pufferfish
candy butterfly
candy corn eel
candy sunfish
cantelope puffer
carrot fish
chill santa fish
christmas wreath fish
classic dorhey tang
clay reef fish
coal tang
coinchomp
conch shell
copperback shrimp
copperband butterfly
cosmic tailfish
crater fish
crown
curious garfish
cypress ratua
dark eel
dead scary clownfish
dewdrop tetra
doober fish
drippy tucanare
duckling fish
easter bunny fish
eerie fish
everblaze
festive salmon
fire goby
flame angelfish
flat fish
flying cavern fish
flying fish
foxtrot koanfish
frostfin
frozen clownfish
gar fish
ghost spiralfish
ghost whitefin
gingerbread clownfish
gingerbread fish
gingerbread starfish
glacierfin snapper
glass lancetfish
glitter bunnyfish
gold
golden butterfly fish
green gillfish
gummy fish
happy sunfish
hibiscus chromis
holiday guppy plushie
jewel tang
jingle bells fish
ketupat fish
lady luminelle
lava butterfly
lava sharptooth
lava tailfish
lifeguard longfish
lion fish
longspine dory
loving tang
magma goby
metal
mistle toe fish
mistle toe seahorse
molten parrotfish
moonfish
necro slime
nightfang
northfin helper
orange basslet
ornament fish
painted egg fish
peach tailfish
peach tuna
pilot fish
pink crystal eel
pink smith damsel
prismari
prismatic cucumber
pumpkin butterfly fish
pumpkin phantom
purple razorback
racoon butterfly fish
rainy dumbo
rattlefin
red goatfish
red snapper
reef minnow
retro crab
retro slitherfish
riftfin
rippleveil
rockfish
sail fish
sailor's bluefish
salmon
sand eel
scary clownfish
scissortail dartfish
scorebite piranha
sea shell
sea urchin
seahorse fish
shrimp goby
silver tuna
slurpfish chromis
smarty mcfish
snowflake puffer fish
sophisticated angler
spotted lantern fish
spyderware
starback catfish
stonebelly fish
stormy dumbo
sunfin spinefish
sunstripe reef fish
supply barrel
surfboard cardinal
swordfish
tempest stonefish
thinkler fish
tricolore butterfly
tumbleweed eel
turqoi backfin
vintage damsel
viperfish
void eel
wahoo
water snake
whispering beta
white clownfish
wing parrotfish
winter sweater redfin
witch fish
yello damselfish
yellow spinefin
zapfin fish
zebra snakehead
    ]],
    Rare = [[
alienhead squid
amethyst snapper
ancient crawler
antique cup
antique watch
ashen seahorse
aurora grouper
aurora starfish
baby pumpkin shark
ballina angelfish
barracuda fish
berry batterfish
bloopet
bone
boney eel
builderman guppy
burlap bass
cabana-cuda
catfish
charmed tang
chocolate fish
christmas light carp
christmastree longnose
cinderplate coelacanth
classic dumbo
classic glass octopus
classic piranha
cloudsdriller
cloudy clown fish
comet stone
coney fish
cosmic bass
cow moonfish
crimson piranha
crystal oni fish
cute octopus
dark tentacle
darwin clownfish
dawnblaze koi
deep sea diving helmet
deep sea eel
desert snail
dusty horseshoe crab
easter duckling
easter flower fish
emberfin pike
energyore garp
finny present
flowery fish
flying hearts
football
forever forehead
freshwater piranha
frog
frostwhisker
gamepad clownfish
ghostlight oarfish
gilded giant isopod
gingerbread fish plushie
glacial fangtooth
glowstone seaslug
golden drill fish
grumpy angler
guest guppy
guest pufferfish
gumball whale
holiday turtle plushie
horseshoe crab
icefang angler
icy depths koi
jellyfin
jellyfish
jinglefin
jolly crab
kau cardinal
ketupat slug
king mackerel
king swirl pufferfish
korean angelfish
liar nose fish
lightning grouper
luminous thornyhead
lunar crescent fish
magma eel
magma smeltfish
magma tuna
maze angelfish
melting minnow
moonribbon
mossy fishlet
orange octopus
parachute betta
parrot blopfish
parrot fish
pastel guppie
patchwork guppy
pearl
peppermint fish
phantail betta
pirate blue lobster
pizza slice
power jelly
pumpkin hermit crab
radiant catfish
radioactive longfish
red urchin
retro viper angler
rockform cardinal
rubber ducky
runic grouper
saturnpuff
scaly parrot fish
scarrock mudfish
sea anemone
sheepshead fish
snappy tooth fish
solpuff
sparkly eel
spine eel
spotted grouper
starfish
steelfin marlin
strawberry fish
striped retro fish
sunglass snapper
swirl crab cake
toothy fish
tourist tang
traffic cone fish
tree frog
tropical doober fish
tumbleweed
turboclub manfish
vineback pike
violet frog
viperangler fish
volsail tang
willowray
witch koi fish
zebra striped fish
    ]],
    Epic = [[
alien dumbo
alien guppy
angelic highschool walrus
angler fish
angrylion fish
astra damsel
aurora narwhal
banditfish
basalt ghost shark
blobby shieldfish
block fish
blocky octopus
bloodlight anglerfish
blue lobster
blue moonfish
bodyswap jellyfish
brighteyes guppy
bumblebee grouper
cabana carp
cactus piranha
cactus turtle
cake turtle
candycane lobster
carrot eel
cavern toad
chocolate bunny fish
chrome tuna
classic angler
classy snowfish
clawfetti crab
cloudswimmer
copperscale seahorse
cosmic jellyfish
cow clownfish
cozy narwhal plushie
cracked egg jellyfish
crimson octopus
crimson stream eel
crystal pufferfish
crystalized crab
cupid octopus
cutlass runner
cutsie fish
dead spooky koi fish
deepblue lion fish
deepsea dweller
deepsea piranha
desert frog
disco party puffer
dogfish
domino damsel
dorhey tang
drip walrus
duskleaf puffer
easter eel
emberback spider crab
enchant stone
enchanted angelfish
enchanted turtle
expensive chain
fangtooth
festive pufferfish
firecoal damsel
flashfin swordfish
frankenpuffer
friendly lobster
fulgur naso
gamefin marlin
gilded bonepiercer
gingerbread crab
gingerbread ray
glacier bass
glowcap hermit
glowspore toad
golden bonefish
goldmask tetra
goliath tiger
greenbee grouper
helios wrasse
holiday angler plushie
home run starfish
hyper eel
infernal claw
iron domefin
jester pufferfish
ketupat tailfish
king frog
lava lamp jelly
lavafin tuna
lobster
longboard boxfish
longnose butterfly
loungehorn cowfish
lovtopus
magic tang
magma pufferfish
magmajaw
maroon butterfly
midnight whiskerfish
monk fish
moonlit beakfish
moorish idol
narwhal
new years grouper
new years jellyfish
new years pufferfish
nightshade fangtooth
octovisor
offshore herald
orange striped squid
outrageous celebrity fish
panther grouper
peppermint spike
petalfish
phosphor jellyfish
pink dolphin
pirate dreadfin
pirate starfish
pocyfied tetra
poolside nautilus
princess pufferfish
pufferfish
pumpkin angler fish
purple retro squid
rainy koi
red fedora fish
retro burger fish
ripplefin
sapphyra
scorehorse
scoria stone crab
seaweed pufferfish
shedletsky guppy
sheriff badge
skeleton angler fish
spear guardian
spooky koi fish
starjam tang
starlight crab
starlight scampi
strawberry pufferfish
studded dolphin
sundial tuna
sushi cardinal
thunder clam
toadstool puffer
toxic jellyfish
toxic needlefish
toxic prospector
unicorn tang
valentine eel
valentine pearl fish
vampire squid
voidlight deepfish
wild west crab
wintermaw wolfeel
wraithfin abyssal
yellowfin tuna
    ]],
    Legendary = [[
pyrafruit relic
embercrux
midnight star squid
evolved enchant stone
abyssal maw angler
alligator snapper
ancient pufferfish
aquaceratops
aurora butterfly fish
aurora manatee
azul crab
axolotl
baby fiery shark
balloon shrimp
bandit octopus
biolumiscent octopus
bitbreaker
black tide shrimp
blackhole sea dragon
blossom jelly
blue sea dragon
blue shell crab
blueflame ray
brassmaw diver
brimstone catfish
bucket fish
business crab
captain pufferfish
carrotfish
chainfin chomper
charon's chum
cherry spearfish
christmas penguin
cloudy seal
comet toad
compass carp
constellation kittyfish
cosmic seahorse
count inkula
cousin tentacles
cowboy octopus
cryoclaw lobster
crystal lancer
crystal octopus
crystal salamander
cursedroot lobster
cute dumbo
cyberay
deep sea crab
diamond ring
dotted stingray
dream jelly
drippy retro octopus
easter pufferfish
easter snail
exorbound
fish fossil
flarebait angler
flying manta
frost crab
frostbite bluefinn
frozen tundra
galactic pilotfish
geode drifter
geodeback sea turtle
ghastly crab
ghastly hermit crab
giftback turtle
gingerbread turtle
glacierback sea turtle
glasswing devil ray
gourdgriped crab
graveyard gator
gumball crawler
guttenfang
halo fish
hammerhead shark
heart octopus
heart walrus
hyperjelly
jellypad
ketupat lobster
kitefin fish
lake sturgeon
lined cardinal fish
loggerhead turtle
lumenray
lumilotl
lumina stinger
magma crab
magma piranha
magmaquill pufferfish
manoai statue fish
manta ray
matrix fish
midnight stars squid
neonite fish
new years axolotl
new years lobster
nine tailed fish
og snail
outlaw seahorse
pastel easter sawfish
pizza clownfish
polkadot party fish
primal axolotl
primal lobster
prismatic nudibranch
prismy seahorse
prison lionfish
pumpkin carved shark
pumpkin jellyfish
pumpkin stoneturtle
radiant dolphin
red rose
reindeer shark
retro crocodile
rocky scorpion
ruby
runic axolotl
runic lobster
s.w.a.t soldier fish
sacred guardian squid
sailor crab
saw fish
sheriff lobster
slender lobster
snorkel sturgeon
star snail
starbell angler
starbloom jelly
strawberry seahorse
strippled seahorse
studded jellyfish
sunbather manta ray
sunfang nautilus
sunfire carp
synodontis
teacup puffer
temple spokes tuna
teslacoil octopus
thresher shark
thundercrest ray
thunderhead cuttlefish
thunderstorm jelly
tidecrest dolphin
trav grupper
treasure crab
tree horse
twinkle star jelly
twinkleclaw
valentine lion fish
voltveil ray
walrus bride
walrus gentlemen
winged seahorse
wizard stingray
    ]],
    Mythic = [[
abyr squid
abyss seahorse
aetherhorn charger
ancient relic crocodile
ancient squid
armor catfish
astral kelpie
astronaut manatee
ax-0tl
baby maya fish
bashfin shark
bioluminescent manta ray
blob fish
bloodborn ravanger
bottlenose bonanza
boulder buddy
cactus spearfish
cavern dweller
cerulean lurker
choco shark
cindering reefback
circuit shark
classic ufo turtle
coral manta ray
cosmic blobfish
cosmic hammerhead shark
cow narwhale
crocodile
dark pumpkin appafish
dawnflare crab
deepsea flying fish
deepsea leech
dollfin belle
dr. plagueapus
easter blobfish
f-15h
festive dolphin
flatheaded whale shark
fossilized shark
frankenstein longsnapper
freakshow clownfish
frostborn cataclypse
frostbound oracle
frostbreaker whale
frostglass mako shark
frostglow globe jelly
frostshell turtle
frostveil ray
gingerbread shark
goblin shark
groveback hermit
guppyfish
hallowbloom hammerhead
hammerhead mummy
hawks turtle
heart dolphin
hermit crab
hybodus shark
icy swordfish
jammerhead shark
ketupat sea turtle
ketupat swordfish
king crab
komodo dragon
korblox shark
linked sword fish
loving shark
luminous fish
lunar koi
magma ptychodus
magma shark
magma swordfish
mammoth appafish
mediclaw
misty sword fish
moonstrider turtle
mr. bubbles
necromanta
new years seahorse
new years whale shark
nutcracker ray
opalshell snail
pailatee
parasitic mutant shark
phantom goblin shark
pinata crab
pinata squid
pirate sailfish
plasma serpent
plasma shark
postmaster koi
primordial octopus
prisoner fish
pumpkin ray
purranormal
pyroclast stonefish
rose bouquet
rose swordfish
runebound crocodile
runic abyssal shark
runic sea crustacean
runic squid
rustborne shark
sapphire octopus
sea crustacean
sharp one
sheriff sawfish
silly easter duck
solar koi
solarflare koi
solwyrm
spectral seamoth
spfin shark
sporeback sturgeon
starbloom manta
starlight manta ray
starry night shark
starry nights sawfish
steampunk diver
steamwork sawfish
stormbulb dolphin
stormcaller hammerhead
stormfrill axolotl
sunpiercer swordfish
taco fish
talon's blob fish
thunder manta ray
thunder squid
tombweeper
toytech angler
tralalero tralala
velastra
whaleware
    ]],
    Secret = [[
runic enchant stone
1x1x1x1 comet shark
1x1x1x1 shark
ancient lochness monster
ancient magma whale
ancient whale
ashen kingfish
astrelle
aurelion
blob shark
blocky lochness monster
bloodmoon whale
bone whale
bonemaw tyrant
broken heart nessie
caeruleum razerback
caustic maw
colossal shipwreck crab
coral reaper
coral whale
cosmic mutant shark
cryoshade glider
crystal crab
crystal goliath
cursed kraken
dark megalodon
dawnbringer betta
dead zombie shark
deepsea monster axolotl
depthseeker ray
disco frogalloon
eerie shark
elemental tempestray
elparty gran maja
elpirate gran maja
elretro gran maja
elshark gran maja
emerald winter whale
flame tyrant
frostborn shark
frostmoon whale
ghost shark
ghost worm fish
giant squid
gigabyte
glacial serpent
gladiator shark
great christmas whale
great whale
icebreaker whale
jellybeam
ketupat whale
king jelly
krampus shark
leviathan
lochness monster
love nessie
machodon
megalodon
midnight blue wildes shark
monster shark
moonwake ray
mosasaur shark
mr money bags
mutant runic koi
oathbreaker dragonfish
oathkeeper dragonfish
orca
panther eel
pelagon
phantom dead zombie shark
pirate megalodon
pressurized king crab
pyrocoil
queen crab
rainbow comet shark
riftborn arowana
robot kraken
scare
scorching veinmaw
shellshock x
skeleton narwhal
sky blue talon shark
soulveil koi
spiritborn axolotl
starglass guardian
starry night whale
steamforged whale
stormshell brute
strawberry choc megalodon
strawberry orca
sunken hadalith
sweettooth gourdling
talon serpent
thin armor shark
two-headed shark
velobyte
vineyard kraken
viridis lurker
wild serpent
winter frost shark
wintertusk mammofin
worm fish
zombie megalodon
zombie shark
    ]],
    Forgotten = [[
astralune
cenobyte.exe
cerulean dragon
crimson dreadtusk
crystalline behemoth
elemental hydra
everbloom
fluorivane
frostbite leviathan
iridesca
mawsoleum
overlord hydra
ragnarex
sea eater
seraphyrion
soulwake express
thunderzilla
trench warden
    ]],
}

local function trim(text)
    return text:match("^%s*(.-)%s*$")
end

local function normalize(text)
    return trim(text:lower():gsub("%s+", " "))
end

for rarity, names in pairs(FISH_GROUPS) do
    for name in names:gmatch("[^\r\n]+") do
        local key = normalize(name)
        if key ~= "" then
            FISH_RARITY[key] = rarity
        end
    end
end

local function classifyFish(name)
    return FISH_RARITY[normalize(name)] or "Unknown"
end
-- Preserve R10 filter state independently of the V33 catalog.
local RARITY_ORDER = {
    "Common", "Uncommon", "Rare", "Epic",
    "Legendary", "Mythic", "Secret", "Forgotten",
}
local selectedRarities = {}
for _, rarity in ipairs(RARITY_ORDER) do
    selectedRarities[rarity] = true
end
local MUTATIONS = {
    "8-Bit",
    "Abyssal",
    "Albino",
    "Arctic Frost",
    "Aurora",
    "Binary",
    "Birthday",
    "Bloodmoon",
    "Color Burn",
    "Corrupt",
    "Cosmic",
    "Crystalized",
    "Disco",
    "Duskbreaker",
    "Elemental",
    "Fairy Dust",
    "Festive",
    "Frozen",
    "Galaxy",
    "Gemstone",
    "Ghost",
    "Glitch",
    "Gold",
    "Golden",
    "Haunted",
    "Holographic",
    "Leviathan's Rage",
    "Lightning",
    "Midnight",
    "Moon Fragment",
    "Noob",
    "Radioactive",
    "Sandy",
    "Solar",
    "Stone",
}

table.sort(MUTATIONS, function(a, b)
    return #a > #b
end)

local function expandNumber(text)
    local number, suffix = text:match("^([%d%.]+)([KkMmBb]?)$")
    number = tonumber(number)

    if not number then
        return nil
    end

    local multipliers = {
        K = 1000,
        M = 1000000,
        B = 1000000000,
    }

    return number * (multipliers[suffix:upper()] or 1)
end

local function parseCatch(message)
    local plain = message:gsub("<[^>]+>", "")

    local playerName, details, weight, rarity = plain:match(
        "^%s*(.-)%s+obtained%s+(.+)%s+%(([^()]+)%)"
        .. "%s+with%s+a%s+1%s+in%s+([%d%.]+[KkMmBb]?)"
    )

    -- Format item tanpa berat.
    if not playerName then
        playerName, details, rarity = plain:match(
            "^%s*(.-)%s+obtained%s+(.+)%s+with%s+a%s+1%s+in%s+([%d%.]+[KkMmBb]?)"
        )
    end

    if not playerName then
        return nil
    end

    playerName = trim(playerName)
    details = trim(details)

    if details:sub(1, 3):lower() == "an " then
        details = trim(details:sub(4))
    elseif details:sub(1, 2):lower() == "a " then
        details = trim(details:sub(3))
    end

    local mutation
    local big = false
    local shiny = false

    while details ~= "" do
        local lowered = details:lower()
        local matched = false

        if lowered:sub(1, 4) == "big " then
            big = true
            details = trim(details:sub(5))
            matched = true

        elseif lowered:sub(1, 6) == "shiny " then
            shiny = true
            details = trim(details:sub(7))
            matched = true

        else
            -- Pertahankan nama ikan asli yang sudah dikenal.
            if classifyFish(details) ~= "Unknown" then
                break
            end

            for _, name in ipairs(MUTATIONS) do
                local prefix = name:lower() .. " "

                if lowered:sub(1, #prefix) == prefix then
                    mutation = name
                    details = trim(details:sub(#prefix + 1))
                    matched = true
                    break
                end
            end
        end

        if not matched then
            break
        end
    end

    if details == "" then
        return nil
    end

    local weightNumber = weight and trim(weight):match(
        "^([%d%.]+[KkMmBb]?)%s*[Kk][Gg]$"
    )

    return {
        player_name = playerName,
        fish_name = details,
        mutation = mutation,
        big = big,
        shiny = shiny,
        weight_raw = weight,
        weight_kg = weightNumber and expandNumber(weightNumber),
        rarity_raw = "1 in " .. rarity,
        rarity_denominator = expandNumber(rarity),
        raw_message = plain,
    }
end

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local TextChatService = game:GetService("TextChatService")

local player = Players.LocalPlayer
if not player then
    error("[Fish Logger] Jalankan dari sisi pemain/client.")
end

local playerGui = player:WaitForChild("PlayerGui", 15)
if not playerGui then
    error("[Fish Logger] PlayerGui tidak tersedia.")
end

do
    local oldReport = playerGui:FindFirstChild("DNA_ReadOnly_Report")
    if oldReport then oldReport:Destroy() end
end

local oldGui = playerGui:FindFirstChild("FishCatchLoggerPanel")
if oldGui then
    oldGui:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "FishCatchLoggerPanel"
gui.ResetOnSpawn = false
gui.DisplayOrder = 100

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(340, 300)
frame.Position = UDim2.new(0.5, 0, 0.5, 0)
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -92, 0, 36)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 16
title.Font = Enum.Font.SourceSansBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Text = "DNA | Koneksi + Pengamatan"
title.Parent = frame

local body = Instance.new("ScrollingFrame")
body.Position = UDim2.fromOffset(8, 38)
body.Size = UDim2.new(1, -16, 1, -46)
body.BackgroundTransparency = 1
body.BorderSizePixel = 0
body.ScrollBarThickness = 5
body.ScrollingDirection = Enum.ScrollingDirection.Y
body.AutomaticCanvasSize = Enum.AutomaticSize.Y
body.CanvasSize = UDim2.new()
body.Parent = frame

local layout = Instance.new("UIListLayout")
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Padding = UDim.new(0, 8)
layout.Parent = body

local order = 0

local function ordered(item)
    order = order + 1
    item.LayoutOrder = order
    item.Parent = body
    return item
end

local function label(text)
    local item = Instance.new("TextLabel")
    item.Size = UDim2.new(1, -12, 0, 22)
    item.AutomaticSize = Enum.AutomaticSize.Y
    item.BackgroundTransparency = 1
    item.TextColor3 = Color3.fromRGB(235, 235, 240)
    item.Font = Enum.Font.SourceSans
    item.TextSize = 14
    item.TextWrapped = true
    item.TextXAlignment = Enum.TextXAlignment.Left
    item.TextYAlignment = Enum.TextYAlignment.Top
    item.Text = text
    return ordered(item)
end

label("webhook JSON: nama_pemain, nama_ikan, kelangkaan, mutasi, shiny, big")

-- VPS candidate: allow ONLY the merchant-confirmed HTTPS hostname.
local function dnaLocalURL(url) -- Legacy helper name; validation is VPS-only here.
    if type(url)~="string" then return false end
    return url:match("^https://dna%-panda%.duckdns%.org/api/hooks/%d+/[^/?#%s]+$") ~= nil
end
local urlBox = Instance.new("TextBox")
urlBox.Size = UDim2.new(1, -12, 0, 36)
urlBox.BackgroundColor3 = Color3.fromRGB(45, 49, 61)
urlBox.TextColor3 = Color3.new(1, 1, 1)
urlBox.TextSize = 14
urlBox.ClearTextOnFocus = false
urlBox.PlaceholderText = "https://dna-panda.duckdns.org/api/hooks/ID/TOKEN"
urlBox.Text = ""
urlBox.TextTruncate = Enum.TextTruncate.AtEnd
ordered(urlBox)

-- Separate VPS namespace. NEVER import/reroute local or older production pending jobs.
local saveFile = "dna_s73_vps_dna_panda_webhook_settings.json"
local autoSaveUrl = false
local persistenceReady = type(readfile) == "function"
    and type(writefile) == "function"

local saveButton = Instance.new("TextButton")
saveButton.Size = UDim2.new(1, -12, 0, 34)
saveButton.TextColor3 = Color3.new(1, 1, 1)
saveButton.TextSize = 14
ordered(saveButton)

local saveNotice = label(
    "Auto-save hanya menyimpan URL; koneksi dan kirim tetap OFF saat mulai."
)

local function refreshSaveButton()
    saveButton.Text = "Auto-save URL: "
        .. (autoSaveUrl and "ON" or "OFF")

    saveButton.BackgroundColor3 = autoSaveUrl
        and Color3.fromRGB(35, 112, 78)
        or Color3.fromRGB(130, 52, 52)
end

local function persistUrl()
    if not persistenceReady then
        return false
    end

    return pcall(function()
        writefile(saveFile, HttpService:JSONEncode({
            auto_save = autoSaveUrl,
            url = autoSaveUrl and trim(urlBox.Text) or "",
        }))
    end)
end

-- Muat URL hanya jika sebelumnya auto-save diaktifkan.
if persistenceReady then
    local ok, saved = pcall(function()
        return HttpService:JSONDecode(readfile(saveFile))
    end)

    if ok
        and type(saved) == "table"
        and saved.auto_save == true
        and type(saved.url) == "string" then

        autoSaveUrl = true
        urlBox.Text = saved.url
        saveNotice.Text = "URL lokal dimuat. Koneksi dan kirim tetap OFF."
    end
else
    saveNotice.Text =
        "Auto-save tidak tersedia: readfile/writefile tidak didukung."
end

refreshSaveButton()

saveButton.Activated:Connect(function()
    if not persistenceReady then
        saveNotice.Text =
            "Tidak bisa auto-save di lingkungan ini. URL hanya ada di memori sesi."
        return
    end

    if not autoSaveUrl then
        local url = trim(urlBox.Text)

        if not dnaLocalURL(url) then
            saveNotice.Text =
                "Isi URL webhook HTTPS dna-panda.duckdns.org sebelum mengaktifkan auto-save."
            return
        end
    end

    local previous = autoSaveUrl
    autoSaveUrl = not autoSaveUrl

    if not persistUrl() then
        autoSaveUrl = previous
        refreshSaveButton()
        saveNotice.Text =
            "Gagal menyimpan pengaturan. Status tidak diubah; file lama mungkin masih ada."
        return
    end

    refreshSaveButton()

    saveNotice.Text = autoSaveUrl
        and "ON: URL disimpan lokal sebagai teks biasa. Hindari perangkat bersama."
        or "OFF: URL dikosongkan dari file pengaturan; URL panel tetap untuk sesi ini."
end)

local saveVersion = 0

urlBox:GetPropertyChangedSignal("Text"):Connect(function()
    saveVersion = saveVersion + 1
    local version = saveVersion

    if not autoSaveUrl then
        return
    end

    task.delay(0.6, function()
        if version ~= saveVersion
            or not autoSaveUrl
            or not gui.Parent then
            return
        end

        local url = trim(urlBox.Text)

        if url == "" or dnaLocalURL(url) then
            if persistUrl() then
                saveNotice.Text =
                    "URL lokal diperbarui. Pengiriman tetap dikendalikan tombol kirim."
            else
                saveNotice.Text =
                    "Gagal memperbarui URL lokal; file mungkin masih berisi URL sebelumnya."
            end
        else
            saveNotice.Text =
                "URL belum valid; file lokal belum diperbarui."
        end
    end)
end)

local masterButton = Instance.new("TextButton")
masterButton.Size = UDim2.new(1, -12, 0, 36)
masterButton.BackgroundColor3 = Color3.fromRGB(130, 52, 52)
masterButton.TextColor3 = Color3.new(1, 1, 1)
masterButton.TextSize = 15
masterButton.Text = "Koneksi utama: OFF"
ordered(masterButton)

local actionRow = Instance.new("Frame")
actionRow.Size = UDim2.new(1, -12, 0, 34)
actionRow.BackgroundTransparency = 1
ordered(actionRow)

local function button(text, x, width)
    local item = Instance.new("TextButton")
    item.Position = UDim2.new(x, 0, 0, 0)
    item.Size = UDim2.new(width, -4, 1, 0)
    item.BackgroundColor3 = Color3.fromRGB(55, 92, 150)
    item.TextColor3 = Color3.new(1, 1, 1)
    item.TextSize = 14
    item.TextWrapped = true
    item.Text = text
    item.Parent = actionRow
    return item
end

local testButton = button("Tes webhook", 0, 0.5)
local toggleButton = button("kirim: off", 0.5, 0.5)
toggleButton.BackgroundColor3 = Color3.fromRGB(130, 52, 52)

local function updateSendButton(isOn)
    toggleButton.Text = isOn and "kirim: on" or "kirim: off"
    toggleButton.BackgroundColor3 = isOn
        and Color3.fromRGB(35, 112, 78)
        or Color3.fromRGB(130, 52, 52)
end

label("filter tangkapan dan webhook")

local filters = Instance.new("Frame")
filters.Size = UDim2.new(1, -12, 0, 146)
filters.BackgroundTransparency = 1
ordered(filters)

local grid = Instance.new("UIGridLayout")
grid.CellSize = UDim2.new(0.5, -4, 0, 32)
grid.CellPadding = UDim2.fromOffset(6, 6)
grid.SortOrder = Enum.SortOrder.LayoutOrder
grid.Parent = filters

for index, rarity in ipairs(RARITY_ORDER) do
    local key = rarity
    local displayName = key == "Legendary" and "legend" or key:lower()

    local filter = Instance.new("TextButton")
    filter.LayoutOrder = index
    filter.TextColor3 = Color3.new(1, 1, 1)
    filter.TextSize = 14
    filter.TextWrapped = true
    filter.Parent = filters

    local function refresh()
        filter.Text = displayName
            .. (selectedRarities[key] and " : on" or " : off")

        filter.BackgroundColor3 = selectedRarities[key]
            and Color3.fromRGB(35, 112, 78)
            or Color3.fromRGB(66, 66, 73)
    end

    filter.Activated:Connect(function()
        selectedRarities[key] = not selectedRarities[key]
        refresh()
    end)

    refresh()
end

label("Status dan tangkapan terakhir:")

local statusLabel = label("Panel siap; menunggu listener.")
local deliveryLabel = label("Webhook: belum ada pengiriman di sesi ini.")
local lastLabel = label("Belum ada tangkapan yang terbaca.")

label("Katalog R10: 8 rarity. Panther Eel = Secret. Filter awal semua ON; Unknown tetap diteruskan.")

local function setDeliveryStatus(text)
    if deliveryLabel.Parent then
        deliveryLabel.Text = "Webhook: " .. text
    end
end

local function setStatus(text)
    if statusLabel.Parent then
        statusLabel.Text = text
    end
end

local function resizePanel()
    local camera = workspace.CurrentCamera

    if camera then
        local size = camera.ViewportSize

        frame.Size = UDim2.fromOffset(
            math.min(340, math.max(180, size.X - 24)),
            math.min(300, math.max(130, size.Y - 48))
        )
    end
end

resizePanel()
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(resizePanel)

local enabled = false
local activeUrl = nil
local sending = false
local masterEnabled = false
local stoppedGeneration = 0
local disposed = false
local connection = nil
local connectionKey = "__FishCatchLoggerConnection"

local function readUrl()
    local url = trim(urlBox.Text)

    if not dnaLocalURL(url) then
        return nil, "Khusus VPS: https://dna-panda.duckdns.org/api/hooks/ID/TOKEN"
    end

    return url
end

local function transport()
    if disposed then return nil end
    local sender
    if type(request)=="function" then sender=request
    elseif type(http_request)=="function" then sender=http_request
    elseif type(syn)=="table" and type(syn.request)=="function" then sender=syn.request end
    if not sender then return nil end
    return function(options)
        if disposed then error("DNA_LOGGER_CLOSED") end
        return sender(options)
    end
end

-- Message identity, NOT fish/time proximity, is the deduplication key.
-- Hex encoding is lossless; never truncate IDs or merge similar catches.
local missingSourceIds = 0
local function sourceEventId(message)
    local ok, messageId = pcall(function() return message.MessageId end)
    if not ok or type(messageId) ~= "string" or messageId == "" then
        return nil
    end
    local serverId = game.JobId
    if type(serverId) ~= "string" or serverId == "" then return nil end
    local function hex(value)
        return (value:gsub(".", function(char)
            return string.format("%02x", string.byte(char))
        end))
    end
    if 12 + 2 * (#serverId + #messageId) > 200 then return nil end
    return "dna-msg-v1:" .. hex(serverId) .. ":" .. hex(messageId)
end

-- DNA DIAGNOSTIC 20261124 r1: local observations only, no webhook changes.
-- Per-run rotating files; retains up to 400 parsed catch observations.
local diagnosticRun = HttpService:GenerateGUID(false)
local diagnosticPrefix = "dna_diag_" .. diagnosticRun
local diagnosticRows = {}
local diagnosticSequence = 0
local diagnosticWarned = false
local diagnosticDirty = false
local function diagnosticValue(object, key)
    local ok, value = pcall(function() return object[key] end)
    if not ok or value == nil then return nil end
    return tostring(value):sub(1, 1500)
end
-- Customer trial: skip only the observed Global Alerts channel.
-- Unknown/unavailable channel names retain the original behavior.
local skippedGlobalAlerts = 0
local function isGlobalAlertsMessage(message)
    local ok, name = pcall(function()
        return message.TextChannel.Name
    end)
    return ok and name == "Global Alerts"
end
local function recordCatchDiagnostic(catch, message, tier)
    -- Diagnostic failures must never interrupt the existing scoring/delivery path.
    local ok, problem = pcall(function()
        local channel = nil
        local source = nil
        pcall(function() channel = message.TextChannel end)
        pcall(function() source = message.TextSource end)
        local timestamp = nil
        pcall(function() timestamp = message.Timestamp.UnixTimestampMillis end)
        diagnosticSequence = diagnosticSequence + 1
        local row = {
            sequence = diagnosticSequence,
            observed_utc_ms = catch._dna_capture and catch._dna_capture.observedUTC or DateTime.now().UnixTimestampMillis,
            message_utc_ms = timestamp,
            logger_run = diagnosticRun,
            observer_name = player.Name,
            observer_user_id = player.UserId,
            roblox_server = game.JobId,
            roblox_place_id = game.PlaceId,
            message_id = diagnosticValue(message, "MessageId"),
            event_id = sourceEventId(message),
            channel_name = diagnosticValue(channel, "Name"),
            source_user_id = diagnosticValue(source, "UserId"),
            raw_text = diagnosticValue(message, "Text"),
            plain_text = tostring(catch.raw_message or ""):sub(1, 1500),
            player_name = catch.player_name,
            fish = catch.fish_name,
            mutation = catch.mutation,
            big = catch.big,
            shiny = catch.shiny,
            weight_raw = catch.weight_raw,
            rarity_raw = catch.rarity_raw,
            classified_rarity = tier,
            logger_variant = "DNA_CUSTOMER_SKIP_GLOBAL_ALERTS_20261125_R1",
            channel_policy = "SKIP_GLOBAL_ALERTS",
            channel_allows = not isGlobalAlertsMessage(message),
            channel_block_reason = isGlobalAlertsMessage(message) and "GLOBAL_ALERTS_SKIPPED" or nil,
            filter_allows = tier == "Unknown" or selectedRarities[tier] == true,
            sending_enabled = enabled,
            destination_configured = activeUrl ~= nil,
        }
        table.insert(diagnosticRows, row)
        if #diagnosticRows > 400 then table.remove(diagnosticRows, 1) end
        diagnosticDirty = true -- No disk I/O in the capture callback.
    end)
    if not ok and not diagnosticWarned then
        diagnosticWarned = true
        warn("DNA diagnostic file failed; existing catch delivery unchanged: " .. tostring(problem))
    end
end
warn("DNA DIAGNOSTIC r1 enabled. Local files: " .. diagnosticPrefix .. "_a.json / _b.json")
-- Coalesce diagnostic writes; delivery snapshots retain their original durability rules.
task.spawn(function()
    while not disposed or diagnosticDirty do
        task.wait(1)
        if disposed then break end
        if diagnosticDirty then
            local sequence=diagnosticSequence
            local ok=pcall(function()
                if type(writefile)~="function" or type(readfile)~="function" then error("NO_DIAGNOSTIC_STORAGE") end
                local filename=diagnosticPrefix..(sequence%2==0 and "_a.json" or "_b.json")
                local encoded=HttpService:JSONEncode({format="DNA_DIAGNOSTIC_V1",logger_run=diagnosticRun,
                    sequence=sequence,observations=diagnosticRows})
                writefile(filename,encoded)
                if readfile(filename)~=encoded then error("DIAGNOSTIC_READBACK") end
            end)
            if ok and diagnosticSequence==sequence then diagnosticDirty=false end
            if not ok and not diagnosticWarned then
                diagnosticWarned=true
                warn("DNA: diagnostic disk write failed; catch outbox remains separate.")
            end
        end
        if disposed then break end
    end
end)

local function makeCatchPayload(catch, tier, eventId)
    return {
        event_id = eventId,
        nama_pemain = catch.player_name,
        username = catch.player_username,
        roblox_user_id = catch.roblox_user_id,
        display_name = catch.player_display_name,
        nama_ikan = catch.fish_name,
        kelangkaan = tier,
        mutasi = catch.mutation or "",
        shiny = catch.shiny == true,
        shiny_known = catch.shiny ~= nil,
        big = catch.big, -- nil omitted => Big unknown on patched server
    }
end

-- DNA delivery v2 TEST: local outbox, two verified rotating snapshots.
-- VPS CANDIDATE: requires a verified server rollout of DNA_DELIVERY_V2 + DNA_CLOCK_CONTEXT_V1.
-- Do not send until server deployment is confirmed. No local/legacy outbox is loaded.
-- Run only ONE logger instance per device/workspace.
local OUTBOX_FILES = {"dna_s73_vps_dna_panda_outbox_a.json", "dna_s73_vps_dna_panda_outbox_b.json"}
local OUTBOX_LIMIT = 20000
local MAX_SNAPSHOT_BYTES = 12 * 1024 * 1024
local ledger = {version = 3, sequence = 0, jobs = {}, confirmed = 0, rejected = 0}
local ledgerLoaded = false
local ledgerBusy = false
local storageHealthy = false
local storageNotice = "Belum diperiksa"
local captureFailures = 0
local batchLimit = 50

local function destinationOf(url)
    if type(url) ~= "string" then return nil end
    -- Save account destination ONLY, never the webhook token.
    if not dnaLocalURL(url) then return nil end
    return url:match("^(https://dna%-panda%.duckdns%.org/api/hooks/%d+)/[^/?#%s]+$")
end

local function lockLedger()
    while ledgerBusy do task.wait(0.02) end
    ledgerBusy = true
end

local function unlockLedger()
    ledgerBusy = false
end

local function storedForReview(job)
    return job.receipt_status=="stored_unscored" or
        (job.state=="rejected" and type(job.reason)=="string" and job.reason:match("^Tersimpan server; perlu diperiksa:")~=nil)
end
local function countJobs()
    local pending,held,stored=0,0,0
    for _,job in ipairs(ledger.jobs) do
        if job.state=="pending" then pending=pending+1
        elseif storedForReview(job) then stored=stored+1
        else held=held+1 end
    end
    return pending,held,stored
end

local function showLedger(note)
    local pending, held, stored = countJobs()
    setDeliveryStatus((note or "") .. " | menunggu " .. pending
        .. "; ditahan " .. held .. "; tersimpan perlu tinjau " .. stored .. "; konfirmasi " .. ledger.confirmed
        .. "; gagal masuk antrean " .. captureFailures
        .. "; tanpa ID sumber " .. missingSourceIds
        .. (storageHealthy and " | file OK" or " | FILE BERMASALAH: " .. storageNotice))
end

local function validLedger(value)
    if type(value) ~= "table" or value.version ~= 3
        or type(value.sequence) ~= "number" or value.sequence < 0
        or value.sequence % 1 ~= 0 or type(value.jobs) ~= "table"
        or #value.jobs > OUTBOX_LIMIT then return false end
    local seen = {}
    for _, job in ipairs(value.jobs) do
        if type(job) ~= "table" or type(job.id) ~= "string"
            or job.id == "" or #job.id > 200 or seen[job.id]
            or type(job.destination) ~= "string"
            or not job.destination:match("^https://dna%-panda%.duckdns%.org/api/hooks/%d+$")
            or type(job.payload) ~= "table"
            or job.payload.event_id ~= job.id
            or (job.state ~= "pending" and job.state ~= "rejected") then return false end
        seen[job.id] = true
    end
    return true
end

-- Archive files are immutable, private local records. Never auto-load/replay them.
-- Caller holds ledger lock. Originals remain in memory unless active snapshot succeeds.
local function archiveRejectedJobs(jobs)
    local keep, rejected = {}, {}
    for _, job in ipairs(jobs) do
        if job.state == "rejected" then
            rejected[#rejected + 1] = job
        else
            keep[#keep + 1] = job
        end
    end
    if #rejected == 0 then error("OUTBOX_SIZE_LIMIT_NO_ARCHIVABLE_JOBS") end
    local prefix = "dna_s73_vps_dna_panda_archive_" .. HttpService:GenerateGUID(false)
    local files = {}
    local function verifiedNewFile(name, text)
        if isfile(name) then error("ARCHIVE_NAME_EXISTS") end
        writefile(name, text)
        if readfile(name) ~= text then error("ARCHIVE_READBACK_MISMATCH") end
    end
    for first = 1, #rejected, 100 do
        local chunk = {}
        for index = first, math.min(first + 99, #rejected) do
            chunk[#chunk + 1] = rejected[index]
        end
        local text = HttpService:JSONEncode({
            format = "DNA_REJECTED_ARCHIVE_V1", source_sequence = ledger.sequence,
            replay_allowed = false, jobs = chunk,
        })
        if #text > MAX_SNAPSHOT_BYTES then error("ARCHIVE_CHUNK_TOO_LARGE") end
        local name = prefix .. "_" .. tostring(#files + 1) .. ".json"
        verifiedNewFile(name, text)
        files[#files + 1] = {name = name, bytes = #text, count = #chunk}
    end
    local manifest = HttpService:JSONEncode({
        format = "DNA_REJECTED_ARCHIVE_MANIFEST_V1", source_sequence = ledger.sequence,
        archived_count = #rejected, files = files, replay_allowed = false,
        note = "Rejected includes stored_unscored; preserve reasons/IDs/timing. Never auto replay.",
    })
    verifiedNewFile(prefix .. "_manifest.json", manifest)
    return keep
end

-- Both rotating snapshots still require successful write AND exact readback before HTTP.
local function persistLedger(forceArchive)
    local originalJobs = ledger.jobs
    local candidate = {
        version = 3, sequence = ledger.sequence + 1, jobs = originalJobs,
        confirmed = ledger.confirmed, rejected = ledger.rejected,
    }
    local ok, problem = pcall(function()
        local encoded = HttpService:JSONEncode(candidate)
        -- Leave headroom; never merely raise the size limit or discard rejected records.
        if forceArchive or #encoded > 8 * 1024 * 1024 then
            candidate.jobs = archiveRejectedJobs(originalJobs)
            encoded = HttpService:JSONEncode(candidate)
        end
        if #encoded > MAX_SNAPSHOT_BYTES then error("OUTBOX_SIZE_LIMIT") end
        local slot = candidate.sequence % 2 + 1
        writefile(OUTBOX_FILES[slot], encoded)
        if readfile(OUTBOX_FILES[slot]) ~= encoded then error("READBACK_MISMATCH") end
        ledger.jobs = candidate.jobs
        ledger.sequence = candidate.sequence
    end)
    if not ok then ledger.jobs = originalJobs end
    storageHealthy = ok
    if ok then
        storageNotice = "OK"
    else
        -- Show only known error codes, never raw errors containing paths/credentials.
        local text = tostring(problem)
        local code = "WRITE_OR_ENCODE_ERROR"
        for _, known in ipairs({"OUTBOX_SIZE_LIMIT_NO_ARCHIVABLE_JOBS", "ARCHIVE_READBACK_MISMATCH", "ARCHIVE_NAME_EXISTS", "ARCHIVE_CHUNK_TOO_LARGE", "READBACK_MISMATCH", "OUTBOX_SIZE_LIMIT"}) do
            if text:find(known, 1, true) then code = known; break end
        end
        storageNotice = "Tulis/verifikasi file gagal; pengiriman dijeda [" .. code .. "]"
    end
    return ok
end

local function loadLedger()
    if type(readfile) ~= "function" or type(writefile) ~= "function"
        or type(isfile) ~= "function" then
        storageNotice = "Perlu readfile, writefile dan isfile; tidak beralih diam-diam ke memori"
        return false
    end
    local candidates = {}
    local anyExists = false
    for _, name in ipairs(OUTBOX_FILES) do
        local existsOK, exists = pcall(isfile, name)
        if not existsOK then storageNotice = "Pemeriksaan file gagal"; return false end
        if exists then
            anyExists = true
            local ok, value = pcall(function()
                local text = readfile(name)
                if #text > MAX_SNAPSHOT_BYTES then error("FILE_TOO_LARGE") end
                return HttpService:JSONDecode(text)
            end)
            if ok and validLedger(value) then table.insert(candidates, value) end
        end
    end
    if anyExists and #candidates == 0 then
        storageNotice = "Kedua snapshot tidak dapat dibaca; jangan hapus file"
        return false
    end
    if #candidates > 0 then
        table.sort(candidates, function(a,b) return a.sequence > b.sequence end)
        ledger = candidates[1]
        ledger.confirmed = tonumber(ledger.confirmed) or 0
        ledger.rejected = tonumber(ledger.rejected) or 0
        for _, job in ipairs(ledger.jobs) do job.readyAt = 0 end
    end
    ledgerLoaded = true
    -- Verify that recovery AND fresh writes work before starting HTTP.
    if not persistLedger() then return false end
    if not persistLedger() then return false end
    return true
end

local function ensureLedger()
    if not ledgerLoaded then return loadLedger() end
    if not storageHealthy then return persistLedger() end
    return true
end

local function safeReason(value)
    -- Reason is shown locally; URLs and credentials are never included intentionally.
    local text = tostring(value or "Tanpa alasan")
    text = text:gsub("https?://%S+", "[URL disembunyikan]")
    return text:sub(1, 180)
end

-- Capture context is immutable once attached to an outbox entry.
-- The signed snapshot authenticates server session facts, NOT the truth of a catch.
-- s51n diagnostic-only: last 12 successful clock samples in memory.
-- No timing policy, delivery payload or persistent queue format changes.
-- s74: bounded, memory-only trace for the SAME existing Common-Epic pet callback.
-- This does not create a catch listener or change scoring/timing/queue schema.
local petTrace={rows={},byId={},sequence=0,counts={}}
function petTrace.step(row,stage,reason)
    if not row then return end
    row.stage=stage
    row.reason=reason and safeReason(reason) or nil
    row.transitions=row.transitions or {}
    if #row.transitions<10 then
        row.transitions[#row.transitions+1]={stage=stage,reason=row.reason}
    end
    petTrace.counts[stage]=(petTrace.counts[stage] or 0)+1
end
function petTrace.begin(catch)
    local evidence=catch._dna_pet
    if type(evidence)~='table' or evidence.source~='PetFishing' then return nil end
    if catch._dna_pet_trace then return catch._dna_pet_trace end
    petTrace.sequence=petTrace.sequence+1
    local row={number=petTrace.sequence,owner_user_id=catch.roblox_user_id,
        owner_username=catch.player_username,fish=catch.fish_name,rarity=classifyFish(catch.fish_name),
        pet_id=evidence.pet_id,pet_uuid=evidence.pet_uuid,
        source='PetFishing',identity_evidence='Player supplied in this same game event'}
    catch._dna_pet_trace=row
    petTrace.rows[#petTrace.rows+1]=row
    if #petTrace.rows>80 then
        local old=table.remove(petTrace.rows,1)
        if old.event_id then petTrace.byId[old.event_id]=nil end
    end
    petTrace.step(row,'READ_EXISTING_LOW_CALLBACK')
    return row
end
function petTrace.bind(payload,catch)
    local row=catch._dna_pet_trace
    if not row then return end
    if type(payload.event_id)=='string' and payload.event_id~='' then
        row.event_id=payload.event_id
        petTrace.byId[payload.event_id]=row
    end
    petTrace.step(row,'PASSED_FILTER_TO_DELIVERY')
end
function petTrace.byEvent(id,stage,reason)
    petTrace.step(petTrace.byId[id],stage,reason)
end

local clockContext = nil
local clockSamples = {}
local CLOCK_MAX_AGE = 120

local function captureTiming(url, observedClock)
    local context = clockContext
    if not context or context.url ~= url then return nil, "Jam/sesi server belum tersinkron" end
    local now = observedClock or os.clock()
    local age = now - context.midpoint
    if age < 0 or age > CLOCK_MAX_AGE then return nil, "Acuan jam server kedaluwarsa" end
    local uncertainty = context.uncertainty + age * 0.001 + 0.05
    if uncertainty > 2 then return nil, "Ketidakpastian jam terlalu besar" end
    return {
        captured_at = context.serverTime + age,
        individual_session_id = context.individual or 0,
        group_session_id = context.group or 0,
        context_ticket = context.ticket,
        capture_uncertainty = uncertainty,
    }
end

task.spawn(function()
    while not disposed do
        if masterEnabled and enabled and activeUrl then
            local url = activeUrl
            local sent = os.clock()
            local ok, response = pcall(function()
                local sender = transport()
                if not sender then error("NO_TRANSPORT") end
                return sender({Url = url, Method = "POST",
                    Headers = {["Content-Type"] = "application/json"},
                    Body = HttpService:JSONEncode({type = "timing_context"})})
            end)
            local received = os.clock()
            local code = ok and type(response) == "table" and tonumber(response.StatusCode or response.Status) or nil
            if code == 200 and type(response.Body) == "string" then
                local parsed, context = pcall(function() return HttpService:JSONDecode(response.Body) end)
                local rtt = received - sent
                if parsed and type(context) == "table" and context.protocol == "DNA_CLOCK_CONTEXT_V1"
                    and type(context.server_time) == "number" and type(context.context_ticket) == "string"
                    and rtt >= 0 and rtt <= 3.5 and activeUrl == url and enabled then
                    local firstSync = not clockContext or clockContext.url ~= url
                    local midpoint = (sent + received) / 2
                    local shift = nil
                    if not firstSync then
                        shift = context.server_time - (clockContext.serverTime + midpoint - clockContext.midpoint)
                    end
                    if firstSync then clockSamples = {} end
                    table.insert(clockSamples, {at = received, rtt = rtt, shift = shift,
                        serverTime = context.server_time})
                    if #clockSamples > 12 then table.remove(clockSamples, 1) end
                    clockContext = {url = url, serverTime = context.server_time,
                        midpoint = (sent + received) / 2, uncertainty = rtt / 2,
                        ticket = context.context_ticket,
                        individual = tonumber(context.individual_session_id),
                        group = tonumber(context.group_session_id)}
                    if firstSync then setStatus("Acuan jam/sesi diterima. Siap uji tangkapan BARU; kiriman ditahan lama tidak dicoba ulang.") end
                end
            end
        end
        task.wait(2)
    end
end)

-- Freeze context on callback entry, before parsing/diagnostics/disk work.
-- Never substitute a later context for evidence missing at capture.
local function freezeCapture()
    local observedClock=os.clock()
    local url=activeUrl
    local timing,problem=captureTiming(url,observedClock)
    return {url=url,timing=timing,problem=problem,observedClock=observedClock,
        observedUTC=DateTime.now().UnixTimestampMillis}
end
-- Passive diagnostics only. Never promotes a message to a catch or retries it.
local hybridDiag={handlerErrors=0,lastHandlerError='Tidak ada',remoteSelf=0,remoteOther=0,selfUnknown=0,selfWrongRoute=0,
    selfMappingBlocked=0,chatSelf=0,chatOther=0,selfToSender=0,lastSelf='Belum ada',samples={}}
local function probeValue(v,depth)
    local t=typeof(v)
    if t=="number" then return (v==v and math.abs(v)<math.huge) and v or "nonfinite" end
    if t=="boolean" then return v end
    if t=="nil" then return "nil" end
    if t=="Instance" then
        if v:IsA("Player") then return {type=t,user_id=v.UserId,name=v.Name,is_self=v==player} end
        return {type=t,class=v.ClassName,is_self_character=v==player.Character}
    end
    if t~="table" or depth>1 then return {type=t} end
    local out={type=t,fields={}};local n=0
    for k,x in pairs(v) do
        n=n+1;if n>24 then out.truncated=true;break end
        local key=tostring(k):sub(1,48)
        local allowed=key=="VariantId" or key=="Shiny" or key=="Weight" or key=="UserId" or key=="PlayerId" or key=="OwnerId" or key=="Player" or key=="Character" or key=="FishId" or key=="ItemId" or key=="Attributes"
        if allowed then
            out.fields[key]=type(x)=="string" and x:sub(1,100) or probeValue(x,depth+1)
        else out.fields[key]={type=typeof(x)} end
    end
    return out
end
local function observerSample(remote,...)
    local a,b,c,d,e=...
    local count=select('#',...)
    local anonymous=count>=5 and type(a)=='string' and type(b)=='table' and type(c)=='number' and type(d)=='number' and type(e)=='table'
    local identified=count>=4 and typeof(a)=='Instance' and a:IsA('Player') and typeof(b)=='Vector3' and type(c)=='string' and type(d)=='table'
    if anonymous or identified then
        local name=anonymous and a or c
        local base=trim(name)
        for _=1,8 do
            if classifyFish(base)~='Unknown' then break end
            local rest=base:match('^%S+%s+(.+)$')
            if not rest then break end
            base=rest
        end
        if classifyFish(base)~='Unknown' then
            -- Preview reader only: never calls sendCatch/postContent or edits the ledger.
            local meta=anonymous and b or d
            local variant=type(meta.VariantId)=='string' and meta.VariantId:sub(1,100) or nil
            local shiny=type(meta.Shiny)=='boolean' and meta.Shiny or nil
            local shinyKnown=type(meta.Shiny)=='boolean'
            local preview={at=DateTime.now().UnixTimestampMillis,fish=base,rarity=classifyFish(base),mutation=variant,
                mutation_state=variant and 'EXPLICIT_VARIANT' or 'NO_VARIANT_FIELD',
                shiny=shiny,shiny_known=shinyKnown,big_state='UNKNOWN',
                route=anonymous and 'NO_PLAYER_ARGUMENT' or 'EXPLICIT_PLAYER',
                ownership=anonymous and 'SELF_CANDIDATE_NOT_CONFIRMED_BY_PAYLOAD' or 'EXPLICIT_PLAYER',
                observer_user_id=player.UserId,delivery='PREVIEW_ONLY_NOT_QUEUED',
                source=type(meta.Attributes)=='table' and type(meta.Attributes.Source)=='string' and meta.Attributes.Source:sub(1,80) or nil}
            if shinyKnown then preview.shiny=meta.Shiny end
            if identified then preview.owner={user_id=a.UserId,username=a.Name,display_name=a.DisplayName} end
            hybridDiag.previews=hybridDiag.previews or {}
            local previews=hybridDiag.previews
            previews[#previews+1]=preview
            if #previews>60 then table.remove(previews,1) end
            hybridDiag.previewTotal=(hybridDiag.previewTotal or 0)+1
            hybridDiag.probes=hybridDiag.probes or {}
            local list=hybridDiag.probes
            list[#list+1]={at=DateTime.now().UnixTimestampMillis,n=count,route=anonymous and 'NO_PLAYER_ARGUMENT' or 'EXPLICIT_PLAYER',remote=remote.Name,fish=base,rarity=classifyFish(base),observer_user_id=player.UserId,args={probeValue(a,0),probeValue(b,0),probeValue(c,0),probeValue(d,0),probeValue(e,0)}}
            if #list>24 then table.remove(list,1) end
        end
    end
    local n=select('#',...)
    local kinds,fish={},{}
    local selfArg=false
    for i=1,math.min(n,8) do
        local value=select(i,...)
        local kind=typeof(value)
        if kind=='Instance' then
            kind=kind..':'..value.ClassName
            local actor=value:IsA('Player') and value or (value:IsA('Model') and Players:GetPlayerFromCharacter(value))
            if actor then
                kind=kind..' name='..actor.Name..' display='..actor.DisplayName..' uid='..tostring(actor.UserId)..' self='..tostring(actor==player)
            end
            if value==player or value==player.Character then selfArg=true end
        elseif type(value)=='string' then
            local tail=trim(value:gsub('<[^>]->',''))
            -- Catalog suffix is diagnostic evidence ONLY, never used for delivery.
            for _=1,8 do
                if classifyFish(tail)~='Unknown' then fish[#fish+1]=tail:sub(1,100);break end
                local rest=tail:match('^%S+%s+(.+)$')
                if not rest then break end
                tail=rest
            end
        elseif type(value)=='table' then
            local fields={}
            for _,key in ipairs({'Weight','Shiny','VariantId','FishId','ItemId','Player','Character','Attributes'}) do
                if value[key]~=nil then fields[#fields+1]=key..':'..typeof(value[key]) end
            end
            kind=kind..'{'..table.concat(fields,',')..'}'
        end
        kinds[#kinds+1]=tostring(i)..'='..kind
    end
    hybridDiag.lastShape=remote.Name.." | n="..n.." | "..table.concat(kinds,"; ")
    hybridDiag.shapes=hybridDiag.shapes or {}
    local shapes=hybridDiag.shapes
    shapes[#shapes+1]={at=DateTime.now().UnixTimestampMillis,shape=hybridDiag.lastShape}
    if #shapes>80 then table.remove(shapes,1) end
    if #fish==0 and not selfArg then return end
    local entry=remote.Name..' | n='..n..' | '..table.concat(kinds,'; ')
        ..' | argPemantau='..tostring(selfArg)..' | katalog='..table.concat(fish,', ')
    local samples=hybridDiag.samples
    samples[#samples+1]=entry
    if #samples>12 then table.remove(samples,1) end
end

-- s73 manual archive UI. No HTTP, replay, file deletion, score or capture changes.
-- Confirmation is a read-only snapshot; Cancel performs no queue/file writes.
do
    local archiveButton = Instance.new('TextButton')
    archiveButton.Size = UDim2.new(1,-12,0,40)
    archiveButton.BackgroundColor3 = Color3.fromRGB(32,99,116)
    archiveButton.TextColor3 = Color3.new(1,1,1)
    archiveButton.TextSize = 16
    archiveButton.Text = 'Arsipkan antrean tertahan'
    ordered(archiveButton)
    local archiveStatus = label('Arsip manual s73: matikan koneksi dan kirim sebelum mengarsipkan. Pending tidak ikut diarsipkan.')
    local dialog, busy
    local function closeDialog()
        if dialog then dialog:Destroy();dialog=nil end
    end
    archiveButton.Activated:Connect(function()
        if disposed or busy or dialog then return end
        if masterEnabled or enabled then
            archiveStatus.Text='Matikan Koneksi utama dan kirim dulu. Tidak ada antrean yang diubah.'
            return
        end
        local snapshot, sequence, rejectedCount, pendingCount
        lockLedger()
        local inspected = pcall(function()
            if not ledgerLoaded or not storageHealthy then return end
            snapshot={};sequence=ledger.sequence;rejectedCount=0;pendingCount=0
            for i,job in ipairs(ledger.jobs) do
                snapshot[i]={ref=job,id=job.id,state=job.state}
                if job.state=='rejected' then rejectedCount=rejectedCount+1 end
                if job.state=='pending' then pendingCount=pendingCount+1 end
            end
        end)
        unlockLedger()
        if not inspected or not snapshot then
            archiveStatus.Text='Penyimpanan belum siap atau bermasalah. Tidak ada perubahan; jangan hapus file atau tutup logger.'
            return
        end
        if rejectedCount==0 then
            archiveStatus.Text='Tidak ada entri tertahan untuk diarsipkan. '..tostring(pendingCount)..' entri pending tetap disimpan.'
            return
        end
        dialog=Instance.new('Frame')
        dialog.Name='DNA_ConfirmArchive'
        dialog.Size=UDim2.fromOffset(370,270)
        dialog.Position=UDim2.new(0.5,-185,0.5,-135)
        dialog.BackgroundColor3=Color3.fromRGB(18,34,47)
        dialog.BorderSizePixel=2
        dialog.BorderColor3=Color3.fromRGB(62,166,175)
        dialog.ZIndex=100
        dialog.Active=true
        dialog.Parent=gui
        local description=Instance.new('TextLabel')
        description.Size=UDim2.new(1,-28,0,194)
        description.Position=UDim2.fromOffset(14,12)
        description.BackgroundTransparency=1
        description.TextColor3=Color3.new(1,1,1)
        description.TextSize=16
        description.TextWrapped=true
        description.TextXAlignment=Enum.TextXAlignment.Left
        description.TextYAlignment=Enum.TextYAlignment.Top
        description.ZIndex=101
        description.Text='Arsipkan '..tostring(rejectedCount)..' entri tertahan?\n\nTermasuk entri tersimpan yang perlu tinjau. Salinan arsip lokal akan diverifikasi sebelum dikeluarkan dari antrean aktif.\n\n'..tostring(pendingCount)..' entri pending tetap disimpan. Tidak mengubah poin/rekap dan tidak mengirim ulang arsip.'
        description.Parent=dialog
        local confirm=Instance.new('TextButton')
        confirm.Size=UDim2.fromOffset(160,42)
        confirm.Position=UDim2.fromOffset(14,215)
        confirm.BackgroundColor3=Color3.fromRGB(35,112,78)
        confirm.TextColor3=Color3.new(1,1,1)
        confirm.TextSize=16
        confirm.Text='OK, arsipkan'
        confirm.ZIndex=101
        confirm.Parent=dialog
        local cancel=confirm:Clone()
        cancel.Position=UDim2.fromOffset(195,215)
        cancel.BackgroundColor3=Color3.fromRGB(113,62,64)
        cancel.Text='Batal'
        cancel.Parent=dialog
        cancel.Activated:Connect(function()
            if busy then return end
            closeDialog()
            archiveStatus.Text='Pengarsipan dibatalkan. Antrean dan file tidak diubah oleh tombol ini.'
        end)
        confirm.Activated:Connect(function()
            if busy or disposed then return end
            busy=true
            confirm.Text='Memverifikasi...'
            local saved=false
            local message
            lockLedger()
            local processed=pcall(function()
                if disposed or masterEnabled or enabled then
                    message='Koneksi/kirim berubah. Pengarsipan tidak dijalankan.';return
                end
                if not storageHealthy or not ledgerLoaded then
                    message='Penyimpanan berubah/bermasalah. Pengarsipan tidak dijalankan.';return
                end
                if ledger.sequence~=sequence or #ledger.jobs~=#snapshot then
                    message='Antrean berubah. Klik tombol arsip lagi untuk konfirmasi jumlah terbaru.';return
                end
                for i,old in ipairs(snapshot) do
                    local job=ledger.jobs[i]
                    if job~=old.ref or job.id~=old.id or job.state~=old.state then
                        message='Isi antrean berubah. Minta konfirmasi baru dengan tombol arsip.';return
                    end
                end
                saved=persistLedger(true)
                if saved then
                    message=tostring(rejectedCount)..' entri diarsipkan dan salinannya diverifikasi. Pending tetap disimpan. Arsip tidak dikirim ulang.'
                else
                    message='Pengarsipan/snapshot gagal. Entri tetap di memori; jangan tutup logger. '..storageNotice
                end
            end)
            unlockLedger()
            if not processed then
                message='Operasi arsip gagal. Jangan tutup logger/hapus file; periksa status penyimpanan.'
            end
            closeDialog()
            busy=false
            archiveStatus.Text=message or 'Pengarsipan tidak dijalankan.'
            if not disposed then showLedger(saved and 'Arsip manual selesai' or 'Arsip manual belum selesai') end
        end)
    end)
end

-- s74 snapshot only: no HTTP, no queue edits, no URL/token export.
do
    local petCopy=Instance.new('TextButton')
    petCopy.Size=UDim2.new(1,-12,0,36)
    petCopy.BackgroundColor3=Color3.fromRGB(32,90,84)
    petCopy.TextColor3=Color3.new(1,1,1)
    petCopy.TextSize=14
    petCopy.Text='Salin jejak pet Common-Epic (s74)'
    ordered(petCopy)
    petCopy.Activated:Connect(function()
        lockLedger()
        local pending,held,stored=countJobs()
        local timing,problem=captureTiming(activeUrl)
        local snapshot={format='DNA_S74_PET_TRACE_V1',rows=petTrace.rows,counts=petTrace.counts,
            observer_user_id=player.UserId,connection_on=masterEnabled,send_on=enabled,
            selected_low_rarities={Common=selectedRarities.Common,Uncommon=selectedRarities.Uncommon,Rare=selectedRarities.Rare,Epic=selectedRarities.Epic},
            current_clock_ready=timing~=nil,current_clock_problem=problem,
            recent_clock_samples=clockSamples,storage_ok=storageHealthy,
            pending=pending,held=held,stored_review=stored,server_ack_total=ledger.confirmed,
            scope='NEW Common-Epic PetFishing observations only. Older queue entries are not retroactively classified. No replay or scoring changes.'}
        local ok,text=pcall(function() return HttpService:JSONEncode(snapshot) end)
        unlockLedger()
        if not ok then petCopy.Text='Gagal menyusun jejak';return end
        local copier=type(setclipboard)=='function' and setclipboard or type(toclipboard)=='function' and toclipboard or nil
        if copier then
            local copied=pcall(copier,text)
            petCopy.Text=copied and 'Jejak pet tersalin (s74)' or 'Gagal menyalin jejak'
        else
            print('DNA_S74_PET_TRACE_BEGIN\n'..text..'\nDNA_S74_PET_TRACE_END')
            petCopy.Text='Jejak dicetak di console'
        end
    end)
end

-- Integrated diagnostics: reads the in-memory outbox under its existing lock.
-- This button makes NO HTTP requests and does not write/change queued jobs.
do
    local inspectButton = Instance.new("TextButton")
    inspectButton.Size = UDim2.new(1, -12, 0, 36)
    inspectButton.BackgroundColor3 = Color3.fromRGB(45, 65, 95)
    inspectButton.TextColor3 = Color3.new(1, 1, 1)
    inspectButton.TextSize = 14
    inspectButton.Text = "Periksa antrean / Perbarui laporan"
    ordered(inspectButton)

    local hideButton = Instance.new("TextButton")
    hideButton.Size = UDim2.new(1, -12, 0, 30)
    hideButton.BackgroundColor3 = Color3.fromRGB(45, 49, 61)
    hideButton.TextColor3 = Color3.new(1, 1, 1)
    hideButton.TextSize = 14
    hideButton.Text = "Sembunyikan laporan antrean"
    ordered(hideButton)
    hideButton.Visible = false

    local details = label("")
    details.Visible = false

    inspectButton.Activated:Connect(function()
        local lines = {"DIAGNOSTIK PEMANTAU s51m - BACA SAJA"}
        table.insert(lines,"Pemantau: "..player.Name.." -> "..player.DisplayName)
        table.insert(lines,"Error pembaca="..hybridDiag.handlerErrors.." | Terakhir="..hybridDiag.lastHandlerError)
        table.insert(lines,"Remote cocok format: diri="..hybridDiag.remoteSelf.."; orang lain="..hybridDiag.remoteOther)
        table.insert(lines,"Diri: katalog tak dikenal="..hybridDiag.selfUnknown.."; beda jalur rarity="..hybridDiag.selfWrongRoute.."; nama ambigu="..hybridDiag.selfMappingBlocked)
        table.insert(lines,"Obtained cocok: diri="..hybridDiag.chatSelf.."; orang lain="..hybridDiag.chatOther)
        table.insert(lines,"Diteruskan ke fungsi pengirim untuk diri="..hybridDiag.selfToSender.." (bukan konfirmasi tersimpan)")
        table.insert(lines,"Pesan diri terakhir: "..hybridDiag.lastSelf)
        table.insert(lines,"Bentuk 12 pesan terakhir yang punya nama katalog/argumen pemantau, bukan otomatis tangkapan:")
        for _,sample in ipairs(hybridDiag.samples) do table.insert(lines,sample) end
        if #hybridDiag.samples==0 then table.insert(lines,"Belum ada sampel relevan sejak logger ini dijalankan.") end
        table.insert(lines,"--- RINGKASAN ANTREAN ---")
        lockLedger()
        if not ledgerLoaded then
            table.insert(lines, "Antrean belum selesai dimuat. Tunggu lalu periksa lagi. Jangan hapus file.")
        else
            local pending, held, stored = countJobs()
            table.insert(lines, "Menunggu: " .. pending .. " | Ditahan: " .. held
                .. " | Tersimpan perlu tinjau: " .. stored .. " | Konfirmasi server: " .. tostring(ledger.confirmed))
            table.insert(lines, "Konfirmasi server bukan otomatis berarti masuk skor.")
            table.insert(lines, storageHealthy and "Status penyimpanan logger: file OK"
                or ("Status penyimpanan logger: " .. storageNotice))
            local counts = {}
            for _, job in ipairs(ledger.jobs) do
                if job.state == "rejected" then
                    local reason = (storedForReview(job) and "[SUDAH TERSIMPAN] " or "[DITAHAN] ") .. safeReason(job.reason or "Tanpa alasan")
                    counts[reason] = (counts[reason] or 0) + 1
                end
            end
            local sorted = {}
            for reason, count in pairs(counts) do
                table.insert(sorted, {reason = reason, count = count})
            end
            table.sort(sorted, function(a, b)
                if a.count == b.count then return a.reason < b.reason end
                return a.count > b.count
            end)
            for _, item in ipairs(sorted) do
                table.insert(lines, item.count .. " kiriman: " .. item.reason)
            end
            if held == 0 then table.insert(lines, "Tidak ada kiriman ditahan pada antrean ini.") end
            -- Integrated identity diagnostic: memory only, under the same ledger lock.
            -- No HTTP, file writes, queue mutations or retries.
            do
                table.insert(lines, "IDENTITAS PEMAIN SAAT INI (username -> nama rekap/display)")
                local roster = Players:GetPlayers()
                table.sort(roster, function(a,b) return a.Name:lower() < b.Name:lower() end)
                for i=1,math.min(#roster,40) do
                    local p=roster[i]
                    table.insert(lines, p.Name.." -> "..p.DisplayName.." | UserId "..tostring(p.UserId))
                end
                if #roster>40 then table.insert(lines, "Hanya 40 identitas pertama ditampilkan.") end
                local grouped={}
                for _,job in ipairs(ledger.jobs) do
                    local payload=type(job.payload)=="table" and job.payload or {}
                    local name=type(payload.nama_pemain)=="string" and payload.nama_pemain or "(tanpa nama)"
                    local state=tostring(job.state or "?")
                    local reason=safeReason(job.reason or (state=="pending" and "Menunggu pengiriman" or "Tanpa alasan"))
                    local key=name.."\n"..state.."\n"..reason
                    if not grouped[key] then grouped[key]={name=name,state=state,reason=reason,count=0} end
                    grouped[key].count=grouped[key].count+1
                end
                local rows={}
                for _,row in pairs(grouped) do table.insert(rows,row) end
                table.sort(rows,function(a,b)
                    if a.name~=b.name then return a.name<b.name end
                    if a.state~=b.state then return a.state<b.state end
                    return a.reason<b.reason
                end)
                table.insert(lines, "ANTREAN PER NAMA — nama persis dari payload, bukan penggantian identitas")
                for i=1,math.min(#rows,60) do
                    local row=rows[i]
                    table.insert(lines,tostring(row.count).." x ["..row.name.."] "..row.state.." | "..row.reason)
                end
                if #rows>60 then table.insert(lines,"Hanya 60 kelompok nama/status pertama ditampilkan.") end
                if #rows==0 then table.insert(lines,"Tidak ada entri pada antrean ini.") end
                if activeUrl and masterEnabled and enabled then
                    local timing,problem=captureTiming(activeUrl)
                    table.insert(lines,timing and "Acuan jam saat diperiksa: SIAP" or ("Acuan jam saat diperiksa: "..tostring(problem)))
                    table.insert(lines,"s51n: RTT / geser estimasi (detik)")
                    for _,s in ipairs(clockSamples) do
                        table.insert(lines,string.format("%.3f / %+.3f",s.rtt,s.shift or 0))
                    end
                else
                    table.insert(lines,"Acuan jam: aktifkan koneksi dan kirim untuk sinkronisasi; diagnostik ini tidak melakukan request.")
                end
                table.insert(lines,"Kiriman rejected lama tidak otomatis diperbaiki/dicoba ulang. Diagnostik tidak mengubah antrean.")
            end
        end
        unlockLedger()
        details.Text = table.concat(lines, "\n\n")
        details.Visible = true
        hideButton.Visible = true
    end)

    hideButton.Activated:Connect(function()
        details.Visible = false
        hideButton.Visible = false
    end)
end

local function postContent(url, content, isTest, catchPayload, captureEvidence)
    if disposed or not masterEnabled then
        setDeliveryStatus("Koneksi utama OFF; belum merekam tangkapan baru.")
        return
    end
    local destination = destinationOf(url)
    if not destination then
        captureFailures = captureFailures + (isTest and 0 or 1)
        setDeliveryStatus("Gunakan URL DNA /api/hooks/nomor/token. Token jangan dibagikan.")
        return
    end
    if isTest then
        task.spawn(function()
            local ok, response = pcall(function()
                local sender = transport()
                if not sender then error("NO_TRANSPORT") end
                return sender({Url = url, Method = "POST",
                    Headers = {["Content-Type"] = "application/json"},
                    Body = HttpService:JSONEncode({content = content})})
            end)
            local code = ok and type(response) == "table"
                and tonumber(response.StatusCode or response.Status) or nil
            showLedger("Tes HTTP " .. tostring(code or "gagal") .. "; bukan bukti tangkapan tersimpan")
        end)
        return
    end
    if type(catchPayload) ~= "table" then
        captureFailures = captureFailures + 1
        showLedger("Payload tidak valid; belum diantrekan")
        return
    end
    catchPayload.event_id = catchPayload.event_id or HttpService:GenerateGUID(false)
    local timing,timingProblem
    if captureEvidence then
        timing=captureEvidence.timing
        timingProblem=captureEvidence.problem
        if captureEvidence.url~=url then
            captureFailures=captureFailures+1
            showLedger("URL changed during capture; report NOT rerouted. Keep one destination during test.")
            return
        end
    else
        timing,timingProblem=captureTiming(url)
    end
    if timing then catchPayload.delivery_timing = timing end
    lockLedger()
    if disposed then unlockLedger(); return end
    local ready = ensureLedger()
    if ready then
        for _, existing in ipairs(ledger.jobs) do
            if existing.destination == destination and existing.id == catchPayload.event_id then
                showLedger("Pesan sumber sama; sudah ada di antrean, tidak ditambah lagi")
                unlockLedger()
                return
            end
        end
    end
    if not ready or #ledger.jobs >= OUTBOX_LIMIT then
        captureFailures = captureFailures + 1
        showLedger(ready and "BATAS antrean tercapai; tangkapan ini belum disimpan" or "FILE gagal; tangkapan ini belum disimpan")
        unlockLedger()
        return
    end
    table.insert(ledger.jobs, {
        id = catchPayload.event_id, destination = destination,
        payload = catchPayload, state = timing and "pending" or "rejected", attempts = 0, readyAt = 0,
        reason = timingProblem, captured_local_utc = (captureEvidence and captureEvidence.observedUTC or DateTime.now().UnixTimestampMillis) / 1000,
    })
    local saved = persistLedger()
    petTrace.byEvent(catchPayload.event_id,not saved and 'FILE_SAVE_FAILED' or timing and 'SAVED_PENDING' or 'HELD_NO_CAPTURE_CONTEXT',timingProblem)
    showLedger(saved and (timing and "Tangkapan + sesi asal disimpan" or ("DITAHAN: " .. tostring(timingProblem))) or "Tangkapan baru masih di memori; jangan tutup")
    unlockLedger()
end

-- One worker, with network outside the file lock.
task.spawn(function()
    lockLedger()
    ensureLedger()
    showLedger("Outbox diperiksa; aktifkan koneksi dan kirim untuk melanjutkan")
    unlockLedger()
    while not disposed do
        local jobs = {}
        local requestUrl = nil
        if masterEnabled and enabled and activeUrl then
            lockLedger()
            if ensureLedger() then
                local destination = destinationOf(activeUrl)
                requestUrl = activeUrl
                for _, job in ipairs(ledger.jobs) do
                    if job.state == "pending" and job.destination == destination
                        and (tonumber(job.readyAt) or 0) <= os.time() and #jobs < batchLimit then
                        table.insert(jobs, job)
                    end
                end
            end
            unlockLedger()
        end
        if #jobs == 0 then
            task.wait(0.2)
        else
            local catches = {}
            for _, job in ipairs(jobs) do table.insert(catches, job.payload) end
            local ok, response = pcall(function()
                local sender = transport()
                if not sender then error("NO_TRANSPORT") end
                return sender({Url = requestUrl, Method = "POST",
                    Headers = {["Content-Type"] = "application/json"},
                    Body = HttpService:JSONEncode({protocol = "DNA_DELIVERY_V2", catches = catches})})
            end)
            local code = ok and type(response) == "table"
                and tonumber(response.StatusCode or response.Status) or nil
            local decoded = nil
            if ok and type(response) == "table" and type(response.Body) == "string" then
                local parsed, value = pcall(function() return HttpService:JSONDecode(response.Body) end)
                if parsed and type(value) == "table" then decoded = value end
            end
            lockLedger()
            local resultsById = {}
            local protocolOK = code and code >= 200 and code < 300 and decoded
                and decoded.protocol == "DNA_DELIVERY_V2" and type(decoded.results) == "table"
            if protocolOK then
                -- Duplicate response IDs invalidate that ID's acknowledgement.
                for _, result in ipairs(decoded.results) do
                    if type(result) == "table" and type(result.event_id) == "string" then
                        if resultsById[result.event_id] ~= nil then
                            resultsById[result.event_id] = false
                        else
                            resultsById[result.event_id] = result
                        end
                    end
                end
            end
            local completed = {}
            local lastReason = ""
            for _, job in ipairs(jobs) do
                local result = protocolOK and resultsById[job.id] or nil
                if result and (result.status == "accepted" or result.status == "duplicate") then
                    ledger.confirmed = ledger.confirmed + 1
                    local timed = result.timing
                    if type(timed) == "table" and (timed.individual_decision == "COUNT" or timed.group_decision == "COUNT") then
                        petTrace.byEvent(job.id,'SERVER_COUNT',tostring(timed.individual_decision)..'/'..tostring(timed.group_decision))
                        completed[job.id] = true
                    else
                        job.state = "rejected" -- backward-compatible disk schema; never auto-retry this receipt
                        job.receipt_status = "stored_unscored"
                        job.server_timing = result.timing
                        job.reason = safeReason("Tersimpan server; perlu diperiksa: " .. tostring(type(timed) == "table" and timed.individual_decision or "NO_TIMING_ACK") .. "/" .. tostring(type(timed) == "table" and timed.group_decision or "NO_TIMING_ACK"))
                        petTrace.byEvent(job.id,'SERVER_STORED_NO_SCORE',job.reason)
                        ledger.rejected = ledger.rejected + 1
                        lastReason = job.reason
                    end
                elseif result and (result.status == "rejected" or result.status == "ignored") then
                    -- Keep rejected payloads for audit/correction. Never count them as scored.
                    job.state = "rejected"
                    job.reason = safeReason(result.error or result.code)
                    petTrace.byEvent(job.id,'SERVER_REJECTED_OR_IGNORED',job.reason)
                    ledger.rejected = ledger.rejected + 1
                    lastReason = job.reason
                else
                    job.attempts = (tonumber(job.attempts) or 0) + 1
                    job.readyAt = os.time() + math.min(30, 2 ^ math.min(job.attempts, 5)) + math.random(0, 2)
                    if result then lastReason = safeReason(result.error or result.code) end
                end
            end
            for i = #ledger.jobs, 1, -1 do
                if completed[ledger.jobs[i].id] then table.remove(ledger.jobs, i) end
            end
            local saved = persistLedger()
            if not saved then
                showLedger("Konfirmasi belum tersimpan ke file; HTTP dijeda sampai file pulih")
            elseif not protocolOK then
                showLedger("HTTP " .. tostring(code or "gagal koneksi") .. "; perlu server V2; antrean dipertahankan")
            else
                showLedger(lastReason ~= "" and ("Ditahan: " .. lastReason) or "Hasil tiap tangkapan diproses")
            end
            unlockLedger()
        end
    end
end)

testButton.Activated:Connect(function()
    local url, err = readUrl()

    if not url then
        setStatus(err)
        return
    end

    postContent(
        url,
        "[TEST] Fish Catch Logger: tes koneksi, bukan tangkapan ikan.",
        true
    )
end)

toggleButton.Activated:Connect(function()
    if not masterEnabled then
        setStatus("Aktifkan koneksi utama dulu.")
        return
    end

    if enabled then
        stoppedGeneration = stoppedGeneration + 1
        enabled = false
        activeUrl = nil
        updateSendButton(false)

        setStatus(
            "Pengiriman berikutnya dinonaktifkan. "
            .. "Request yang berjalan tidak dibatalkan."
        )
        return
    end

    local url, err = readUrl()

    if not url then
        setStatus(err)
        return
    end

    if not transport() then
        setStatus("Fungsi HTTP request tidak tersedia.")
        return
    end

    activeUrl = url
    enabled = true
    updateSendButton(true)
    setStatus("Otomatis aktif untuk pesan baru yang berhasil dibaca.")
end)

urlBox:GetPropertyChangedSignal("Text"):Connect(function()
    stoppedGeneration = stoppedGeneration + 1
    enabled = false
    activeUrl = nil
    updateSendButton(false)
end)

local function sendCatch(catch, message)
    if disposed or not masterEnabled then
        return
    end

    if catch.player_name==player.DisplayName or catch.player_name==player.Name then
        hybridDiag.selfToSender=hybridDiag.selfToSender+1
        hybridDiag.lastSelf=catch.player_name.." | "..catch.fish_name.." | "..classifyFish(catch.fish_name)
    end
    local petRow=petTrace.begin(catch)
    local rarityCategory = classifyFish(catch.fish_name)
    recordCatchDiagnostic(catch, message, rarityCategory)

    if isGlobalAlertsMessage(message) then
        skippedGlobalAlerts = skippedGlobalAlerts + 1
        setStatus("UJI PELANGGAN: Global Alerts dilewati; " .. skippedGlobalAlerts
            .. " pesan. Pesan biasa tetap diproses. Antrean lama tidak diubah.")
        return
    end

    if rarityCategory ~= "Unknown"
        and not selectedRarities[rarityCategory] then
        petTrace.step(petRow,'FILTER_OFF',rarityCategory)
        setStatus(
            "Tangkapan dilewati oleh filter rarity: " .. rarityCategory
        )
        return
    end

    lastLabel.Text = catch.player_name
        .. " | " .. catch.fish_name
        .. " | " .. rarityCategory
        .. " | mutasi: " .. (catch.mutation or "-")
        .. " | Big: " .. (catch.big==nil and "unknown" or tostring(catch.big))
        .. " | Shiny: " .. tostring(catch.shiny==true)
        .. " | " .. catch.rarity_raw

    if enabled and activeUrl then
        local eventId = sourceEventId(message)
        if not eventId then
            missingSourceIds = missingSourceIds + 1
            -- Preserve catches when the game does not provide a usable source ID.
            -- This fallback cannot protect against repeated source notifications.
            setStatus("PERINGATAN: ID pesan sumber tidak tersedia; perlindungan sumber tidak berlaku untuk tangkapan ini.")
        end
        local payload = makeCatchPayload(catch, rarityCategory, eventId)
        petTrace.bind(payload,catch)
        postContent(activeUrl, catch.raw_message, false, payload, catch._dna_capture)
    else
        petTrace.step(petRow,'SEND_OFF')
        setStatus("Tangkapan terbaca. Pengiriman otomatis masih OFF.")
    end
end

if _G[connectionKey] then
    pcall(function()
        _G[connectionKey]:Disconnect()
    end)

    _G[connectionKey] = nil
end

local function disconnectListener()
    if connection then
        local old = connection
        connection = nil
        old:Disconnect()

        if _G[connectionKey] == old then
            _G[connectionKey] = nil
        end
    end
end

local function stopMain()
    masterEnabled = false
    stoppedGeneration = stoppedGeneration + 1
    enabled = false
    activeUrl = nil

    disconnectListener()

    masterButton.Text = "Koneksi utama: OFF"
    masterButton.BackgroundColor3 = Color3.fromRGB(130, 52, 52)
    updateSendButton(false)

    setStatus(
        "OFF: listener terputus. "
        .. "Request yang sudah terkirim tidak dapat ditarik."
    )
end

-- Catch callback failures for diagnosis without guessing a player or retrying a catch.
local function protectedIncoming(callback)
    return function(...)
        local arguments=table.pack(...)
        local ok,problem=xpcall(function()
            callback(table.unpack(arguments,1,arguments.n))
        end,function(problem) return tostring(problem) end)
        if not ok then
            hybridDiag.handlerErrors=hybridDiag.handlerErrors+1
            hybridDiag.lastHandlerError=safeReason(problem)
            warn("DNA capture callback error: "..hybridDiag.lastHandlerError)
        end
    end
end
-- Hybrid capture adapter: routes copied from supplied V33, delivery remains R10.
-- Remote observations get a GUID once, retained across outbox retries. Identical
-- remote notifications can still represent duplicates; no name/time heuristics.
local exportStatus=label("s60: diagnosis belum disimpan")
exportStatus.LayoutOrder=-3
local exportButton=Instance.new("TextButton")
exportButton.Size=UDim2.new(1,-12,0,36)
exportButton.Text="Simpan diagnostik s60"
ordered(exportButton)
exportButton.LayoutOrder=-4
exportButton.Activated:Connect(function()
    local name="DNA_s60_diag_"..HttpService:GenerateGUID(false)..".json"
    local ok=pcall(function()
        writefile(name,HttpService:JSONEncode({version="s60",previews=hybridDiag.previews or {},preview_total=hybridDiag.previewTotal or 0,probes=hybridDiag.probes or {},shapes=hybridDiag.shapes or {},samples=hybridDiag.samples,errors=hybridDiag.handlerErrors}))
    end)
    exportStatus.Text=ok and ("Tersimpan: "..name) or "Gagal menyimpan diagnosis"
end)
local selfCaptureEnabled=false
local selfButton=Instance.new("TextButton")
selfButton.Size=UDim2.new(1,-12,0,50)
selfButton.Text="Tangkapan akun ini: OFF (mode akun ini)"
ordered(selfButton)
selfButton.LayoutOrder=-2
selfButton.Activated:Connect(function()
    selfCaptureEnabled=not selfCaptureEnabled
    selfButton.Text=selfCaptureEnabled and ("Tangkapan akun ini: ON -> "..player.DisplayName) or "Tangkapan akun ini: OFF (mode akun ini)"
end)
local shadowLabel = label("s73 KANDIDAT VPS dna-panda.duckdns.org: Big Common-Epic memakai fungsi nama game. Antrean VPS terpisah. Legendary-Forgotten tetap obtained. Satu logger saja.")
shadowLabel.LayoutOrder = -1
local shadow = {self=0, other=0, shape=0, tiers={}, last="Belum ada", dirty=false}
-- s60 detailed results are exported, not rendered in the small panel.
local function startMain()
    if disposed or masterEnabled then return end
    local services = game:GetService('ReplicatedStorage')
    local low = {Common=true,Uncommon=true,Rare=true,Epic=true}
    local high = {Legendary=true,Mythic=true,Secret=true,Forgotten=true}
    local links,seen,messageIds={},{},{}
    local stopped=false
    -- s73: use the observed two-argument GAME name formatter on this remote's
    -- own Metadata. No inventory snapshot lookup, UUID/time/weight matching,
    -- source hooks, guessed thresholds, new events or historical rescoring.
    local officialBigFromEvent
    do
        local formatter
        local catalogs, ambiguous = {}, {}
        local function immediate(fn, ...)
            local args = table.pack(...)
            local co = coroutine.create(function() return fn(table.unpack(args,1,args.n)) end)
            local ok, result = coroutine.resume(co)
            if coroutine.status(co) ~= 'dead' then
                if type(coroutine.close)=='function' then pcall(coroutine.close,co) end
                return false, nil
            end
            return ok, result
        end
        if type(getloadedmodules)=='function' then
            local listed, modules = pcall(getloadedmodules)
            if listed and type(modules)=='table' then
                for _, module in ipairs(modules) do
                    if typeof(module)=='Instance' and module:IsA('ModuleScript') then
                        local path = module:GetFullName()
                        if path=='ReplicatedStorage.Modules.ItemStringUtility' or path:sub(1,24)=='ReplicatedStorage.Items.' then
                            local ok, value = immediate(require,module)
                            if ok and type(value)=='table' then
                                if path=='ReplicatedStorage.Modules.ItemStringUtility' then
                                    local fn=rawget(value,'GetItemName')
                                    if type(fn)=='function' then formatter=fn end
                                else
                                    local data=rawget(value,'Data')
                                    local name=type(data)=='table' and rawget(data,'Name')
                                    if type(name)=='string' and name~='' then
                                        local key=trim(name):lower()
                                        if catalogs[key] and catalogs[key]~=value then ambiguous[key]=true end
                                        catalogs[key]=value
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        officialBigFromEvent=function(base,metadata)
            if type(formatter)~='function' or type(metadata)~='table' then return nil end
            local weight=rawget(metadata,'Weight')
            if type(weight)~='number' or weight~=weight or weight<=0 or weight==math.huge then return nil end
            local key=trim(base):lower()
            local cat=catalogs[key]
            if not cat or ambiguous[key] then return nil end
            -- The getter itself decides Big; there is no copied/guessed weight rule.
            local ok, full=immediate(formatter,{Metadata=metadata},cat)
            if not ok or type(full)~='string' or #full>300 then return nil end
            local remaining=trim(full:gsub('<[^>]->',''))
            local big=false
            for _=1,4 do
                local lower=remaining:lower()
                if lower:sub(1,4)=='big ' then big=true;remaining=trim(remaining:sub(5))
                elseif lower:sub(1,6)=='shiny ' then remaining=trim(remaining:sub(7))
                else break end
            end
            if remaining:lower()~=key then return nil end
            return big, full
        end
    end
    local controller={}
    function controller:Disconnect()
        if stopped then return end
        stopped=true
        for _,link in ipairs(links) do link:Disconnect() end
    end
    local function resolve(name)
        local exact,display={},{}
        for _,p in ipairs(Players:GetPlayers()) do
            if p.Name==name then exact[#exact+1]=p end
            if p.DisplayName==name then display[#display+1]=p end
        end
        if #exact==1 then return exact[1] end
        if #display==1 then return display[1] end
    end
    -- s63: identity transport only; catch reading and tier routing are unchanged.
    -- DisplayName is a label, never the account key.
    local function recapName(p)
        local name=p.Name
        if type(name)~='string' or name=='' then return nil end
        return name
    end
    local function playerOf(value)
        if typeof(value)~='Instance' then return end
        if value:IsA('Player') then return value end
        if value:IsA('Model') then return Players:GetPlayerFromCharacter(value) end
    end
    local function attach(remote)
        if stopped or seen[remote] then return end
        if not (remote:IsA('RemoteEvent') or remote:IsA('UnreliableRemoteEvent')) then return end
        seen[remote]=true
        links[#links+1]=remote.OnClientEvent:Connect(protectedIncoming(function(...)
            if disposed or stopped or not masterEnabled then return end
            local captureEvidence=freezeCapture()
            pcall(observerSample,remote,...)
            local n=select('#',...)
            local a,b,c,d,e=...
            local p=playerOf(a)
            local name,metadata
            -- No weight requirement: catalog identity determines rarity, never weight.
            if p and n>=4 and typeof(b)=='Vector3' and type(c)=='string' and type(d)=='table' then
                name,metadata=c,d
            elseif n>=5 and type(a)=='string' and typeof(c)=='Vector3' and type(d)=='string' and type(e)=='table' then
                p=playerOf(b);name,metadata=d,e
            end
            if not p and selfCaptureEnabled and n>=5 and type(a)=='string' and type(b)=='table' and type(c)=='number' and type(d)=='number' and type(e)=='table' then
                p=player;name=a;metadata=b
            end
            if not p or not name then
                shadow.shape=shadow.shape+1;shadow.dirty=true
                return
            end
            if p==player then hybridDiag.remoteSelf=hybridDiag.remoteSelf+1
            else hybridDiag.remoteOther=hybridDiag.remoteOther+1 end
            local base=trim(name)
            local big,shiny,mutation
            for _=1,6 do
                if classifyFish(base)~='Unknown' then break end
                local lower=base:lower()
                if lower:sub(1,4)=='big ' then
                    big=true;base=trim(base:sub(5))
                elseif lower:sub(1,6)=='shiny ' then
                    shiny=true;base=trim(base:sub(7))
                else
                    local matched=false
                    for _,variant in ipairs(MUTATIONS) do
                        local prefix=variant:lower()..' '
                        if lower:sub(1,#prefix)==prefix then
                            mutation=variant;base=trim(base:sub(#prefix+1));matched=true;break
                        end
                    end
                    if not matched then break end
                end
            end
            local tier=classifyFish(base)
            if p==player then
                shadow.self=shadow.self+1
                shadow.tiers[tier]=(shadow.tiers[tier] or 0)+1
                shadow.last=base.." | "..tier.." | Shiny metadata="..tostring(metadata.Shiny).." | mutasi awalan="..tostring(mutation or "tidak terbaca")
            else shadow.other=shadow.other+1 end
            shadow.dirty=true
            if not low[tier] then
                if p==player then
                    if tier=='Unknown' then hybridDiag.selfUnknown=hybridDiag.selfUnknown+1
                    else hybridDiag.selfWrongRoute=hybridDiag.selfWrongRoute+1 end
                end
                return
            end
            if type(metadata.VariantId)=='string' and metadata.VariantId~='' then
                mutation=metadata.VariantId
            end
            if type(metadata.Shiny)=='boolean' then shiny=metadata.Shiny end
            -- Preserve explicit prefix evidence. Otherwise ask the native getter
            -- using metadata carried by THIS event. Failure leaves Big unknown.
            local officialBig,officialName=officialBigFromEvent(base,metadata)
            if big==nil and officialBig~=nil then big=officialBig end
            local mappedName=recapName(p)
            if not mappedName then
                if p==player then hybridDiag.selfMappingBlocked=hybridDiag.selfMappingBlocked+1 end
                return
            end
            local petEvidence=nil
            if type(metadata.Attributes)=='table' and metadata.Attributes.Source=='PetFishing' then
                petEvidence={source='PetFishing',
                    pet_id=type(metadata.Attributes.PetId)=='number' and metadata.Attributes.PetId or nil,
                    pet_uuid=type(metadata.Attributes.PetUUID)=='string' and metadata.Attributes.PetUUID:sub(1,100) or nil}
            end
            local catch={_dna_pet=petEvidence,_dna_capture=captureEvidence,player_name=mappedName,player_username=p.Name,roblox_user_id=p.UserId,player_display_name=p.DisplayName,fish_name=base,mutation=mutation,
                big=big,shiny=shiny,rarity_raw=tier,
                raw_message='Hybrid V33 remote observation: '..base..(officialName and (' | Native game name: '..officialName) or '')}
            local message={MessageId='remote-'..HttpService:GenerateGUID(false),
                Text=catch.raw_message,TextChannel={Name='V33 remoteLow'}}
            sendCatch(catch,message)
        end))
    end
    local ok,problem=pcall(function()
        links[#links+1]=TextChatService.MessageReceived:Connect(protectedIncoming(function(message)
            if disposed or stopped or not masterEnabled then return end
            local captureEvidence=freezeCapture()
            if isGlobalAlertsMessage(message) then return end
            if type(message.Text)~='string' then return end
            local catch=parseCatch(message.Text)
            if not catch or not high[classifyFish(catch.fish_name)] then return end
            local mid=message.MessageId
            if type(mid)=='string' and mid~='' and messageIds[mid] then return end
            local p=resolve(catch.player_name)
            if not p then
                setStatus('Nama pemain obtained belum cocok/ambigu; laporan tidak dikirim.')
                return
            end
            local mappedName=recapName(p)
            if not mappedName then
                if p==player then hybridDiag.selfMappingBlocked=hybridDiag.selfMappingBlocked+1 end
                return
            end
            if p==player then hybridDiag.chatSelf=hybridDiag.chatSelf+1
            else hybridDiag.chatOther=hybridDiag.chatOther+1 end
            if type(mid)=='string' and mid~='' then messageIds[mid]=true end
            catch._dna_capture=captureEvidence
            catch.player_name=mappedName
            catch.player_username=p.Name
            catch.roblox_user_id=p.UserId
            catch.player_display_name=p.DisplayName
            sendCatch(catch,message)
        end))
        links[#links+1]=services.DescendantAdded:Connect(attach)
        for _,remote in ipairs(services:GetDescendants()) do attach(remote) end
    end)
    if not ok then
        controller:Disconnect()
        setStatus('Listener hybrid gagal. Koneksi tetap OFF.')
        return
    end
    connection=controller
    _G[connectionKey]=controller
    masterEnabled=true
    masterButton.Text='Koneksi utama: ON'
    masterButton.BackgroundColor3=Color3.fromRGB(35,112,78)
    setStatus('Hybrid ON: Common–Epic remote; Legendary–Forgotten obtained. Kirim masih OFF.')
end

masterButton.Activated:Connect(function()
    if masterEnabled then
        stopMain()
    else
        startMain()
    end
end)

local function shutdownLogger()
    if disposed then return end
    disposed = true
    diagnosticDirty = false -- only optional diagnostics; delivery outbox is not cleared
    stopMain()
end
gui.Destroying:Connect(shutdownLogger)
local function closeLogger()
    shutdownLogger()
    gui:Destroy() -- existing destroy handlers disconnect weather, presence and drag listeners
end

setStatus("Koneksi utama OFF. Aktifkan untuk membaca pesan baru.")

local minimizeButton = Instance.new("TextButton")
minimizeButton.Name = "Minimize"
minimizeButton.Size = UDim2.new(0, 30, 0, 26)
minimizeButton.Position = UDim2.new(1, -72, 0, 6)
minimizeButton.BackgroundColor3 = Color3.fromRGB(55, 92, 150)
minimizeButton.TextColor3 = Color3.new(1, 1, 1)
minimizeButton.TextSize = 20
minimizeButton.Text = "-"
minimizeButton.ZIndex = 5
minimizeButton.Parent = frame

local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseLogger"
closeButton.Size = UDim2.fromOffset(30,26)
closeButton.Position = UDim2.new(1,-36,0,6)
closeButton.BackgroundColor3 = Color3.fromRGB(155,48,55)
closeButton.TextColor3 = Color3.new(1,1,1)
closeButton.Font = Enum.Font.SourceSansBold
closeButton.TextSize = 23
closeButton.Text = "×"
closeButton.ZIndex = 6
closeButton.Parent = frame
closeButton.Activated:Connect(closeLogger)

local restoreButton = Instance.new("TextButton")
restoreButton.Name = "Restore"
restoreButton.Size = UDim2.fromOffset(44, 44)
restoreButton.Position = UDim2.new(0, 10, 0.5, -22)
restoreButton.BackgroundColor3 = Color3.fromRGB(14, 65, 68)
restoreButton.BackgroundTransparency = 0.08
restoreButton.BorderSizePixel = 0
restoreButton.TextColor3 = Color3.fromRGB(240, 248, 250)
restoreButton.Font = Enum.Font.SourceSansBold
restoreButton.TextSize = 28
restoreButton.Text = "🐼"
restoreButton.ZIndex = 10
restoreButton.Visible = false
restoreButton.Parent = gui

local pandaCorner = Instance.new("UICorner")
pandaCorner.CornerRadius = UDim.new(1, 0)
pandaCorner.Parent = restoreButton

local pandaOutline = Instance.new("UIStroke")
pandaOutline.Color = Color3.fromRGB(210, 214, 225)
pandaOutline.Thickness = 1
pandaOutline.Parent = restoreButton

minimizeButton.Activated:Connect(function()
    frame.Visible = false
    restoreButton.Visible = true
    urlBox:ReleaseFocus()
end)

-- UI-only drag support. Keep the original panel's centered starting position.
local pandaDrag = nil
local pandaSuppressRestoreUntil = 0
local pandaInput = game:GetService("UserInputService")
local pandaDragLinks = {}
local function pandaConnect(signal, callback)
    table.insert(pandaDragLinks, signal:Connect(callback))
end
local function pandaDragHandle(handle, target)
    handle.Active = true
    pandaConnect(handle.InputBegan, function(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
            and input.UserInputType ~= Enum.UserInputType.Touch then return end
        pandaDrag = {input=input, target=target, start=input.Position,
            position=target.Position, moved=false}
    end)
end
pandaDragHandle(title, frame)
pandaDragHandle(restoreButton, restoreButton)
pandaConnect(pandaInput.InputChanged, function(input)
    local drag = pandaDrag
    if not drag then return end
    if drag.input.UserInputType == Enum.UserInputType.Touch then
        if input ~= drag.input then return end
    elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
    local delta = input.Position - drag.start
    if not drag.moved and delta.Magnitude < 6 then return end
    drag.moved = true
    local position = drag.position
    drag.target.Position = UDim2.new(position.X.Scale, position.X.Offset + delta.X,
        position.Y.Scale, position.Y.Offset + delta.Y)
end)
pandaConnect(pandaInput.InputEnded, function(input)
    local drag = pandaDrag
    if not drag then return end
    if input == drag.input or (drag.input.UserInputType == Enum.UserInputType.MouseButton1
        and input.UserInputType == Enum.UserInputType.MouseButton1) then
        if drag.moved and drag.target == restoreButton then
            pandaSuppressRestoreUntil = os.clock() + 0.25
        end
        pandaDrag = nil
    end
end)
pandaConnect(pandaInput.WindowFocusReleased, function()
    pandaDrag = nil
end)
gui.Destroying:Connect(function()
    pandaDrag = nil
    for _, connection in ipairs(pandaDragLinks) do connection:Disconnect() end
end)
restoreButton.Activated:Connect(function()
    if (pandaDrag and pandaDrag.moved) or os.clock() < pandaSuppressRestoreUntil then return end
    frame.Visible = true
    restoreButton.Visible = false
end)

-- Presence reports only. No key presses, clicks, movement, or anti-idle.
do
    local sourceId = "server:" .. tostring(game.JobId)
    if game.JobId == "" then sourceId = "client:" .. HttpService:GenerateGUID(false) end
    local dirty = true
    local lastAttempt = -100
    local wasReady = false
    local urlBefore = nil
    local presenceLabel = Instance.new("TextLabel")
    presenceLabel.BackgroundTransparency = 1
    presenceLabel.TextColor3 = Color3.fromRGB(166, 190, 210)
    presenceLabel.TextSize = 13
    presenceLabel.Font = Enum.Font.SourceSans
    presenceLabel.TextWrapped = true
    presenceLabel.Size = UDim2.new(1, -12, 0, 40)
    presenceLabel.Text = "Status pemain: OFF (aktifkan koneksi dan kirim)."
    ordered(presenceLabel)

    local joined = Players.PlayerAdded:Connect(function() dirty = true end)
    local left = Players.PlayerRemoving:Connect(function() dirty = true end)
    local displayConnections = {}
    local function watch(p)
        if displayConnections[p] then return end
        displayConnections[p] = p:GetPropertyChangedSignal("DisplayName"):Connect(function() dirty = true end)
    end
    for _, p in ipairs(Players:GetPlayers()) do watch(p) end
    local watchJoined = Players.PlayerAdded:Connect(watch)
    local watchLeft = Players.PlayerRemoving:Connect(function(p)
        local connection = displayConnections[p]
        if connection then connection:Disconnect(); displayConnections[p] = nil end
    end)
    gui.Destroying:Connect(function()
        joined:Disconnect(); left:Disconnect(); watchJoined:Disconnect(); watchLeft:Disconnect()
        for _, connection in pairs(displayConnections) do connection:Disconnect() end
    end)

    task.spawn(function()
        while not disposed do
            task.wait(0.5)
            if disposed then break end
            local ready = masterEnabled and enabled and activeUrl ~= nil
            if ready and (not wasReady or urlBefore ~= activeUrl) then dirty = true end
            wasReady = ready
            if not ready then
                presenceLabel.Text = "Status pemain: OFF; laporan lama kedaluwarsa dalam 45 detik."
            elseif (dirty and os.clock() - lastAttempt >= 2) or os.clock() - lastAttempt >= 15 then
                lastAttempt = os.clock()
                dirty = false
                local url = activeUrl
                urlBefore = url
                local roster, seen, identities = {}, {}, {}
                for _, p in ipairs(Players:GetPlayers()) do
                    table.insert(identities, {roblox_user_id=p.UserId, username=p.Name})
                    for _, name in ipairs({p.Name}) do
                        if type(name) == "string" and name ~= "" and not seen[name] then
                            seen[name] = true
                            table.insert(roster, name)
                        end
                    end
                end
                local ok, response = pcall(function()
                    local sender = transport()
                    if not sender then error("Transport tidak tersedia") end
                    return sender({Url = url, Method = "POST", Headers = {["Content-Type"] = "application/json"},
                        Body = HttpService:JSONEncode({type = "presence", source_id = sourceId, players = roster, player_identities = identities})})
                end)
                if disposed then break end
                if ready and enabled and masterEnabled and activeUrl == url then
                    local code = ok and type(response) == "table" and tonumber(response.StatusCode or response.Status) or nil
                    local parsed, report = false, nil
                    if code == 200 and type(response.Body) == "string" then
                        parsed, report = pcall(function() return HttpService:JSONDecode(response.Body) end)
                    end
                    if parsed and type(report) == "table" and report.presence == true then
                        presenceLabel.Text = "Status pemain: laporan server diterima; pembaruan tiap 15 detik."
                    else
                        presenceLabel.Text = "Status pemain: laporan gagal; akan dicoba lagi. Tangkapan memakai antrean terpisah."
                    end
                end
            end
        end
    end)
end

gui.Parent = playerGui

-- Unified observer lives in the connection panel; no separate diagnostic window.
do
-- DNA R9: Aurora + Meteor; shared direct-weld observer for all players.
do
    local diagnosticEnv=getgenv and getgenv() or _G
    if type(diagnosticEnv.DNA_MeteorTextStop)=='function' then
        pcall(diagnosticEnv.DNA_MeteorTextStop)
    end
end
-- Local diagnostic only. Does not identify weather type, send HTTP, or alter scoring.
local Players=game:GetService('Players')
local W=game:GetService('Workspace')
local host=gui
local gui=playerGui
local screen=host
for _,name in ipairs({'DNA_EFFECT_R4','DNA_WEATHER_R5','DNA_WEATHER_R6','DNA_WEATHER_R7'}) do
    local previous=playerGui:FindFirstChild(name)
    if previous then previous:Destroy() end
end
label('Cuaca R9 • Aurora + Meteor • pemantauan berkelanjutan')
local button=Instance.new('TextButton'); button.Size=UDim2.new(1,-12,0,85)
button.TextWrapped=true; button.BackgroundColor3=Color3.fromRGB(45,60,85)
button.TextColor3=Color3.new(1,1,1); button.TextSize=13
ordered(button)
button.Text='Cuaca R9: Aurora + Meteor\nMemantau selama logger dipakai. Semua pemain.\nKlik untuk menghentikan pengamat saja.'
local active=true; local links={}; local tracked=setmetatable({},{__mode='k'})
local queue={}; local head,tail=1,0; local eventNumber=0; local records=0
local function record(kind,text)
    if tail-head>=500 then return end -- bounded console backlog, not lifetime cap
    records=records+1; tail=tail+1
    queue[tail]='[DNA R9] '..os.date('!%Y-%m-%dT%H:%M:%SZ')..' | '..kind..' | '..tostring(text):gsub('[\r\n]',' '):sub(1,1500)
end
-- Temporal correlation is not an authoritative game activation event.
-- Separate state/30-minute locks: Meteor never consumes Aurora's window.
local recentOwners={}
local weatherStates={
    {key='AURORA',label='Aurora Borealis',short='Aurora',payloadType='aurora_activation_candidate',lastAccepted=-10000,lastNoticeAt=-10000},
    {key='METEOR',label='Meteor Shower',short='Meteor',payloadType='meteor_activation_candidate',lastAccepted=-10000,lastNoticeAt=-10000}
}
local pendingAurora={} -- Shared weather delivery only; catch outbox is unchanged.
local function enqueueWeather(state,entry)
    if state.sentNotice==state.at then return end
    local username=entry.text:match('username=([^;]+)')
    local display=entry.text:match('display=([^;]+)')
    if not username or not display then record('WEB_ERROR','Unable to read captured identity'); return end
    if #pendingAurora>=10 then record('WEB_ERROR','Weather delivery queue full'); return end
    state.sentNotice=state.at
    table.insert(pendingAurora,{payload={type=state.payloadType,event_id=HttpService:GenerateGUID(false),username=username,display_name=display,roblox_user_id=entry.id,captured_at=state.epoch,weather=state.label,evidence='weld+event-label'},attemptAt=0,weatherName=state.short})
    record('WEB_QUEUED','Kandidat '..state.short..' '..username..'; menunggu koneksi utama dan kirim ON')
end
local function correlate(state,final)
    if not state.at then return end
    local owners={}; local n=0; local only=nil
    for _,entry in ipairs(recentOwners) do
        if math.abs(entry.time-state.at)<=8 then
            if not owners[entry.id] then owners[entry.id]=true; n=n+1; only=entry end
        end
    end
    local competing=false
    for _,other in ipairs(weatherStates) do
        if other~=state and other.lastLabelAt and math.abs(other.lastLabelAt-state.at)<=8 then competing=true end
    end
    if n==1 and not competing then
        if final then enqueueWeather(state,only) end
        record(state.key..'_CANDIDATE_NOT_CONFIRMED',only.text..'; reason=effect linked within 8 seconds of weather label; NOT authoritative; notice='..state.noticeText)
        if screen.Parent then button.Text='R9 kandidat '..state.short..', BELUM terkonfirmasi\n'..only.id..'\nKlik untuk berhenti' end
    else
        record(state.key..'_UNRESOLVED','linkedPlayersInWindow='..n..'; competingWeather='..tostring(competing)..'; no automatic player attribution')
        if screen.Parent then button.Text='R9 '..state.short..': pemilik belum pasti\nPeriksa log/koreksi manual. Klik untuk berhenti' end
    end
end
local function log(kind,text)
    record(kind,text)
    if kind=='OWNER_LINK' and not text:find('existing=true',1,true) then
        local id=text:match('userId=(%d+)')
        if id then
            table.insert(recentOwners,{id=id,time=os.clock(),text=text})
            if #recentOwners>100 then table.remove(recentOwners,1) end
            for _,state in ipairs(weatherStates) do
                if state.at and os.clock()-state.at<=8 then correlate(state) end
            end
        end
    end
end
local function playerFor(part)
    if not part then return nil end
    for _,p in ipairs(Players:GetPlayers()) do
        if p.Character and part:IsDescendantOf(p.Character) then return p end
    end
end
local function inspect(root,reason)
    if not active or tracked[root] then return end
    eventNumber=eventNumber+1
    local state={number=eventNumber, joints={}, last='',initial=reason=='EXISTING'}; tracked[root]=state
    local function evaluate()
        if not active then return end
        local owners={}; local evidence={}
        for joint in pairs(state.joints) do
            local ok=pcall(function()
                if not joint:IsDescendantOf(root) then return end
                local a,b=joint.Part0,joint.Part1
                local other=nil
                if a and (a==root or a:IsDescendantOf(root)) then other=b
                elseif b and (b==root or b:IsDescendantOf(root)) then other=a end
                local player=playerFor(other)
                if player then
                    owners[player.UserId]=player
                    table.insert(evidence,joint:GetFullName()..' -> '..other:GetFullName())
                end
            end)
            if not ok then log('READ_WARNING','event='..state.number..'; joint unreadable') end
        end
        local count=0; local found=nil
        for _,p in pairs(owners) do count=count+1; found=p end
        local signature=count==1 and tostring(found.UserId) or ('unresolved:'..count)
        if signature==state.last then return end; state.last=signature
        if count==1 then
            local text='event='..state.number..'; username='..found.Name..'; display='..found.DisplayName..'; userId='..found.UserId..'; weatherType=UNKNOWN; existing='..tostring(state.initial)..'; evidence='..table.concat(evidence,'; ')
            log('OWNER_LINK',text)
            button.Text='R7: efek tersambung ke '..found.Name..' ('..found.DisplayName..')\nJenis cuaca UNKNOWN. Klik untuk berhenti.'
        else
            log('OWNER_UNRESOLVED','event='..state.number..'; linkedPlayers='..count..'; weatherType=UNKNOWN')
        end
    end
    local function add(o)
        if not (o:IsA('WeldConstraint') or o:IsA('JointInstance')) or state.joints[o] then return end
        state.joints[o]=true
        table.insert(links,o:GetPropertyChangedSignal('Part0'):Connect(evaluate))
        table.insert(links,o:GetPropertyChangedSignal('Part1'):Connect(evaluate))
        table.insert(links,o.AncestryChanged:Connect(evaluate))
        evaluate()
    end
    log('WEATHER_OBJECT','event='..state.number..'; reason='..reason..'; path='..root:GetFullName())
    table.insert(links,root.DescendantAdded:Connect(function(o) task.defer(function() if active then add(o) end end) end))
    for _,o in ipairs(root:GetDescendants()) do add(o) end
    evaluate()
    -- Recheck endpoints that may be assigned after the object is parented.
    for _,delay in ipairs({0.1,0.5,1,2}) do task.delay(delay,evaluate) end
end
local function safeInspect(o,reason)
    if active and o.Name=='Weather Potion' then
        local ok,err=pcall(inspect,o,reason)
        if not ok then log('ERROR',err) end
    end
end
table.insert(links,W.DescendantAdded:Connect(function(o)
    if o.Name=='Weather Potion' then task.defer(function() safeInspect(o,'NEW') end) end
end))
local textSeen=setmetatable({},{__mode='k'})
local function checkText(text,source)
    if not active then return end
    text=tostring(text):gsub('<[^>]+>',''):gsub('[\r\n]',' ')
    local normalized=text:lower():match('^%s*(.-)%s*$')
    -- Accept only the exact observed notification path AND observed label.
    -- A label alone (including a purchase notice) is never enough: require weld correlation.
    local expected='Players.'..Players.LocalPlayer.Name..'.PlayerGui.Text Notifications.Frame.EventTile.TextFrame.Label'
    if source~=expected then return end
    local state=nil
    for _,candidate in ipairs(weatherStates) do
        if normalized==candidate.label:lower() then state=candidate; break end
    end
    if not state then return end
    local now=os.clock()
    if now-state.lastNoticeAt<12 then return end
    state.lastNoticeAt=now; state.lastLabelAt=now
    log(state.key..'_EVENT_LABEL',source..' | '..text)
    if now-state.lastAccepted<1800 then return end -- merchant-reported per-weather window
    state.lastAccepted=now
    state.at=now; state.epoch=os.time(); state.noticeText=text
    log(state.key..'_START_TEXT',source..' | '..text)
    correlate(state)
    local thisNotice=state.at
    task.delay(8.2,function() if active and state.at==thisNotice then correlate(state,true) end end)
end
local function watchText(o)
    if textSeen[o] or o:IsDescendantOf(host) then return end
    if not (o:IsA('TextLabel') or o:IsA('TextButton') or o:IsA('TextBox')) then return end
    textSeen[o]=true
    -- Ignore initial text: it may be an old announcement. Observe changes only.
    table.insert(links,o:GetPropertyChangedSignal('Text'):Connect(function()
        checkText(o.Text,o:GetFullName())
    end))
end
for _,o in ipairs(gui:GetDescendants()) do watchText(o) end
 table.insert(links,gui.DescendantAdded:Connect(function(o)
    task.defer(function()
        if not active or not o.Parent or o:IsDescendantOf(host) then return end
        watchText(o)
        if o:IsA('TextLabel') or o:IsA('TextButton') then checkText(o.Text,o:GetFullName()) end
    end)
end))
local chat=game:GetService('TextChatService')
table.insert(links,chat.MessageReceived:Connect(function(message)
    -- Player-authored chat cannot establish a weather announcement.
    if message.TextSource==nil then checkText(message.Text,'SYSTEM_CHAT') end
end))
log('START','Aurora + Meteor. All players. Direct weld ownership + exact observed weather labels. Temporal candidates ONLY, not authoritative activation. No scoring changes. No observer timeout. Per-weather duration/lock=1800sec. Web delivery requires connection+send ON.')
local folder=W:FindFirstChild('CosmeticFolder')
if folder then for _,o in ipairs(folder:GetDescendants()) do safeInspect(o,'EXISTING') end end
local function stop()
    if not active then return end
    log('STOP','weatherObjects='..eventNumber..'; records='..records..'; pengamatan dihentikan manual atau logger ditutup')
    active=false
    for _,c in ipairs(links) do c:Disconnect() end
end
button.Activated:Connect(function()
    stop(); button.Text='Pengamatan dihentikan. Koneksi rekap tetap berjalan.\nMuat ulang logger untuk sesi pengamatan baru.'; button.Active=false
end)
screen.Destroying:Connect(stop)
task.spawn(function()
    while active and not disposed do
        task.wait(60)
        if disposed or not active then break end
        for i=#links,1,-1 do
            if not links[i].Connected then table.remove(links,i) end
        end
    end
end)
-- No ten-minute timeout. This worker lives until the shared logger GUI is destroyed.
task.spawn(function()
    while not disposed and screen.Parent do
        task.wait(2)
        if disposed or not screen.Parent then break end
        for i=#pendingAurora,1,-1 do
            local job=pendingAurora[i]
            if os.time()-job.payload.captured_at>120 then
                record('WEB_EXPIRED','Kandidat tidak terkirim dalam 120 detik; periksa koneksi. Tidak dikirim sebagai aktivasi baru.')
                table.remove(pendingAurora,i)
            elseif masterEnabled and enabled and activeUrl and os.clock()-job.attemptAt>=5 then
                job.attemptAt=os.clock()
                local url=activeUrl
                local ok,response=pcall(function()
                    local sender=transport(); if not sender then error('Transport tidak tersedia') end
                    return sender({Url=url,Method='POST',Headers={['Content-Type']='application/json'},Body=HttpService:JSONEncode(job.payload)})
                end)
                local decoded,body=false,nil
                if ok and type(response)=='table' and tonumber(response.StatusCode or response.Status)==200 and type(response.Body)=='string' then
                    decoded,body=pcall(function() return HttpService:JSONDecode(response.Body) end)
                end
                if decoded and type(body)=='table' and ((job.payload.type=='aurora_activation_candidate' and body.aurora_received) or (job.payload.type=='meteor_activation_candidate' and body.meteor_received)) then
                    record('WEB_ACCEPTED',job.weatherName..': '..(body.player_name and ('Nama rekap='..body.player_name..'; conflict='..tostring(body.conflict)) or 'Nama belum cocok/duplikat; periksa penanda cuaca di web'))
                    if screen.Parent then button.Text=job.weatherName..': laporan diterima web\n'..tostring(body.player_name or 'Periksa penanda cuaca di web')..'\nPemantauan tetap aktif. Klik untuk berhenti.' end
                    table.remove(pendingAurora,i)
                else record('WEB_RETRY','Laporan belum diterima; coba lagi. Antrean tangkapan tidak diubah.') end
            end
        end
    end
end)
task.spawn(function()
    while not disposed and (active or head<=tail) do
        for _=1,10 do
            if head>tail then break end
            print(queue[head]); queue[head]=nil; head=head+1
        end
        if head>tail then queue={}; head=1; tail=0 end
        task.wait(0.1)
    end
end)

end
