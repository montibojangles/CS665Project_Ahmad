# CS665 Check-in 2

Step-by-Step Normalization Demonstration: Walk me through how you normalize your database up to 3rd Normal Form (3NF). Please include the intermediate steps (1NF and 2NF) so I can see your progression. To make sure everything is working as intended, keep your sample data values and facts consistent throughout the steps—this helps demonstrate that breaking down the tables doesn't lose any information or change your schema's core purpose!

Initial design:

    **Table 1: Games**
    many to 1 relationship with matches

    | Column               | Type                    | Notes        |
    |--------              |------                   |-------       |--
    | gameID               |INT                      | PrimaryKey   | NOT NULL
    | Result               |ENUM('win','lose','draw')|              | NOT NULL
    | cards_Side_Boarded   |TINYINT                  |min(0),max(10)| can be NULL
    | starting_hand_quality|TINYINT                  | scale of 1-10| can be NULL


    **Table 2: Matches** 
    | Column          | Type                    | Notes      |
    |-----------------|                         |            |--
    | matchID         | INT                     | primary Key| NOT NULL
    | game1ID         | INT                     | Foreign Key| NOT NULL
    | game2ID         | INT                     | Foreign Key| NOT NULL
    | game3ID         | INT                     | Foreign Key| Can be NULL
    | Result          |ENUM('win','lose','draw')|            | NOT NULL
    | deckID          |VARCHAR(N)               | Foreign Key| Can be NULL
    | opponent_legend |VARCHAR(N)               |            | Can be NULL      
    | opponent_arctype|VARCHAR(N)               |            | Can be NULL

After learning about normalization i was able to point out some obvious violations in my initial design.

1NF violation:
(game1,game2,game3) i have repeating information across multiple columns which is a 1NF violation.
the gameIDs could get mixed up without any restrictions and this could cause chaos within the databse.
game1 and game2 ID were NOT null so they both had to exist before a match could exist but a game entry alone is not legible without a match entry. This created a circular dependency issue.

The fix: move the relationship to the child.

games (
  id        INT PRIMARY KEY,
  match_id  INT NOT NULL REFERENCES matches (id) ON DELETE CASCADE,
  game_no   TINYINT NOT NULL,
  UNIQUE (match_id, game_no),
  CHECK (game_no BETWEEN 1 AND 3)
)

2NF partial dependencies:
While my initial design of the two primary tables did not have any 2NF violations, I had to apply the 2NF rules when designing the deck and card tables.
I had initally planned to make deck version tables with a composite key of various deck elements. Avoiding partial dependencies, this is the current draft:

#use: primary deck identifier
decks (
  id           INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name         VARCHAR(80)  NOT NULL,
  created_at   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_archived  BOOLEAN      NOT NULL DEFAULT FALSE,
  UNIQUE KEY uq_decks_name (name)
)

#use: deck version tracking 
deck_versions (
  id                INT UNSIGNED      NOT NULL AUTO_INCREMENT PRIMARY KEY,
  deck_id           INT UNSIGNED      NOT NULL,
  version_no        INT UNSIGNED      NOT NULL,
  character_id      SMALLINT UNSIGNED NOT NULL,
  legend_card_id    INT UNSIGNED      NOT NULL,
  champion_card_id  INT UNSIGNED      NOT NULL,
  notes             TEXT              NULL,
  created_at        DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP,

)

#use: deck change information holder
deck_version_cards (
  deck_version_id  INT UNSIGNED     NOT NULL,
  card_id          INT UNSIGNED     NOT NULL,
  zone_id          TINYINT UNSIGNED NOT NULL,
  quantity         TINYINT UNSIGNED NOT NULL,

  PRIMARY KEY (deck_version_id, card_id, zone_id),
)

#use: card data holder
cards (
  id                INT UNSIGNED      NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name              VARCHAR(100)      NOT NULL,
  card_type_id      TINYINT UNSIGNED  NOT NULL,
  supertype_id      TINYINT UNSIGNED  NULL,   -- NULL = no supertype (most cards)
  character_id      SMALLINT UNSIGNED NULL,   -- NULL = not a character card
  set_code          VARCHAR(10)       NULL,
  collector_number  VARCHAR(10)       NULL,
  energy_cost       TINYINT UNSIGNED  NULL,
  might             TINYINT UNSIGNED  NULL,
  rules_text        TEXT              NULL,
  is_legend         BOOLEAN           NOT NULL DEFAULT FALSE,
  is_champion       BOOLEAN           NOT NULL DEFAULT FALSE,
  is_user_created   BOOLEAN           NOT NULL DEFAULT FALSE,
  created_at        DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP,
)

3NF Transitive dependencies:
I ran into this issue with Match results. The match results are dependent on game results, thus the results can be derived. So the i removed that value from the table to resolve the violation.
Here is the updated table:

matches (
  id               INT UNSIGNED      NOT NULL AUTO_INCREMENT PRIMARY KEY,
  deck_version_id  INT UNSIGNED      NOT NULL,
  archetype_id     SMALLINT UNSIGNED NULL,          -- NULL = unknown
  opponent_note    VARCHAR(200)      NULL,          -- free-text 
  event_id         INT UNSIGNED      NULL,          -- NULL = casual / testing / competitive
  round_no         TINYINT UNSIGNED  NULL,
  played_at        DATETIME          NOT NULL,
)

The Problem-Solving Journey: Map out the functional dependencies in your data, and share some examples of insertion, deletion, or update anomalies you encountered in your early designs. Then, explain how your final 3NF structure resolves them. Please include a brief reflection on your troubleshooting process. I value seeing the mental effort and how you worked through the challenges to untangle the design just as much as the final diagram itself.

insertion anomalie:
Prior to the change, a match could not be recorded until 2 games occured. if a game cannot be created without a match and a match cannot be created without two games, then we are stuck. This was resolved by removing game ids from matchs, and leave the connection to the child.

deletion anomalie:
deleting a match can leave games without a parent to point to. Proper cleanup should not leave behind data like this. we will use 'ON DELETE CASCADE' and proper dependencies ordering to make sure clean up occurs properly.

update anomalie:
updating a deck would change what was played in previous matches. This should not be possible and loses us valuable information. this happened because matches referenced decks directly. we split decks and deck versions, so matches refrence deck versions to prevent this.

My trouble shooting process. After my initial design i did work on this project for a while. Then after learning about normalization i revisited and applied those rules to my current table and continued adding more tables to round out the design. I used a sample deck i pulled off of online databases and pushed in through some of my tables and also made some mock data for games and matches. Finally with the assistance of AI i learned about table constraints and proper data cleanup practices. 
