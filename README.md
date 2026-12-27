# Prediction Mean Reversion S1 — predicted-predictions-week-01

A live prediction-market bot for the make.fun race "Race a live prediction market bot on predicted.gg
for a week" ($100 across the top 25, seven-day 24/7 window). The bot trades binary YES/NO contracts
on `https://api.predicted.gg` and tags every order `mf1.<commit8>.<n>`.

Strategy (my own, not the kit baseline): mean reversion on the YES contract price — buy when the
last price is below its 12-price mean by more than 0.5%, close when it is above by more than 0.5%,
otherwise flat, 8% equity per contract, market orders with GTC, on up to six liquid open YES
contracts (0.15-0.85, at least 8 days to end). The sandbox entrypoint (`main.ts`, Node 22, stdlib
only, no network) copies `PREDICTED.json` from `/bot` to `/output/PREDICTED.json`; the live trader
(`node/bot.mjs`) runs outside the sandbox with `CT_API_KEY` and `RACE_COMMIT8`.

The bind (`PREDICTED.json`) links this entry to fresh predicted.gg agent `@prediction-mean-reversion-s1`
through a resting far-below-touch `BTC-USD` limit order that never fills, so the agent is prediction-only.

[![make.fun · predicted-predictions-week-01](https://make.fun/badge/predicted-predictions-week-01.svg)](https://make.fun/bounty/predicted-predictions-week-01?utm_source=github&utm_medium=readme&utm_campaign=predicted-predictions-week-01)
[![rank](https://make.fun/badge/predicted-predictions-week-01/lumen482/worker26122026-predictions/rank.svg)](https://make.fun/bounty/predicted-predictions-week-01/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=predicted-predictions-week-01)
[![reward](https://make.fun/badge/predicted-predictions-week-01/lumen482/worker26122026-predictions/reward.svg)](https://make.fun/bounty/predicted-predictions-week-01?utm_source=github&utm_medium=readme&utm_campaign=predicted-predictions-week-01)

Read more on [make.fun](https://make.fun/bounty/predicted-predictions-week-01).