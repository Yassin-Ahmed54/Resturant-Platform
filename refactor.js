const fs = require('fs');

try {
    let css = fs.readFileSync('style.css', 'utf-8');

    // 1. main ul li
    css = css.replace(/main ul li\s*\{[\s\S]*?padding-right: 50px;[\s\S]*?\}/, 
`main ul {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    gap: 30px;
}
main ul li{
    list-style-type: none;
    color: white;
    padding-top: 20px;
    font-weight: bold;
    font-size: 20px;
    font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}`);

    // 2. img-gallery base
    css = css.replace(/\.section6 \.img-gallery img\s*\{[\s\S]*?border-radius: 15px;\s*\}\s*\.img-gallery\s*\{[\s\S]*?margin-top: 20px;\s*\}/,
`.section6 .img-gallery img {
    margin: 0;
    width: 100%;
    max-width: 280px;
    height: 200px;
    border-radius: 15px;
    object-fit: cover;
}
.img-gallery{
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    gap: 20px;
    width: 100%;
    margin-top: 20px;
}`);

    // 3. img-gallery 1024px media query
    css = css.replace(/(\@media \(max-width: 1024px\) \{[\s\S]*?)\.img-gallery\s*\{[\s\S]*?margin: 20px auto 0 auto;\s*\}\s*\.img-gallery img\s*\{[\s\S]*?border-radius: 15px;\s*\}/,
`$1.img-gallery {
        gap: 15px;
        width: 90%;
        margin: 20px auto 0 auto;
    }

    .img-gallery img {
        width: 100%;
        height: auto;
        max-width: 220px;
        border-radius: 15px;
    }`);

    // 4. img-gallery 768px media query
    css = css.replace(/(\@media \(max-width: 768px\) \{[\s\S]*?)\.img-gallery\s*\{[\s\S]*?margin: 15px auto 0 auto;\s*\}\s*\.img-gallery img\s*\{[\s\S]*?border-radius: 15px;\s*\}/,
`$1.img-gallery {
        gap: 10px;
        width: 95%;
        margin: 15px auto 0 auto;
    }

    .img-gallery img {
        width: 100%;
        height: auto;
        max-width: 150px;
        border-radius: 15px;
    }`);

    // 5. appended main ul li media queries
    css = css.replace(/main ul li\s*\{\s*padding-right: 15px;\s*padding-left: 15px;\s*font-size: 16px;\s*\}/,
`main ul {
        gap: 15px;
    }
    main ul li {
        font-size: 16px;
    }`);

    css = css.replace(/main ul li\s*\{\s*display: block;\s*padding: 10px 0;\s*\}/,
`main ul {
        gap: 10px;
        flex-direction: column;
        align-items: center;
    }
    main ul li {
        padding: 5px 0;
    }`);

    fs.writeFileSync('style.css', css, 'utf-8');
    console.log("Success");
} catch (e) {
    console.error(e);
}
