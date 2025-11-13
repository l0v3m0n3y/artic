# artic
api for artic.com site for  explore and integrate the museum’s public data into their projects. This API is the same tool that powers the website, the mobile app, and many other technologies in the museum.
# Example
```nim
import asyncdispatch, artic, json, strutils
let data = waitFor get_artworks_list()
echo data
```

# Launch (your script)
```
nim c -d:ssl -r  your_app.nim
```
