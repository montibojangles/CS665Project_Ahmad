

Focus: Object-Relational Mapping (ORM), APIs, application architecture, front-end validation, testing, and overcoming abstraction roadblocks.

Deliverables:

Application Integration and Front-End Integrity: It is time to connect your normalized database to your mobile application's higher-level interface! I'd like to see you implement the ORM or API layer and demonstrate how it interacts with your database to bring your app's core features to life. As part of this integration, please include front-end integrity and validation measures—such as catching invalid inputs before they reach the database—to ensure your app handles data securely and gracefully.

Testing and Demo Video: To show off your hard work, please record a demo video of your application working on either an iOS or Android device (or simulator). Along with the video, I'd like you to define a set of required test cases that cover your app's core functionalities. Please use these exact test cases to guide your demo video, walking me through how your app validates inputs and processes data step-by-step.

Overcoming Abstraction Roadblocks: High-level frameworks are incredibly helpful, but they can sometimes hide database errors or generate inefficient queries behind the scenes. Please isolate and share a specific roadblock where this happened during your development. Walk me through how you bypassed the abstraction layer to dig into and debug the underlying SQL. Documenting this troubleshooting process helps demonstrate your long-term problem-solving mastery and self-reliance—which I value much more than just seeing a perfectly functioning application layer!


transaction log commmand:
$adb = "$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe"; & $adb logcat -c; & $adb logcat -s RiftboundSQL -v raw | Where-Object { $_ -notmatch 'room_table_modification_log' }

test cases:
1. import deck
2. champion legend enforcement, change champion to get denial
3. runes match legend domain
4. main deck total, go below 40
5. game win enforcement attempt to add 3 wins in a match  
6. side board number enforcement
7. 1 match per round, attempt to log two matches in a round
8. edit deck list, check history
9. delete event
10. deck filtering on stats


overcoming abstraction roadblocks:
I generated multiple thousands of games for real time data and stress testing to find weak points in the software and worked through the issues from there.
I also ran the SQL independent of the DAO to verify functionality. One issue was querying the sideboard efficiency. The plan scanned every game and then scanned every side board cards. I wanted to find games without this card so i did a cross join of games and side board cards with a NOT EXISTS. This produced some 400000+ rows which were being checked individually. In a big data system this could cause massive delays. The resolution was to do all the games in the matchup minus the games with the card, that gave us games without the card. Testing showed a query that went from 210ms to 27ms. This was then converted back into the DAO and implemented into the app.

