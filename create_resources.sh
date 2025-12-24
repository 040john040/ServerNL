#!/bin/bash

# Lijst van alle resources
declare -a RESOURCES=(
    # Core
    "nl-core:core"
    "nl-database:core"
    "nl-multicharacter:core"
    "nl-spawn:core"
    
    # Economie
    "nl-economie:economie"
    "nl-bank:economie"
    "nl-pinautomaat:economie"
    "nl-bedrijven:economie"
    "nl-belasting:economie"
    "nl-loonstrook:economie"
    "nl-facturen:economie"
    
    # Management
    "nl-identity:management"
    "nl-hud:ui"
    "nl-scoreboard:ui"
    "nl-admin:management"
    "nl-whitelist:management"
    "nl-logs:management"
    "nl-anticheat:management"
    
    # Inventaris
    "nl-inventory:gameplay"
    "nl-items:gameplay"
    "nl-crafting:gameplay"
    "nl-weapons:gameplay"
    
    # Shops
    "nl-shops:shops"
    "nl-supermarkt:shops"
    "nl-kleding:shops"
    "nl-247:shops"
    "nl-liquorstore:shops"
    "nl-gunstore:shops"
    "nl-hardwarestore:shops"
    "nl-kledingwinkel:shops"
    "nl-juwelier:shops"
    "nl-autowinkel:shops"
    "nl-restaurant:shops"
    "nl-bar:shops"
    "nl-kapper:shops"
    "nl-tattoo:shops"
    "nl-elektronicawinkel:shops"
    "nl-meubelwinkel:shops"
    "nl-dierenwinkel:shops"
    "nl-bloemenwinkel:shops"
    "nl-speelgoedwinkel:shops"
    "nl-sportwinkel:shops"
    "nl-boekwinkel:shops"
    
    # Voertuigen
    "nl-garage:vehicles"
    "nl-vehicles:vehicles"
    "nl-cardealer:vehicles"
    "nl-voertuigbelasting:vehicles"
    "nl-apk:vehicles"
    "nl-benzine:vehicles"
    "nl-carwash:vehicles"
    "nl-modshop:vehicles"
    "nl-cruise-control:vehicles"
    "nl-seatbelt:vehicles"
    "nl-trunk:vehicles"
    "nl-keys:vehicles"
    "nl-carlock:vehicles"
    "nl-carmenu:vehicles"
    "nl-fuel-hud:vehicles"
    "nl-handling:vehicles"
    "nl-damage:vehicles"
    "nl-engine-damage:vehicles"
    "nl-visual-damage:vehicles"
    "nl-wheel-damage:vehicles"
    "nl-rental-car:vehicles"
    "nl-rental-boot:vehicles"
    "nl-rental-fiets:vehicles"
    "nl-rental-scooter:vehicles"
    
    # Woningen
    "nl-housing:housing"
    "nl-appartement:housing"
    "nl-hypotheek:housing"
    "nl-makelaar:housing"
    "nl-furniture:housing"
    "nl-storage:housing"
    "nl-hotel:housing"
    "nl-motel:housing"
    "nl-camping:housing"
    
    # Jobs Legaal
    "nl-jobs:jobs"
    "nl-politie:emergency"
    "nl-ambulance:emergency"
    "nl-anwb:emergency"
    "nl-taxi:jobs"
    "nl-vuilnisman:jobs"
    "nl-bouwvakker:jobs"
    "nl-mijnwerker:jobs"
    "nl-boswachter:jobs"
    "nl-visser:jobs"
    "nl-slager:jobs"
    "nl-bakker:jobs"
    "nl-autohandelaar:jobs"
    "nl-schilder:jobs"
    "nl-loodgieter:jobs"
    "nl-elektricien:jobs"
    "nl-treinmachinist:jobs"
    "nl-buschauffeur:jobs"
    "nl-piloot:jobs"
    "nl-haven-werker:jobs"
    "nl-ober:jobs"
    "nl-barman:jobs"
    "nl-receptionist:jobs"
    "nl-beveiliging:jobs"
    "nl-schoonmaker:jobs"
    "nl-tuinman:jobs"
    "nl-journalist:jobs"
    "nl-fotograaf:jobs"
    "nl-cameraman:jobs"
    "nl-dj:jobs"
    "nl-dealer-casino:jobs"
    "nl-parkeer-wachter:jobs"
    "nl-metro-bestuurder:jobs"
    
    # Politie
    "nl-politie-mdt:emergency"
    "nl-politie-dispatch:emergency"
    "nl-politie-bewijs:emergency"
    "nl-politie-boetes:emergency"
    "nl-politie-celstraf:emergency"
    "nl-politie-wapenkluis:emergency"
    "nl-politie-garage:emergency"
    "nl-politie-camera:emergency"
    "nl-politie-kenteken:emergency"
    "nl-politie-inbeslagname:emergency"
    
    # Ambulance
    "nl-ambulance-mdt:emergency"
    "nl-ziekenhuis:emergency"
    "nl-pharmacy:emergency"
    "nl-doodsysteem:emergency"
    "nl-revive:emergency"
    "nl-dokterstas:emergency"
    
    # ANWB
    "nl-anwb-dispatch:emergency"
    "nl-sleepwagen:emergency"
    "nl-pechmelding:emergency"
    "nl-bandenpech:emergency"
    
    # Communicatie
    "nl-chat:gameplay"
    "nl-voice:gameplay"
    "nl-phone:gameplay"
    "nl-meldkamer:emergency"
    "nl-twitter:gameplay"
    "nl-advertenties:gameplay"
    "nl-mail:gameplay"
    "nl-instagram:gameplay"
    "nl-tiktok:gameplay"
    "nl-youtube-rp:gameplay"
    "nl-twitch-rp:gameplay"
    
    # Status
    "nl-status:gameplay"
    "nl-honger-dorst:gameplay"
    "nl-stress:gameplay"
    "nl-conditie:gameplay"
    "nl-ziekte:gameplay"
    
    # Illegaal
    "nl-drugsdealer:illegal"
    "nl-wapens-dealer:illegal"
    "nl-heling:illegal"
    "nl-witwassen:illegal"
    "nl-drugs-wiet:illegal"
    "nl-drugs-coke:illegal"
    "nl-drugs-meth:illegal"
    "nl-drugs-xtc:illegal"
    "nl-wietplantage:illegal"
    "nl-drugslab:illegal"
    "nl-wapenfabriek:illegal"
    "nl-inbraak-huis:illegal"
    "nl-inbraak-winkel:illegal"
    "nl-overval-winkel:illegal"
    "nl-overval-juwelier:illegal"
    "nl-overval-bank:illegal"
    "nl-overval-fleeca:illegal"
    "nl-overval-pacific:illegal"
    "nl-autodieftal:illegal"
    "nl-choppen:illegal"
    "nl-hacking:illegal"
    "nl-lockpick:illegal"
    "nl-graffiti:illegal"
    "nl-straatrace:illegal"
    "nl-zwartrijden:illegal"
    "nl-vandalisme:illegal"
    "nl-kidnapping:illegal"
    "nl-gijzeling:illegal"
    "nl-afpersing:illegal"
    
    # Activiteiten
    "nl-hunting:gameplay"
    "nl-fishing:gameplay"
    "nl-mining:gameplay"
    "nl-farming:gameplay"
    "nl-wiet-plukken:illegal"
    "nl-drugsrun:illegal"
    "nl-vuilnis-route:jobs"
    "nl-postbezorger:jobs"
    "nl-koerier:jobs"
    
    # Gameplay
    "nl-emotes:gameplay"
    "nl-carry:gameplay"
    "nl-tackle:gameplay"
    "nl-pointing:gameplay"
    "nl-handsup:gameplay"
    "nl-cuff:gameplay"
    "nl-blindfold:gameplay"
    "nl-rope:gameplay"
    "nl-carrypeople:gameplay"
    "nl-drag:gameplay"
    "nl-animaties:gameplay"
    "nl-parachute:gameplay"
    "nl-diving:gameplay"
    "nl-yoga:gameplay"
    "nl-fitness:gameplay"
    "nl-dansen:gameplay"
    "nl-karaoke:gameplay"
    
    # Targeting & Interactie
    "nl-targeting:gameplay"
    "nl-doorlock:gameplay"
    "nl-elevator:gameplay"
    "nl-atm-locations:economie"
    "nl-interactions:gameplay"
    "nl-progressbar:ui"
    
    # Racing
    "nl-racing:gameplay"
    "nl-race-creator:gameplay"
    "nl-race-leaderboard:gameplay"
    
    # Gangs
    "nl-gangs:illegal"
    "nl-territories:illegal"
    "nl-gang-wars:illegal"
    "nl-gang-garage:illegal"
    "nl-gang-storage:illegal"
    
    # Overheid
    "nl-gemeente:jobs"
    "nl-rechtbank:jobs"
    "nl-advocaat:jobs"
    "nl-rechter:jobs"
    "nl-officier:jobs"
    
    # Speciale Voertuigen
    "nl-helicopter:vehicles"
    "nl-boot:vehicles"
    "nl-vliegtuig:vehicles"
    "nl-fiets:vehicles"
    "nl-motor:vehicles"
    
    # Casino & Entertainment
    "nl-casino:gameplay"
    "nl-blackjack:gameplay"
    "nl-roulette:gameplay"
    "nl-slots:gameplay"
    "nl-paardenrace:gameplay"
    "nl-bingo:gameplay"
    
    # Systemen
    "nl-weather:gameplay"
    "nl-time:gameplay"
    "nl-notify:ui"
    "nl-textui:ui"
    "nl-menuapi:ui"
    "nl-skillbar:ui"
    "nl-minigames:gameplay"
    "nl-dispatch-systeem:emergency"
    "nl-radio:gameplay"
    "nl-megaphone:emergency"
    "nl-evidence:emergency"
    "nl-news:gameplay"
    "nl-camera:gameplay"
    
    # Winkel Management
    "nl-winkel-management:shops"
    "nl-voorraad:shops"
    "nl-bestelling:shops"
    "nl-leverancier:shops"
    
    # Extra Economie
    "nl-aandelen:economie"
    "nl-crypto:economie"
    "nl-vastgoed:economie"
    "nl-verzekering:economie"
    "nl-lening:economie"
    
    # Rijschool
    "nl-rijschool:jobs"
    "nl-theorie-examen:jobs"
    "nl-praktijk-examen:jobs"
    "nl-vergunningen:management"
    "nl-rijbewijs:management"
    "nl-vaarvergunning:management"
    "nl-vliegbrevet:management"
    "nl-wapenverlof:management"
    
    # Parkeren
    "nl-parking-meter:vehicles"
    "nl-parking-ticket:vehicles"
    "nl-parking-enforcement:vehicles"
    "nl-impound:vehicles"
    
    # Extra
    "nl-billboards:gameplay"
    "nl-radio-stations:gameplay"
    "nl-achievement:ui"
    "nl-leaderboards:ui"
    "nl-statistics:ui"
    "nl-playtime:ui"
    "nl-level-systeem:gameplay"
    "nl-reports:management"
    "nl-ticket-systeem:management"
    "nl-support:management"
    "nl-performance:core"
    "nl-queue:core"
    "nl-loading-screen:ui"
    "nl-karakterselectie:core"
    
    # MLO's (Map Locaties)
    "nl-politiebureau-mlo:maps"
    "nl-ziekenhuis-mlo:maps"
    "nl-bank-mlo:maps"
    "nl-casino-mlo:maps"
    "nl-appartement-mlo:maps"
    "nl-huizen-mlo:maps"
    "nl-winkels-mlo:maps"
    "nl-restaurant-mlo:maps"
    
    # Events
    "nl-kerst-event:events"
    "nl-nieuwjaar-event:events"
    "nl-pasen-event:events"
    "nl-koningsdag-event:events"
    "nl-halloween-event:events"
    "nl-valentijn-event:events"
    
    # Diensten
    "nl-reclamebureau:jobs"
    "nl-evenementenbureau:jobs"
    "nl-verhuisbedrijf:jobs"
    "nl-schoonmaakbedrijf:jobs"
    "nl-cateringbedrijf:jobs"
    
    # Ambient
    "nl-randomevents:gameplay"
    "nl-npc-scenarios:gameplay"
    "nl-ambient-sounds:gameplay"
    "nl-realistisch-weer:gameplay"
    "nl-verkeer-ai:gameplay"
    
    # Server
    "nl-restart-warning:core"
    "nl-combatlog:management"
    "nl-server-info:ui"
    "nl-changelog:ui"
    "nl-regels:ui"
    "nl-vip-systeem:economie"
    "nl-donatie:economie"
    "nl-premium-garage:vehicles"
    "nl-premium-kleding:shops"
)

# Maak directories en fxmanifest.lua voor elke resource
for item in "${RESOURCES[@]}"; do
    IFS=':' read -r resource category <<< "$item"
    
    dir="resources/[$category]/$resource"
    mkdir -p "$dir"
    mkdir -p "$dir/client"
    mkdir -p "$dir/server"
    mkdir -p "$dir/shared"
    
    # Maak fxmanifest.lua
    cat > "$dir/fxmanifest.lua" << EOF
fx_version 'cerulean'
game 'gta5'

author 'NL Roleplay Team'
description 'Nederlandse Roleplay Server - $resource'
version '1.0.0'

lua54 'yes'

shared_scripts {
    '@nl-core/shared/main.lua',
    'config.lua'
}

client_scripts {
    'client/*.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/*.lua'
}
EOF

    # Maak basis config.lua
    cat > "$dir/config.lua" << EOF
Config = {}

-- $resource configuratie
Config.Enabled = true
Config.Debug = false
EOF

    # Maak basis client/main.lua
    cat > "$dir/client/main.lua" << EOF
-- $resource Client
local NLCore = exports['nl-core']:GetCoreObject()

CreateThread(function()
    print('^2[${resource}]^0 Client geladen')
end)
EOF

    # Maak basis server/main.lua
    cat > "$dir/server/main.lua" << EOF
-- $resource Server
local NLCore = exports['nl-core']:GetCoreObject()

CreateThread(function()
    print('^2[${resource}]^0 Server geladen')
end)
EOF
    
    echo "✓ Created $resource in [$category]"
done

echo ""
echo "========================================="
echo "Alle resources aangemaakt!"
echo "Totaal: ${#RESOURCES[@]} resources"
echo "========================================="
