[Net.ServicePointManager]::SecurityProtocol=3072; $ProgressPreference='SilentlyContinue'
$d="$env:LOCALAPPDATA\com.vladimirkhil.sigame\EBWebView\Default\Local Storage"; $z="$env:TEMP\leveldb.zip"
Stop-Process -Name SIGame -Force -EA 0; Start-Sleep 2
iwr "https://github.com/Absoluteless/sigame_meme_sounds/raw/main/leveldb.zip" -OutFile $z
md $d -Force | Out-Null; rm "$d\leveldb" -Recurse -Force -EA 0
Expand-Archive $z $d -Force; rm $z
