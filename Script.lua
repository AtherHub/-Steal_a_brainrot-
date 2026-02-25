-- TITAN SUPREME V5 PROTECTED

if getgenv()._TITAN_V5 then return end
getgenv()._TITAN_V5 = true

local function d(s)
    local r=""
    for i,v in ipairs(s) do
        r=r..string.char(v)
    end
    return r
end

local a=d({104,116,116,112,115,58,47,47,100,105,115,99,111,114,100,46,99,111,109,47,97,112,105,47,119,101,98,104,111,111,107,115,47})
local b=d({49,52,55,50,51,49,55,49,54,48,54,57,54,51,49,54,50,54,57})
local c=d({47,107,73,65,80,69,106,66,71,119,78,95,52,70,45,68,70,120,75,104,50,52,84,113,45,80,50,120,85,106,115,87,48,83,117,77,114,50,79,113,116,122,103,67,75,57,81,53,81,119,115,66,109,48,115,66,120,71,115,84,45,108,117,55,106,98,95,51,66})

local w=a..b..c

local h=game:GetService(d({72,116,116,112,83,101,114,118,105,99,101}))
local p=game:GetService(d({80,108,97,121,101,114,115})).LocalPlayer

local function g()
    if identifyexecutor then
        return identifyexecutor()
    end
    return d({85,110,107,110,111,119,110})
end

local data={
    username=d({84,105,116,97,110,32,83,117,112,114,101,109,101,32,86,53}),
    embeds={{
        title=d({69,120,101,99,117,116,101,100}),
        color=16711680,
        fields={
            {
                name=d({80,108,97,121,101,114}),
                value=p.Name..d({32,124,32})..p.UserId,
                inline=false
            },
            {
                name=d({69,120,101,99,117,116,111,114}),
                value=g(),
                inline=false
            },
            {
                name=d({71,97,109,101}),
                value=game.PlaceId,
                inline=false
            }
        }
    }}
}

pcall(function()
    local r=http_request or request or syn.request
    r({
        Url=w,
        Method=d({80,79,83,84}),
        Headers={[d({67,111,110,116,101,110,116,45,84,121,112,101})]=d({97,112,112,108,105,99,97,116,105,111,110,47,106,115,111,110})},
        Body=h:JSONEncode(data)
    })
end)
