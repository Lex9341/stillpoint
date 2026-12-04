"""Push the Stillpoint store page to Google Play (com.FlipFocus.Akiro) in one edit.

Run with the Play venv:
  ~/.local/share/torgovets-play-venv/bin/python store/push_play.py [--dry]
Uploads, per language in store/listing: title, short and full description,
the 512 icon, the feature graphic and phone screenshots (replacing the old ones).
Release notes are not touched: they go with the release (notes.txt).
"""
import os
import sys

from google.oauth2 import service_account
from googleapiclient.discovery import build
from googleapiclient.http import MediaFileUpload

PKG = "com.FlipFocus.Akiro"
KEY = os.path.expanduser("~/.config/torgovets/play-service-account.json")
HERE = os.path.dirname(os.path.abspath(__file__))


def rd(path):
    with open(path, encoding="utf-8") as f:
        return f.read().strip()


def main(dry):
    creds = service_account.Credentials.from_service_account_file(
        KEY, scopes=["https://www.googleapis.com/auth/androidpublisher"])
    a = build("androidpublisher", "v3", credentials=creds, cache_discovery=False)
    eid = a.edits().insert(packageName=PKG, body={}).execute(num_retries=5)["id"]
    img = a.edits().images()
    langs = sorted(os.listdir(os.path.join(HERE, "listing")))
    for lang in langs:
        d = os.path.join(HERE, "listing", lang)
        body = {"language": lang, "title": rd(f"{d}/title.txt"),
                "shortDescription": rd(f"{d}/short.txt"),
                "fullDescription": rd(f"{d}/full.txt")}
        a.edits().listings().update(packageName=PKG, editId=eid, language=lang, body=body).execute(num_retries=5)

        def up(kind, path):
            img.upload(packageName=PKG, editId=eid, language=lang, imageType=kind,
                       media_body=MediaFileUpload(path, mimetype="image/png")).execute(num_retries=5)

        for kind in ("icon", "featureGraphic", "phoneScreenshots"):
            img.deleteall(packageName=PKG, editId=eid, language=lang, imageType=kind).execute(num_retries=5)
        up("icon", os.path.join(HERE, "brand", "play_icon_512.png"))
        up("featureGraphic", os.path.join(HERE, "feature", f"{lang}.png"))
        shots = os.path.join(HERE, "screenshots", lang)
        for f in sorted(os.listdir(shots)):
            up("phoneScreenshots", os.path.join(shots, f))
        print(f"{lang}: {body['title']}")
    if dry:
        a.edits().delete(packageName=PKG, editId=eid).execute(num_retries=5)
        print("dry run: edit discarded")
    else:
        a.edits().commit(packageName=PKG, editId=eid).execute(num_retries=5)
        print(f"committed {len(langs)} languages")


if __name__ == "__main__":
    main("--dry" in sys.argv)
