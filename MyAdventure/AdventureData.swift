//
//  AdventureData.swift
//  MyAdventure
//
//  Created by user289249 on 2/5/26.
//

import Foundation

enum AdventureData {
    static let startID = "start"

    static let nodes: [String: AdventureNode] = [

        // Layer 1
        "start": AdventureNode(
            id: "start",
            story: "🧜‍♀️ Mermaid Quest\n\nYou wake on the shore holding a glowing pearl. Ahead: a moonlit reef and a wrecked ship half-buried in sand.\n\nWhere do you go?",
            choices: [
                Choice(text: "Swim to the moonlit reef", destinationID: "reef"),
                Choice(text: "Search the wrecked ship", destinationID: "ship")
            ],
            isEnding: false,
            endingSuccess: nil
        ),

        // Layer 2
        "reef": AdventureNode(
            id: "reef",
            story: "🌙 The reef hums with magic.\nA sea turtle guardian blocks a cave entrance.\nA school of fish forms an arrow deeper into the reef.",
            choices: [
                Choice(text: "Ask the turtle for guidance", destinationID: "turtle"),
                Choice(text: "Follow the fish arrow", destinationID: "fishArrow"),
                Choice(text: "Slip into the cave anyway", destinationID: "caveFail")
            ],
            isEnding: false,
            endingSuccess: nil
        ),

        "ship": AdventureNode(
            id: "ship",
            story: "⚓️ The ship creaks as waves slap the hull.\nYou find a sealed captain’s log and a compass that still twitches toward open sea.",
            choices: [
                Choice(text: "Open the captain’s log", destinationID: "log"),
                Choice(text: "Follow the compass to sea", destinationID: "compass")
            ],
            isEnding: false,
            endingSuccess: nil
        ),

        // Layer 3
        "turtle": AdventureNode(
            id: "turtle",
            story: "🐢 The turtle speaks:\n“The pearl is a key. Prove your kindness.”\nIt points to a tangled net trapping a dolphin.",
            choices: [
                Choice(text: "Free the dolphin first", destinationID: "dolphinSuccess"),
                Choice(text: "Demand passage now", destinationID: "turtleFail")
            ],
            isEnding: false,
            endingSuccess: nil
        ),

        "fishArrow": AdventureNode(
            id: "fishArrow",
            story: "🐠 You enter a glowing kelp forest.\nSomething sparkles below… and a low growl echoes from the shadows.",
            choices: [
                Choice(text: "Grab the sparkling object", destinationID: "tridentSuccess"),
                Choice(text: "Hide and observe first", destinationID: "observeFail")
            ],
            isEnding: false,
            endingSuccess: nil
        ),

        "log": AdventureNode(
            id: "log",
            story: "📜 The log reveals a riddle:\n“Where waves kiss stone, the pearl opens the throne.”\nYou spot tide cliffs where water crashes against rock.",
            choices: [
                Choice(text: "Go to the tide cliffs", destinationID: "cliffsSuccess"),
                Choice(text: "Keep searching the ship", destinationID: "shipFail")
            ],
            isEnding: false,
            endingSuccess: nil
        ),

        "compass": AdventureNode(
            id: "compass",
            story: "🧭 The compass pulls toward a whirlpool…\nbut also points faintly toward calm waters beyond it.",
            choices: [
                Choice(text: "Brave the whirlpool", destinationID: "whirlpoolFail"),
                Choice(text: "Take the calm-water route", destinationID: "calmSuccess")
            ],
            isEnding: false,
            endingSuccess: nil
        ),

        // Endings
        "dolphinSuccess": AdventureNode(
            id: "dolphinSuccess",
            story: "✨ You free the dolphin!\nIt chirps happily and nudges the pearl.\nThe turtle grants passage.\n\n✅ SUCCESS:\nThe pearl unlocks a hidden chamber of treasure. You become Guardian of the Moonlit Reef.",
            choices: [],
            isEnding: true,
            endingSuccess: true
        ),

        "tridentSuccess": AdventureNode(
            id: "tridentSuccess",
            story: "🔱 You snatch the sparkling object—an ancient trident!\nThe shadows retreat.\nA doorway appears in the kelp.\n\n✅ SUCCESS:\nYou unlock the Sea Throne and restore balance to the reef.",
            choices: [],
            isEnding: true,
            endingSuccess: true
        ),

        "cliffsSuccess": AdventureNode(
            id: "cliffsSuccess",
            story: "🌊 At the tide cliffs, waves reveal a hidden archway.\nThe pearl shines and opens a path behind a waterfall.\n\n✅ SUCCESS:\nYou discover the Pearl Vault and escape with legendary treasure.",
            choices: [],
            isEnding: true,
            endingSuccess: true
        ),

        "calmSuccess": AdventureNode(
            id: "calmSuccess",
            story: "🌤️ You follow calm waters to a glowing sandbar.\nThe pearl lifts into the air and forms a safe portal home.\n\n✅ SUCCESS:\nYou return with a blessing that brings luck to your kingdom.",
            choices: [],
            isEnding: true,
            endingSuccess: true
        ),

        "caveFail": AdventureNode(
            id: "caveFail",
            story: "🕳️ The cave rejects you.\nCurrents slam the entrance shut.\n\n❌ FAIL:\nThe reef seals its secrets from you forever.",
            choices: [],
            isEnding: true,
            endingSuccess: false
        ),

        "turtleFail": AdventureNode(
            id: "turtleFail",
            story: "🐢 The turtle’s eyes narrow.\n“Kindness first.”\nThe reef current pushes you away.\n\n❌ FAIL:\nYou are banished from the Moonlit Reef.",
            choices: [],
            isEnding: true,
            endingSuccess: false
        ),

        "observeFail": AdventureNode(
            id: "observeFail",
            story: "👀 You wait too long.\nA predator lunges from the shadows.\nYou drop the pearl in panic.\n\n❌ FAIL:\nWithout the pearl, the quest ends here.",
            choices: [],
            isEnding: true,
            endingSuccess: false
        ),

        "shipFail": AdventureNode(
            id: "shipFail",
            story: "⚠️ The ship shifts.\nA wave crashes through the hull and sweeps the pearl away.\n\n❌ FAIL:\nThe ocean claims the key to the treasure.",
            choices: [],
            isEnding: true,
            endingSuccess: false
        ),

        "whirlpoolFail": AdventureNode(
            id: "whirlpoolFail",
            story: "🌀 The whirlpool is stronger than it looks.\nThe compass spins wildly.\n\n❌ FAIL:\nThe sea swallows your adventure.",
            choices: [],
            isEnding: true,
            endingSuccess: false
        )
    ]
}

