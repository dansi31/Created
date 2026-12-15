-- sUNC Compatibility Test

local Tests = {
    -- Environment
    "getgenv",
    "getrenv",
    "getreg",
    "getgc",
    "getfenv",
    "setfenv",

    -- Filesystem
    "readfile",
    "writefile",
    "appendfile",
    "isfile",
    "isfolder",
    "makefolder",
    "delfile",
    "delfolder",
    "listfiles",

    -- Clipboard
    "setclipboard",
    "toclipboard",
    "getclipboard",

    -- HTTP
    "request",
    "http_request",
    "getcustomasset",

    -- Metamethod
    "hookfunction",
    "hookmetamethod",
    "getnamecallmethod",
    "checkcaller",
    "newcclosure",
    "getrawmetatable",
    "setreadonly",
    "isreadonly",

    -- Instance
    "cloneref",
    "compareinstances",
    "gethui",

    -- Misc
    "identifyexecutor",
    "getexecutorname",
    "getexecutorversion",
}

local Total = #Tests
local Working = 0
local Missing = {}
local Available = {}

for _, Name in ipairs(Tests) do
    local Success, Result = pcall(function()
        return getgenv and getgenv()[Name] or _G[Name]
    end)

    if Success and type(Result) == "function" then
        Working += 1
        table.insert(Available, Name)
    else
        table.insert(Missing, Name)
    end
end

local Percentage = math.floor((Working / Total) * 100)

local Results = {
    Percentage = Percentage,
    Working = Working,
    MissingCount = #Missing,
    Total = Total,
    Available = Available,
    Missing = Missing
}

print("sUNC Compatibility: " .. Percentage .. "%")
print("Working: " .. Working .. "/" .. Total)

return Results
