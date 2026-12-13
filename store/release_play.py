import os, sys
from google.oauth2 import service_account
from googleapiclient.discovery import build
from googleapiclient.http import MediaFileUpload
PKG="com.FlipFocus.Akiro"; R="/home/akai/Projects/Flip_Focus"; S=R+"/store"
AAB=R+"/build/app/outputs/bundle/release/app-release.aab"
rd=lambda p: open(p,encoding="utf-8").read().strip()
c=service_account.Credentials.from_service_account_file(os.path.expanduser("~/.config/torgovets/play-service-account.json"),scopes=["https://www.googleapis.com/auth/androidpublisher"])
a=build("androidpublisher","v3",credentials=c,cache_discovery=False)
E=a.edits(); eid=E.insert(packageName=PKG,body={}).execute()["id"]
b=E.bundles().upload(packageName=PKG,editId=eid,media_body=MediaFileUpload(AAB,mimetype="application/octet-stream",resumable=True)).execute(num_retries=5)
vc=b["versionCode"]; print("bundle",vc)
assert vc==18
langs=sorted(os.listdir(S+"/listing")); notes=[]
img=E.images()
for lang in langs:
    d=f"{S}/listing/{lang}"
    E.listings().update(packageName=PKG,editId=eid,language=lang,body={"language":lang,"title":rd(d+"/title.txt"),"shortDescription":rd(d+"/short.txt"),"fullDescription":rd(d+"/full.txt")}).execute(num_retries=5)
    notes.append({"language":lang,"text":rd(d+"/notes.txt")})
    def up(kind,path): img.upload(packageName=PKG,editId=eid,language=lang,imageType=kind,media_body=MediaFileUpload(path,mimetype="image/png")).execute(num_retries=5)
    for kind in ("icon","featureGraphic","phoneScreenshots"):
        img.deleteall(packageName=PKG,editId=eid,language=lang,imageType=kind).execute(num_retries=5)
    up("icon",S+"/brand/play_icon_512.png"); up("featureGraphic",f"{S}/feature/{lang}.png")
    for f in sorted(os.listdir(f"{S}/screenshots/{lang}")): up("phoneScreenshots",f"{S}/screenshots/{lang}/{f}")
    print(lang,"listing ok")
E.tracks().update(packageName=PKG,editId=eid,track="production",body={"track":"production","releases":[{"name":"1.4.0","versionCodes":[str(vc)],"status":"completed","releaseNotes":notes}]}).execute(num_retries=5)
r=E.commit(packageName=PKG,editId=eid).execute(num_retries=5)
print("committed",r.get("id"))
