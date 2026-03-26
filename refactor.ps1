$path = "style.css"
$content = Get-Content -Raw $path

# 1. main ul li
$content = $content -replace "(?s)main ul li\s*\{.*?padding-right.*?\}", "main ul {`r`n    display: flex;`r`n    flex-wrap: wrap;`r`n    justify-content: center;`r`n    gap: 30px;`r`n}`r`nmain ul li{`r`n    list-style-type: none;`r`n    color: white;`r`n    padding-top: 20px;`r`n    font-weight: bold;`r`n    font-size: 20px;`r`n    font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;`r`n}"

# 2. img-gallery base
$content = $content -replace "(?s)\.section6 \.img-gallery img\s*\{.*?border-radius:\s*15px;\s*\}\s*\.img-gallery\s*\{.*?margin-top:\s*20px;\s*\}", ".section6 .img-gallery img {`r`n    margin: 0;`r`n    width: 100%;`r`n    max-width: 280px;`r`n    height: 200px;`r`n    border-radius: 15px;`r`n    object-fit: cover;`r`n}`r`n.img-gallery{`r`n    display: flex;`r`n    flex-wrap: wrap;`r`n    justify-content: center;`r`n    gap: 20px;`r`n    width: 100%;`r`n    margin-top: 20px;`r`n}"

# 3. img-gallery 1024px media query
$content = $content -replace "(?s)(\@media\s*\(max-width:\s*1024px\)\s*\{.*?)\.img-gallery\s*\{.*?margin:\s*20px\s*auto\s*0\s*auto;\s*\}\s*\.img-gallery\s*img\s*\{.*?border-radius:\s*15px;\s*\}", "`$1.img-gallery {`r`n        gap: 15px;`r`n        width: 90%;`r`n        margin: 20px auto 0 auto;`r`n    }`r`n`r`n    .img-gallery img {`r`n        width: 100%;`r`n        height: auto;`r`n        max-width: 220px;`r`n        border-radius: 15px;`r`n    }"

# 4. img-gallery 768px media query
$content = $content -replace "(?s)(\@media\s*\(max-width:\s*768px\)\s*\{.*?)\.img-gallery\s*\{.*?margin:\s*15px\s*auto\s*0\s*auto;\s*\}\s*\.img-gallery\s*img\s*\{.*?border-radius:\s*15px;\s*\}", "`$1.img-gallery {`r`n        gap: 10px;`r`n        width: 95%;`r`n        margin: 15px auto 0 auto;`r`n    }`r`n`r`n    .img-gallery img {`r`n        width: 100%;`r`n        height: auto;`r`n        max-width: 150px;`r`n        border-radius: 15px;`r`n    }"

# 5. appended main ul li media queries
$content = $content -replace "(?s)main ul li\s*\{\s*padding-right:\s*15px;\s*padding-left:\s*15px;\s*font-size:\s*16px;\s*\}", "main ul {`r`n        gap: 15px;`r`n    }`r`n    main ul li {`r`n        font-size: 16px;`r`n    }"

$content = $content -replace "(?s)main ul li\s*\{\s*display:\s*block;\s*padding:\s*10px\s*0;\s*\}", "main ul {`r`n        gap: 10px;`r`n        flex-direction: column;`r`n        align-items: center;`r`n    }`r`n    main ul li {`r`n        padding: 5px 0;`r`n    }"

Set-Content $path $content -NoNewline
Write-Host "Success"
