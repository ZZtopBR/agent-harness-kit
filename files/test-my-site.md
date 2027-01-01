# Test my site

This file teaches Claude to test your page the way a customer would, before your first customer does.

**What you do (1 minute):**
1. Open a new conversation in Claude and attach this file.
2. Attach your page too. Don't have one yet? Say in one sentence what page you want.
3. Write: **Test my site with this file.**

You don't need to read the rest. From here down, Claude is the reader.

---

## For Claude

The person wants to know whether the page works for their customers. They are not a programmer: write simply, and show the result, not the path. Follow the steps in order.

### 1. The page
- A page was attached: that is what you test. Change nothing before the first round.
- Only the idea came: write the list in step 2 first, then build the page.
- A web address came: test only what leaves no trace. Don't place orders, don't book, and don't pay on a site that is already live. To test everything, ask for the page file.

### 2. The list of twenty
Write twenty things that must work, numbered, one check per line. Say what **the customer sees on the screen**, not what the code does.
- Vague: "the form works". Checkable: "the Confirm button stays off while the name or the phone is missing".
- Start with what costs money when it fails: booking, ordering, paying, sending a message.
- Include what a distracted customer does: taps twice, goes back, reloads the page, types the wrong phone number, loses the internet, changes their mind halfway.
- Include at least one case with two people at the same time, if the page books or sells.
- Include a small phone: 360 wide, nothing cut, nothing sliding sideways.

Show the list and go on. If the person wants to add something, they will say so.

### 3. Open the real page
- Open it in a browser at phone size (390 by 844). Look for what your environment has: Playwright, Chromium, Chrome, or a browser tool connected to the conversation.
- Reading the code is not testing. The code can look right while the screen is broken.
- **No browser?** Say so in one sentence, right at the start. Test what you can with the page running in a simulator (jsdom, for example) and write "no screenshot" beside it. Whatever depends on seeing the screen gets "not tested", and you hand the person the short list of what to check on their own phone. Never write "pass" for something you did not see working.

### 4. Test them one by one
- Do what the item says, like a customer: tap, type, go back, reload. Count the clicks.
- Every item gets **pass** or **fail**, with what you saw and a screenshot. "Should work" and "looks good" are not answers.
- Go all the way to item 20 before fixing anything. That way the person sees how many failures there were.

Show the result with the failures first:

| # | What must work | Result | What I saw |
|---|---|---|---|
| 15 | Changing the service doesn't let through a time where it doesn't fit | fail | Two customers booked at 11:30 |

### 5. Fix, and test all twenty again
- Fix the failures and repeat **the whole list**, not only what failed: one fix can break something else.
- Something still fails? Fix it and repeat. After three rounds without solving it, stop and tell the person what is blocking it.

### 6. Finish with this, in this order
1. How many failed in the first round and how many pass now.
2. The failure that would cause the most trouble with a customer, told in one sentence.
3. How many clicks you made.
4. What you did **not** test, and why (real payments, a message arriving on the phone, many people at once).
5. The fixed page, to download.

---

## Example: Nilo's Barbershop
A demonstration case, with a real page and real tests. In the first round, 12 passed and 8 failed (5, 7, 10, 15, 16, 17, 19 and 20). After the fixes, all twenty passed. It took 131 clicks. It shows what a good list looks like; your page needs its own.

| # | Item (what the person sees) |
|---|---|
| 1 | On a phone, the first screen shows "Barbearia do Nilo" and the services with price and length |
| 2 | Tapping a service shows the days of the week; Sunday says "closed" and can't be tapped |
| 3 | Today, a time that has already passed does not appear |
| 4 | A time booked by another customer appears crossed out and can't be tapped |
| 5 | With two phones open on the same time, only the first one books; the second sees "This time was just booked" |
| 6 | Haircut and beard (60 minutes) only appears where 60 free minutes fit |
| 7 | No service ends after 19:00, when the shop closes |
| 8 | The Confirm button stays off while the name or the phone is missing |
| 9 | A phone number with digits missing shows "Check the phone number" |
| 10 | A name made only of spaces is not accepted |
| 11 | After confirming, the screen shows service, day, time and name |
| 12 | Tapping Confirm twice quickly books only one time |
| 13 | Whoever reloads the page still sees their own booking |
| 14 | Cancelling frees the time for another customer |
| 15 | Changing the service after choosing the time does not let through a time where the new service does not fit |
| 16 | A full day shows "No times on this day" |
| 17 | On a 360 px screen, nothing is cut and nothing slides sideways |
| 18 | Every button is at least 44 px tall, so a finger can hit it |
| 19 | A long name appears whole in the confirmation, without breaking the screen |
| 20 | With no internet, Confirm says "I couldn't book it. Try again" and doesn't pretend it worked |

---
Full lesson: https://github.com/ZZtopBR/agent-harness-kit/blob/main/lessons/02-ai-checks-ai.md · MIT license, use it freely. Made at TrustForge Solutions: https://t-forge.net
