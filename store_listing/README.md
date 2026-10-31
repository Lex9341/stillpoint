# Google Play store listing

`listing.json` holds the title (max 30 chars), short description (max 80) and full description (max 4000) for each store language. Paste them into Play Console -> Grow -> Store presence -> Main store listing (and its translations).

The title leads with "Pomodoro" in every language because it is the main search term for focus timers; keep it there when editing.

Check limits after editing:

```sh
python3 -c "import json; [print(k, len(v['title']), len(v['short']), len(v['full'])) for k, v in json.load(open('store_listing/listing.json')).items()]"
```
