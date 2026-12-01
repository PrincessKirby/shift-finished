sounds = {}

function sounds:load()
    music = {}
    music.volume = 0.8
    music.menu = love.audio.newSource('Sounds/Music/Menu jingle.wav', 'stream')
    music.menu:setLooping(true)
    music.sidea = love.audio.newSource('Sounds/Music/Sword of Storms.wav', 'stream')
    music.sidea:setLooping(true)
    music.sideb = love.audio.newSource('Sounds/Music/Critters of the forest.wav', 'stream')
    music.sideb:setLooping(true)
    musicvolume_update()
    sfx = {}
    sfx.volume = 0.6
    sfx.move = love.audio.newSource('Sounds/Effects/move.wav','static')
    sfx.select = love.audio.newSource('Sounds/Effects/select.wav','static')
    sfx.cancel = love.audio.newSource('Sounds/Effects/cancel.wav','static')
    sfx.score = love.audio.newSource('Sounds/Effects/score.wav','static')
    sfx.jump = love.audio.newSource('Sounds/Effects/jump.wav','static')
    sfx.dash = love.audio.newSource('Sounds/Effects/dash.wav','static')
    sfx.hit = love.audio.newSource('Sounds/Effects/hit.wav','static')
    sfx.scratch = love.audio.newSource('Sounds/Effects/scratch.wav','static')
    sfxvolume_update()
end

function musicvolume_update()
    music.menu:setVolume(music.volume/3)
    music.sidea:setVolume(music.volume)
    music.sideb:setVolume(music.volume)
end

function sfxvolume_update()
    sfx.move:setVolume(sfx.volume)
    sfx.select:setVolume(sfx.volume)
    sfx.cancel:setVolume(sfx.volume)
    sfx.score:setVolume(sfx.volume)
    sfx.jump:setVolume(sfx.volume)
    sfx.dash:setVolume(sfx.volume)
    sfx.hit:setVolume(sfx.volume/2)
    sfx.scratch:setVolume(sfx.volume)
end

--https://sfxr.me/#7BMHBGKMuCR63BdMzENnenHzcUgR55JWfsrAdn5GFMkjsfuUJDNYZDpAsxo6RFTFAtCimJV2Yp15E678Y6WKGsCXf89HsRTsw1YiRcTgAuPxA88Ky7HPpem6w
--https://sfxr.me/#7BMHBGQR1w5rAniUn6NddC9Hebpz9asaFdUWrMPWsbh15Df47bGXk7Mk1EZURhgby2sVUd5nntD8gwGHQTeinSmustCBWKFGWcXFXDJLqfmDFfKTdB7DHrnv3
--https://sfxr.me/#7mS8yHgQNvCWCekZNE3bsYW635cVXcJYngxTQd2ZC9eUYFkEGw4r3pHyqWFGX2SRad1i1zRzUw51hi8hNwUfQX9NAViZP2YvfVfqsJcMPr7SoDCrvYyHCuRwM
--https://sfxr.me/#8XhNxoCYKdK9ETE9q1kv5kw5ta5Gbat7yMMUP7sCK2PM8BApuYwvAt3ur1sw46GRxw2DCXR1r2nQWQgV1KvAN123wiF1tfZmjSydQLh6J2JpFEPNyWSqvNZQq
--https://sfxr.me/#8Wd7rFjPQbZg7UYXwJu79uasu3VxTdDS6BY5Se1N7utvSvqaT5m2rfvPQwJGeBeKpqnjfB9kKfUTpSXWAMXuoX83inAhSA26qSiq5eQX3YF9q8kuTaTCv15Ub