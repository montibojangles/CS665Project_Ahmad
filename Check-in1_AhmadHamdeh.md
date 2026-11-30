# CS665 Check-in 1

## Problem Definition and Mobile Scope: 

    I have recently developed an addiction for competitive card games, more specifically, a game called Riftbound. Riftbound is a game very similar to the more popular 'Magic' card game title, but utilizes the League of Legends IP. What better way to feed into this new hobby then by overlapping the technical skills gained through my overpriced education.

    My plan is to build a competitive play stat tracker. The app will allow the user to track deck metrics and performance. This data can then be used to better refine deck building choices, or make more informed decisions on the local 'meta'. When building decks or making changes, i often just go with what feels right per my experience, but with some meaningful statistics behind my decisions, i can be more confident in what choices i make in a competitive setting.

    The target platform will be android and the design stack is TBD.

## Initial Database Design and Mechanics:
    The initial design will be based on tracking competitive best of 3 games/matches. Each Match can have at minnimum two games and at most 3. 

    **Table 1: Games**
    many to 1 relationship with matches

    | Column               | Type                    | Notes        |
    |--------              |------                   |-------       |--
    | gameID               |INT                      | PrimaryKey   | NOT NULL
    | Result               |ENUM('win','lose','draw')|              | NOT NULL
    | cards_Side_Boarded   |TINYINT                  |min(0),max(10)| can be NULL
    | starting_hand_quality|TINYINT                  | scale of 1-10| can be NULL

    Will likely expand on this depending on what more information i think is valuable and what information i am likely to remember after a game and able to put into the app.

    **Table 2: Matches** 
    one to one relation with deck table
    one to many relation with games table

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

    **Table 3: Decks**
    This one is a work in progress. I need to decide on how deep i want to go into defining the decks and cards. The major deciding factor on this is time and commitment. If it is too difficult and time consumming to maintain a database on all existing cards then creating a general idea of decks may be beneficial. I will be looking for an online API i can pull from maybe but after i figure that out, i will revisit how i want to build this table.

    For now, i know i want to make DeckID a composite key containing the deck legend and the version of the deck. So everytime the user edits the deck, a new deck id is generated using that version name.

    Example query for win rate of a deck:
    SELECT deckID, COUNT(matchID) as total_matches, sum (CASE WHEN Result = 'win' THEN 1 ELSE 0 END) AS matches_won, ROUND((SUM(CASE WHEN Result = 'win' THEN 1 ELSE 0 END)/COUNT(matchID)) * 100,  2) AS win_rate_percentage
    FROM Matches
    GROUP BY deckID
    ORDER BY win_rate_percentage DESC;



## AI Utilization Plan:

Agents: Gemini and claude

My use cases for AI are as follows:
    - Questions on theory
        -e.g Can you explain to me how to properly create/maintain a composite key and what its use cases are 
    - Questions on syntax
        -e.g how would i write "(sudo code)" in this language
    - Research
        - if i do use it for research i always check its sources or look into its suggestions.
            -e.g Can you suggest to me tech stack options for building a SQL database for an android app
    - Checking my work for errors
        -e.g I am getting an error here "(segment of code)" can you tell me why
    - Simple tedious code edits
        -e.g  can you wrap this in a try/except block, can you modularize that function, etc.