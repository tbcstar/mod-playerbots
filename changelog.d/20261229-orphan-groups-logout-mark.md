### Offline player groups are released reliably after five minutes
- Random bots in a party or raid whose player has logged out leave the group after `AiPlayerbot.CoaOrphanGroupReleaseDelay` (300 seconds by default).
- The group is marked before logout can remove the player from a party, so the bots are still recognized and released.
- The shorter stranded fallback no longer releases an offline player's group before the configured orphan delay.
