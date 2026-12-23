-- Fіlе Dеоbfusсatеԁ Uѕіng LеaκD
-- https://discord.gg/AwGHNh7Z7T

local starterGui = game:GetService("StarterGui")
local players = game:GetService("Players")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local workspaceService = game:GetService("Workspace")
local virtualInputManager = game:GetService("VirtualInputManager")
local replicatedFirst = game:GetService("ReplicatedFirst")
local teleportService = game:GetService("TeleportService")
local coreGui = game:GetService("CoreGui")

local function f1(p1)
  warn("[Veyra] " .. p1)

  pcall(function()
    starterGui:SetCore("SendNotification", { Title = "Veyra Hub", Text = p1, Duration = 10 })
  end)
end


if getgenv then
  local v12 = getgenv()

  if v12.VeyraHubLoaded then
    if v12.VeyraHubGame == game
      and not (v12.VeyraHubLoaded == "loading"
        and os.clock() - (tonumber(v12.VeyraHubLoadT) or 0) > 45) then
      local veyraHubLibrary = v12.VeyraHubLibrary
      local v13 = true

      if v12.VeyraHubLoaded == true and type(veyraHubLibrary) == "table" then
        v13 = veyraHubLibrary.ScreenGui ~= nil and veyraHubLibrary.ScreenGui.Parent ~= nil
      end

      if v13 then
        warn("[VeyraHub] Already loaded (or still loading). Unload first to reload.")

        if v12.VeyraHubLoaded == true and type(v12.VeyraHubNotify) == "function" then
          pcall(
            v12.VeyraHubNotify, "Veyra Hub is already running - press RightShift for the menu",
            8
          )
        end

        return
      end
    end

    v12.VeyraHubLoaded = nil
    v12.VeyraHubLibrary = nil
    v12.VeyraHubNotify = nil
  end

  v12.VeyraHubGame = game
  v12.VeyraHubLoadT = os.clock()
  v12.VeyraHubLoaded = "loading"
end

local f6 = nil
local f7 = nil
local f8 = nil
local f9 = nil

local f10, v14

function f10(p4, p5)
  local connect = p4:Connect(p5)
  table.insert(v14, connect)
  return connect
end

local f11 = nil
v14 = {}
local localPlayer = players.LocalPlayer

while not localPlayer do
  players:GetPropertyChangedSignal("LocalPlayer"):Wait()
  localPlayer = players.LocalPlayer
end

if not localPlayer:FindFirstChild("PlayerGui") then
  localPlayer:WaitForChild("PlayerGui", 10)
end

local v15 = { "https://raw.githubusercontent.com/VipRave/VeyraUi/main/VeyraUi.lua" }

local function f12()
  local v16 = {}

  for index, value in ipairs(v15) do
    local v17 = value
    local v18, v19 = pcall(function() return game:HttpGet(v17, true) end)

    if not v18 or type(v19) ~= "string" or v19 == "" then
      table.insert(v16, v17 .. "\n      download failed: " .. tostring(v19))
    elseif v19:sub(1, 3) == "404" or v19:match("^%s*<") then
      local sub = v19:sub(1, 60)
      table.insert(v16, v17 .. "\n      server returned: " .. sub:gsub("%s+", " "))
    else
      local v20, v21 = loadstring(v19, "@VeyraUI")

      if not v20 then
        table.insert(v16, v17 .. "\n      SYNTAX ERROR in the UI file: " .. tostring(v21))
      else
        local v22, v23 = pcall(v20)

        if not v22 then
          table.insert(v16, v17 .. "\n      runtime error while running the UI file: "
            .. tostring(v23))
        elseif type(v23) ~= "table" or type(v23.Library) ~= "table" then
          table.insert(v16, v17 .. "\n      returned "
            .. tostring(typeof and typeof(v23) or type(v23))
            .. " (expected a table with .Library)")
        else
          return v23
        end
      end
    end
  end

  error([[
[Veyra] could not load VeyraUI from any source:
    ]] .. table.concat(v16, "\n    "), 0)
end

local v24 = f12()
local themeManager = v24.ThemeManager
local saveManager = v24.SaveManager
local library = v24.Library

if getgenv then
  getgenv().VeyraHubLoaded = true
end

if getgenv then
  getgenv().VeyraHubLibrary = library
end

pcall(function()
  if type(library.SetKeyExpiry) ~= "function" then
    return
  else
    local veyraKeyInfo = getgenv and getgenv().VeyraKeyInfo

    if type(veyraKeyInfo) == "table" and tonumber(veyraKeyInfo.expiry) then
      library:SetKeyExpiry(tonumber(veyraKeyInfo.expiry))
      library:SetKeyType(tostring(veyraKeyInfo.type or "Script Key"))
    end

    return
  end
end)

local options = library.Options
local toggles = library.Toggles

library.ForceCheckbox = false
library.ShowToggleFrameInKeybinds = true
library.ShowCustomCursor = false
library:SetNotifySide("Left")

if type(newcclosure) ~= "function" then
  function newcclosure(p6)
    return p6
  end
end

local f13

function f13(p7, p8)
  library:Notify({ Title = "◈ Veyra Hub", Description = tostring(p7), Time = p8 or 10 })
end

if getgenv then
  getgenv().VeyraHubNotify = f13
end

local v25 = false
local color = Color3.fromRGB(0, 255, 0)
local v26 = false
local color2 = Color3.fromRGB(255, 0, 0)
local v27 = false
local color3 = Color3.fromRGB(255, 255, 0)
local default = 0
local v28 = nil
local v29 = false
local v30 = false
local v31 = false
local v32 = true
local v33 = 3
local interact = nil
local v34 = {}
local v35 = "Q"
local v36 = "E"
local q = Enum.KeyCode.Q
local keyboard = Enum.UserInputType.Keyboard
local e = Enum.KeyCode.E
local keyboard2 = Enum.UserInputType.Keyboard

local f14

function f14(p9)
  local v37, v38

  if p9 == "JumpSet" then
    local v39 = keyboard2
    v37 = e
    v38 = v39
  else
    local v40 = keyboard
    v37 = q
    v38 = v40
  end

  pcall(function()
    if v38 == Enum.UserInputType.MouseButton1 or v38 == Enum.UserInputType.MouseButton2
      or v38 == Enum.UserInputType.MouseButton3 then
      local v41 = 0

      if v38 == Enum.UserInputType.MouseButton2 then
        v41 = 1
      elseif v38 == Enum.UserInputType.MouseButton3 then
        v41 = 2
      end

      virtualInputManager:SendMouseButtonEvent(0, 0, v41, true, game, 1)
      task.wait(0.05)
      virtualInputManager:SendMouseButtonEvent(0, 0, v41, false, game, 1)
    elseif v37 and v37 ~= Enum.KeyCode.Unknown then
      virtualInputManager:SendKeyEvent(true, v37, false, game)
      task.wait(0.05)
      virtualInputManager:SendKeyEvent(false, v37, false, game)
    end
  end)
end

local f15

function f15(p10)
  local gsub = tostring(p10 or ""):gsub("^%s+", ""):gsub("%s+$", "")

  if gsub == "" then
    return nil, nil, ""
  end

  local v42 = string.upper(gsub)

  if v42 == "MB1" or v42 == "M1" or v42 == "MOUSEBUTTON1" or v42 == "LMB" or v42 == "MOUSE1" then
    return Enum.KeyCode.Unknown, Enum.UserInputType.MouseButton1, "MouseButton1"
  end

  if v42 == "MB2" or v42 == "M2" or v42 == "MOUSEBUTTON2" or v42 == "RMB" or v42 == "MOUSE2" then
    return Enum.KeyCode.Unknown, Enum.UserInputType.MouseButton2, "MouseButton2"
  end

  if v42 == "MB3" or v42 == "M3" or v42 == "MOUSEBUTTON3" or v42 == "MMB" or v42 == "MOUSE3" then
    return Enum.KeyCode.Unknown, Enum.UserInputType.MouseButton3, "MouseButton3"
  end

  if v42 == "SPACEBAR" then
    v42 = "SPACE"
  end

  if v42 == "CTRL" then
    v42 = "LEFTCONTROL"
  end

  if v42 == "SHIFT" then
    v42 = "LEFTSHIFT"
  end

  if v42 == "ALT" then
    v42 = "LEFTALT"
  end

  local v43 = nil

  pcall(function()
    for index2, value2 in ipairs(Enum.KeyCode:GetEnumItems()) do
      if string.upper(value2.Name) == v42 then
        v43 = value2
        break
      end
    end
  end)

  if v43 then
    return v43, Enum.UserInputType.Keyboard, v43.Name
  end

  local v44 = nil

  pcall(function()
    for index3, value3 in ipairs(Enum.UserInputType:GetEnumItems()) do
      if string.upper(value3.Name) == v42 then
        v44 = value3
        break
      end
    end
  end)

  if v44 then
    return Enum.KeyCode.Unknown, v44, v44.Name
  end

  return nil, nil, gsub
end

pcall(function()
  if getgenv then
    getgenv().VeyraDetectedKeys = {
      Set = v35,
      JumpSet = v36,
      SetKeyCode = q,
      JumpSetKeyCode = e,
      SetInputType = keyboard,
      JumpSetInputType = keyboard2,
    }

    getgenv().VeyraGetSetKey = function() return v35, q, keyboard end
    getgenv().VeyraGetJumpSetKey = function() return v36, e, keyboard2 end
    getgenv().VeyraPressSet = function() f14("Set") end
    getgenv().VeyraPressJumpSet = function() f14("JumpSet") end
  end
end)

local v45 = false
local v46 = 0.35
local v47 = false
local v48 = 0
local v49 = nil
local humanoid = nil

local f16, humanoidRootPart

function f16()
  while v47 do
    runService.RenderStepped:Wait()
    local character = localPlayer.Character

    if character ~= v49 or not (humanoidRootPart and humanoidRootPart.Parent) then
      v49 = character
      humanoid = nil
      humanoidRootPart = nil

      if character then
        humanoid = character:FindFirstChildOfClass("Humanoid")
        humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
      end
    end

    if humanoid and humanoidRootPart then
      local moveDirection = humanoid.MoveDirection

      if moveDirection.Magnitude > 0 then
        humanoidRootPart.CFrame = humanoidRootPart.CFrame + moveDirection * v48 / 10
      end
    end
  end
end

humanoidRootPart = nil
local v50 = false

function f6()
  if v50 or not v47 then
    return
  end

  v50 = true

  task.spawn(function()
    f16()
    v50 = false
  end)
end

local currentCamera = workspaceService.CurrentCamera

local f17

function f17()
  local humanoidRootPart2 = localPlayer.Character
    and localPlayer.Character:FindFirstChild("HumanoidRootPart")

  if not humanoidRootPart2 then
    return nil
  else
    local v51 = nil
    local v52 = 80

    for index4, value4 in ipairs(workspaceService:GetChildren()) do
      if value4:IsA("Model") and string.find(value4.Name, "CLIENT_BALL") then
        local basePart = value4:FindFirstChildWhichIsA("BasePart")

        if basePart then
          local magnitude = (basePart.Position - humanoidRootPart2.Position).Magnitude

          if magnitude < v52 then
            v52 = magnitude
            v51 = basePart
          end
        end
      end
    end

    return v51
  end
end

local v53 = {
  enabled = false,
  side = "Auto",
  reach = "All",
  drift = nil,
  steer = nil,
  aimed = false,
}

function v53.physics()
  local common = replicatedStorage:FindFirstChild("Common")
  local physics = common and common:FindFirstChild("Physics")

  if not physics then
    return nil
  else
    local v54, v55 = pcall(require, physics)

    if v54 and type(v55) == "table" then
      return v55
    end

    return nil
  end
end

function v53.bounds()
  local v56 = v53.physics()
  local map, court

  if v56 and v56._getCourtlines then
    local v57, v58 = pcall(v56._getCourtlines)

    if v57 and v58 and v58:IsA("BasePart") then
      return v58.Position, v58.Size * 0.5, v58.Position.Y
    end

    map = workspaceService:FindFirstChild("Map")
    court = map and map:FindFirstChild("Court")

    if court then
      return court.Position, court.Size * 0.5 - Vector3.new(1, 0, 1), court.Position.Y + court.Size.Y * 0.5
    end

    return Vector3.new(0, 0, 0), Vector3.new(22, 0, 36), 0
  end

  map = workspaceService:FindFirstChild("Map")
  court = map and map:FindFirstChild("Court")

  if court then
    return court.Position, court.Size * 0.5 - Vector3.new(1, 0, 1), court.Position.Y + court.Size.Y * 0.5
  end

  return Vector3.new(0, 0, 0), Vector3.new(22, 0, 36), 0
end

function v53.trackBall(p11, p12, p13)
  local velocityOf = v28 and v28.ball and v28.velocityOf
  local v59

  if velocityOf then
    local v60, v61 = pcall(v28.velocityOf, v28.ball)

    if v60 and typeof(v61) == "Vector3" and v61.Magnitude > 1 then
      v59 = v61
    end
  end

  if v59 then
    local drift = v53.drift

    if typeof(drift) == "Vector3" then
      v53.drift = drift:Lerp(v59, 0.5)
    else
      v53.drift = v59
    end

    return
  end

  if not p11 or not p12 or p13 <= 0 then
    return
  end

  v53.drift = (p11.Position - p12) / p13
end

function v53.origin()
  local v62 = f17()

  local humanoidRootPart3 = localPlayer.Character
    and localPlayer.Character:FindFirstChild("HumanoidRootPart")

  if not v62 then
    return humanoidRootPart3 and humanoidRootPart3.Position or Vector3.zero
  else
    local v63 = not humanoidRootPart3
    local drift2 = v53.drift

    if v63 or typeof(drift2) ~= "Vector3" or drift2.Magnitude < 1 then
      return v62.Position
    else
      local v64 = v62.Position - humanoidRootPart3.Position
      local v65 = drift2 - humanoidRootPart3.AssemblyLinearVelocity
      local dot = v65:Dot(v65)

      if dot < 1 then
        return v62.Position
      else
        local dot2 = v64:Dot(v65)
        local v66 = math.clamp(-dot2 / dot, 0, 0.45)
        return v62.Position + drift2 * v66
      end
    end
  end
end

local f18

function f18()
  local humanoidRootPart4 = localPlayer.Character
    and localPlayer.Character:FindFirstChild("HumanoidRootPart")

  local v67 = not humanoidRootPart4
  local v68, v69, v70 = v53.bounds()
  local v71

  if v67 or not v68 then
    return nil
  else
    local v72 = math.max(v69.X - 2, 1)
    local v73 = math.max(v69.Z - 2, 1)
    local map2 = workspaceService:FindFirstChild("Map")
    local ballCollideOnly = map2 and map2:FindFirstChild("BallCollideOnly")
    local net = ballCollideOnly and ballCollideOnly:FindFirstChild("Net")
    local z = net and net.Position.Z or v68.Z
    local index5 = localPlayer.Team and localPlayer.Team:GetAttribute("Index")

    if index5 == 1 then
      v71 = 1
    elseif index5 == 2 then
      v71 = -1
    else
      v71 = humanoidRootPart4.Position.Z < z and 1 or -1
    end

    local v74 = v68.Z + v71 * v73
    local v75 = v68.X + v71 * v72
    local v76 = v68.X - v71 * v72
    local v77 = v53.origin()
    local v78 = math.abs(humanoidRootPart4.Position.Z - z)
    local v79 = 1 - math.clamp(v78 / math.max(v69.Z / 3, 1), 0, 1)
    local v80 = v68.Z + v71 * v73 * 0.3
    local reach = v53.reach
    local v81 = reach == "Nearest"

    local v82 = v81
    v82 = v81 or reach ~= "Back" and v79 > 0

    if v53.side == "Left" then
      return Vector3.new(v75, v70, v82 and v80 or v74)
    elseif v53.side == "Right" then
      return Vector3.new(v76, v70, v82 and v80 or v74)
    else
      local v83 = {}

      if reach ~= "Nearest" then
        v83[#v83 + 1] = { at = Vector3.new(v75, v70, v74), reward = 0 }
        v83[#v83 + 1] = { at = Vector3.new(v76, v70, v74), reward = 0 }
      end

      if v82 then
        v83[#v83 + 1] = { at = Vector3.new(v75, v70, v80), reward = 0.45 * v79 }
        v83[#v83 + 1] = { at = Vector3.new(v76, v70, v80), reward = 0.45 * v79 }
      end

      if #v83 == 0 then
        return nil
      else
        local currentCamera2 = workspaceService.CurrentCamera or currentCamera

        local lookVector = currentCamera2 and currentCamera2.CFrame.LookVector
          or humanoidRootPart4.CFrame.LookVector

        local vector = Vector3.new(lookVector.X, 0, lookVector.Z)

        if vector.Magnitude < 0.01 then
          return v83[1].at
        else
          local unit = vector.Unit
          local v84 = v53.physics()
          local v85 = nil

          if v84 and v84._getCourtlines then
            local v86, v87 = pcall(v84._getCourtlines)

            if v86 then
              v85 = v87
            end
          end

          local v88 = {}

          for index6, value5 in ipairs(players:GetPlayers()) do
            if value5 ~= localPlayer
              and (not localPlayer.Team or value5.Team ~= localPlayer.Team) then
              local character2 = value5.Character

              local humanoidRootPart5 = character2

              humanoidRootPart5 = character2
                and value5.Character:FindFirstChild("HumanoidRootPart")

              if humanoidRootPart5 then
                local v89 = humanoidRootPart5.AssemblyLinearVelocity * 0.45

                v88[#v88 + 1] = Vector3.new(
                  humanoidRootPart5.Position.X + v89.X, v70,
                  humanoidRootPart5.Position.Z + v89.Z
                )
              end
            end
          end

          local v90 = {}

          for index7, value6 in ipairs(v83) do
            local v91 = true

            if v85 and v84 and v84.isPositionInCourt then
              local v92, v93 = pcall(v84.isPositionInCourt, value6.at, v85, 0, nil)
              v91 = not v92 or v93
            end

            if v91 then
              local vector2 = Vector3.new(value6.at.X - v77.X, 0, value6.at.Z - v77.Z)

              if vector2.Magnitude > 0.01 then
                local unit2 = vector2.Unit

                v90[#v90 + 1] = {
                  spot = value6.at,
                  dot = unit2:Dot(unit),
                  reward = value6.reward,
                }
              end
            end
          end

          if #v90 == 0 then
            return v83[1].at
          else
            local v94 = nil

            for index8, value7 in ipairs(v90) do
              if not v94 or value7.dot > v94.dot then
                v94 = value7
              end
            end

            local v95 = v94.spot.X >= v68.X
            local spot = nil
            local v96 = nil
            local lastSpot = v53.lastSpot
            local v97 = nil

            for index9, value8 in ipairs(v90) do
              if value8.spot.X >= v68.X == v95 then
                local v98 = 60

                for index10, value9 in ipairs(v88) do
                  local magnitude2 = (value9 - value8.spot).Magnitude

                  if magnitude2 < v98 then
                    v98 = magnitude2
                  end
                end

                local v99 = math.min(v98, 45) / 45 + value8.reward

                if lastSpot and (value8.spot - lastSpot).Magnitude < 2 then
                  v97 = v99
                end

                if not v96 or v99 > v96 then
                  v96 = v99
                  spot = value8.spot
                end
              end
            end

            if lastSpot and v97 and v96 and v97 > v96 - 0.12 then
              spot = lastSpot
            end

            local spot2 = spot or v94.spot
            v53.lastSpot = spot2
            return spot2
          end
        end
      end
    end
  end
end

function v53.facing()
  local v100 = f18()

  if not v100 then
    return nil
  else
    local v101 = v53.origin()
    local vector3 = Vector3.new(v100.X - v101.X, 0, v100.Z - v101.Z)

    local humanoidRootPart6 = localPlayer.Character
      and localPlayer.Character:FindFirstChild("HumanoidRootPart")

    if humanoidRootPart6 then
      local map3 = workspaceService:FindFirstChild("Map")
      local ballCollideOnly2 = map3 and map3:FindFirstChild("BallCollideOnly")
      local net2 = ballCollideOnly2 and ballCollideOnly2:FindFirstChild("Net")
      local z2 = net2 and net2.Position.Z

      if z2 then
        local v102 = humanoidRootPart6.Position.Z > z2 and 1 or -1

        if vector3.Z * v102 >= 0 then
          vector3 = Vector3.new(
            v100.X - humanoidRootPart6.Position.X, 0, v100.Z - humanoidRootPart6.Position.Z
          )
        end

        if vector3.Z * v102 >= 0 then
          vector3 = Vector3.new(vector3.X, 0, -v102 * math.max(math.abs(vector3.Z), 1))
        end
      end
    end

    if vector3.Magnitude < 0.01 then
      return nil
    end

    return vector3.Unit
  end
end

function v53.refresh()
  if not v53.enabled or false then
    return
  else
    local v103 = os.clock()
    local refreshT = v53.refreshT or v103

    if v103 - (v53.refreshT or 0) < 0.04 then
      return
    else
      local v104 = math.clamp(v103 - refreshT, 0.0041666666666667, 0.25)
      v53.refreshT = v103
      local character3 = localPlayer.Character
      local humanoidRootPart7 = character3 and character3:FindFirstChild("HumanoidRootPart")
      local humanoid2 = character3 and character3:FindFirstChildOfClass("Humanoid")

      if not humanoidRootPart7 or not humanoid2 then
        return
      else
        local getState = humanoid2:GetState()

        if not (getState == Enum.HumanoidStateType.Jumping
          or getState == Enum.HumanoidStateType.Freefall
          or humanoidRootPart7.AssemblyLinearVelocity.Y > 3) then
          v53.lastSpot = nil
          return
        else
          v53.trackBall(nil, nil, 0)
          local v105 = v53.facing()

          if not v105 or v105.Magnitude < 0.01 then
            return
          else
            local steer = v53.steer

            if typeof(steer) == "Vector3" and steer.Magnitude > 0.01 then
              local lerp = steer:Lerp(v105, 1 - math.exp(-12 * v104))

              if lerp.Magnitude > 0.01 then
                v53.steer = lerp.Unit
              end
            else
              v53.steer = v105
            end

            return
          end
        end
      end
    end
  end
end

function v53.installAim()
  if v53.aimed then
    return
  end

  if not (getrawmetatable and setreadonly and getnamecallmethod) then
    return
  end

  if not interact then
    pcall(function()
      local ballService = replicatedStorage.Packages._Index["sleitnick_knit@1.7.0"].knit.Services:FindFirstChild("BallService")
      local rf = ballService and ballService:FindFirstChild("RF")
      interact = rf and rf:FindFirstChild("Interact")
    end)
  end

  local namecall

  if not interact then
    warn("[VeyraHub] AutoCorner: Interact remote missing")
    return
  else
    local v106 = getrawmetatable(game)
    namecall = v106.__namecall
    setreadonly(v106, false)

    v106.__namecall = newcclosure(function(p14, ...)
      local v107 = { ... }
      local v108 = getnamecallmethod()

      if p14 == interact and v108 == "InvokeServer" then
        local v109 = v107[1]

        if v53.enabled and type(v109) == "table"
          and (v109.Move == "Spike" or v109.Move == "ServeSpike") then
          local steer2 = v53.steer

          if typeof(steer2) == "Vector3" then
            local vector4 = Vector3.new(steer2.X, 0, steer2.Z)

            if vector4.Magnitude > 0.01 then
              local unit3 = (vector4.Unit - Vector3.new(0, 0.35, 0)).Unit
              v109.LookVector = unit3
              v109.Direction = unit3
            end
          end
        end

        return namecall(p14, v109)
      end

      return namecall(p14, unpack(v107))
    end)

    setreadonly(v106, true)

    v53._oldNamecall = namecall
    v53.aimed = true

    return
  end
end

function v53.uninstallAim()
  if not v53.aimed then
    return
  end

  v53.aimed = false
  v53.steer = nil

  pcall(function()
    local v110 = getrawmetatable(game)
    setreadonly(v110, false)
    v110.__namecall = v53._oldNamecall
    setreadonly(v110, true)
  end)
end

local f19

function f19(p15)
  local humanoid3 = p15:FindFirstChildOfClass("Humanoid") or p15:WaitForChild("Humanoid", 5)

  local humanoidRootPart8 = p15:FindFirstChild("HumanoidRootPart")
    or p15:WaitForChild("HumanoidRootPart", 5)

  if not humanoid3 or not humanoidRootPart8 then
    return
  end

  humanoid3:GetPropertyChangedSignal("Jump"):Connect(function()
    if not humanoid3.Jump then
      return
    end

    if v53.enabled then
      task.defer(function()
        local v111 = f17()
        local position = v111 and v111.Position
        local v112 = os.clock()
        task.wait(0.03)

        if v111 and position and v111.Parent then
          v53.trackBall(v111, position, os.clock() - v112)
        end

        local v113 = v53.facing()

        if v113 and v113.Magnitude > 0 then
          v53.steer = v113

          humanoidRootPart8.CFrame = CFrame.lookAt(
            humanoidRootPart8.Position, humanoidRootPart8.Position + v113
          )
        end
      end)

      return
    end
  end)
end

if localPlayer.Character then
  task.spawn(f19, localPlayer.Character)
end

f10(localPlayer.CharacterAdded, f19)

local f20

function f20()
  local currentCamera3 = workspaceService.CurrentCamera

  if not currentCamera3 then
    return nil
  else
    local lookVector2 = currentCamera3.CFrame.LookVector
    local vector5 = Vector3.new(lookVector2.X, 0, lookVector2.Z)

    if vector5.Magnitude < 0.05 then
      return nil
    end

    return vector5.Unit
  end
end

local v114 = 0
local count = 0

local f21

function f21(p16, p17, p18)
  if not p16 or not p16.Parent then
    return
  else
    count = count + 1
    local v115 = count
    local v116 = math.clamp(tonumber(p18) or 0.18, 0.03, 0.6)
    local v117 = math.atan2(-p17.X, -p17.Z)
    local lookVector3 = p16.CFrame.LookVector
    local v118 = math.atan2(-lookVector3.X, -lookVector3.Z)
    local v119 = (v117 - v118 + math.pi) % (math.pi * 2) - math.pi
    local v120 = math.rad(math.clamp(180, 10, 180))

    if v119 > v120 then
      v119 = v120
    elseif v119 < -v120 then
      v119 = -v120
    end

    if math.abs(v119) < math.rad(2) then
      return
    else
      local v121 = os.clock()

      while true do
        if v115 ~= count then
          return
        end

        if not v32 or v53.enabled or false then
          return
        else
          local character4 = localPlayer.Character

          local humanoid4 = character4
          humanoid4 = character4 and character4:FindFirstChildOfClass("Humanoid")

          if not character4 or not p16.Parent or not humanoid4 or humanoid4.Health <= 0 then
            return
          else
            local v122 = math.clamp((os.clock() - v121) / v116, 0, 1)
            local v123 = v118 + v119 * v122

            pcall(function()
              p16.CFrame = CFrame.new(p16.Position) * CFrame.Angles(0, v123, 0)
            end)

            if v122 >= 1 then
              return
            end

            runService.Heartbeat:Wait()
          end
        end
      end

      return
    end
  end
end

local f22, v124

function f22()
  if not v32 then
    return
  elseif v53.enabled then
    return
  else
    local character5 = localPlayer.Character

    if not character5 then
      return
    else
      local humanoidRootPart9 = character5:FindFirstChild("HumanoidRootPart")
      local humanoid5 = character5:FindFirstChildOfClass("Humanoid")

      if not humanoidRootPart9 or not humanoid5 or humanoid5.Health <= 0 then
        return
      elseif os.clock() - v114 < 0.5 then
        return
      else
        local v125 = f20()

        if not v125 then
          return
        end

        v114 = os.clock()
        task.spawn(v124, humanoidRootPart9, v125, 0.05)
        return
      end
    end
  end
end

v124 = f21

local f23

function f23(p19)
  local humanoid6 = p19:FindFirstChildOfClass("Humanoid") or p19:WaitForChild("Humanoid", 5)

  if not humanoid6 then
    return
  end

  humanoid6.StateChanged:Connect(function(p20, p21)
    if p21 == Enum.HumanoidStateType.Jumping then
      task.defer(f22)
    end
  end)

  humanoid6:GetPropertyChangedSignal("Jump"):Connect(function()
    if humanoid6.Jump then
      task.defer(f22)
    end
  end)
end

if localPlayer.Character then
  task.spawn(f23, localPlayer.Character)
end

f10(localPlayer.CharacterAdded, f23)

f10(userInputService.JumpRequest, function()
  if not v32 or v53.enabled then
    return
  end

  task.delay(0.08, function()
    local character6 = localPlayer.Character
    local humanoid7 = character6 and character6:FindFirstChildOfClass("Humanoid")

    if not humanoid7 then
      return
    end

    if humanoid7:GetState() == Enum.HumanoidStateType.Jumping then
      f22()
    end
  end)
end)

local v126 = {
  enabled = false,
  value = 1,
  controller = nil,
  patched = nil,
  link = nil,
  active = false,
  saved = nil,
}

v126.TSH_STYLES = {
  TimeskipShoyo = true,
  TimeskipShoyo2 = true,
  TimeskipShoyo3 = true,
  TimeskipShoyo4 = true,
}

function v126.getController()
  if v126.controller then
    return v126.controller
  else
    local controllers = replicatedFirst:FindFirstChild("Controllers")
    local specialController = controllers and controllers:FindFirstChild("SpecialController")

    if not specialController then
      return nil
    else
      local v127, v128 = pcall(require, specialController)

      if v127 and type(v128) == "table" and v128.ChargeSpring then
        v126.controller = v128
        return v128
      end

      return nil
    end
  end
end

function v126.wearing()
  local v129 = localPlayer
  return v126.TSH_STYLES[tostring(v129:GetAttribute("Gameplay_Style"))] == true
end

function v126.fullValue(p22)
  if p22 and p22.Type == "ActionActivatable" then
    local metadata = p22.Metadata or {}
    return math.clamp(tonumber(metadata.MaxActions) or 1, 1, 2)
  end

  return 1
end

function v126.patch(p23)
  local get

  if v126.patched then
    return true
  else
    local chargeSpring = p23.ChargeSpring

    if type(chargeSpring) ~= "table" then
      return false
    end

    get = chargeSpring.get

    if type(get) ~= "function" then
      return false
    end

    rawset(chargeSpring, "get", function(p24, p25)
      local v130, v131 = pcall(get, p24, p25)

      if v126.enabled then
        return math.min(v126.value, 1)
      end

      return v130 and v131 or 0
    end)

    v126.patched = { spring = chargeSpring, get = get }
    return true
  end
end

function v126.unpatch()
  local patched = v126.patched

  if not patched then
    return
  end

  pcall(function() rawset(patched.spring, "get", patched.get) end)
  v126.patched = nil
end

function v126.rememberState()
  if v126.saved then
    return
  else
    local v132 = localPlayer
    local v133 = localPlayer

    v126.saved = {
      cooldown = v132:GetAttribute("Special_CooldownTimestamp"),
      charge = v133:GetAttribute("Special_Charge"),
    }

    return
  end
end

function v126.restoreState()
  local saved = v126.saved

  if not saved then
    return
  end

  v126.saved = nil

  pcall(function()
    localPlayer:SetAttribute("Special_CooldownTimestamp", saved.cooldown)
    localPlayer:SetAttribute("Special_Charge", saved.charge)
  end)
end

function v126.pump()
  if not v126.wearing() then
    if v126.active then
      v126.active = false
      v126.restoreState()
    end

    return
  else
    local v134 = v126.getController()

    if not v134 then
      return
    end

    if not v126.patched and not v126.patch(v134) then
      return
    else
      v126.rememberState()
      v126.active = true

      local get2 = nil

      if v134.Special and v134.Special.get then
        get2 = v134.Special:get()
      end

      if not get2 then
        return
      else
        v126.value = v126.fullValue(get2)
        local v135 = get2.Type

        if v135 == "Charge" then
          if v134.ChargeVisibility and v134.ChargeVisibility.get
            and v134.ChargeVisibility:get() ~= true then
            v134.ChargeVisibility:set(true)
          end

          if v134.Charge and v134.Charge.set then
            v134.Charge:set(v126.value)
          end

          return
        end

        if v135 == "Activation" then
          if localPlayer:GetAttribute("Special_CooldownTimestamp") ~= 0 then
            localPlayer:SetAttribute("Special_CooldownTimestamp", 0)
          end

          return
        end

        if v135 == "Action" or v135 == "ActionActivatable" then
          local v136 = tonumber((get2.Metadata or {}).Requirement) or 0

          if v136 <= 0 then
            return
          end

          local v137 = v136 * v126.value

          if localPlayer:GetAttribute("Special_Charge") ~= v137 then
            localPlayer:SetAttribute("Special_Charge", v137)
          end

          return
        end

        return
      end
    end
  end
end

function v126.setEnabled(p26)
  local v138

  if p26 then
    v126.enabled = true
    v138 = v126.getController()

    if v138 then
      v126.patch(v138)
      v126.rememberState()
      pcall(function() v138.Debounce = false end)
    end

    if not v126.link then
      v126.link = runService.Heartbeat:Connect(function()
        if v126.enabled then
          pcall(v126.pump)
        end
      end)
    end

    return
  end

  v126.enabled = false

  if v126.link then
    v126.link:Disconnect()
    v126.link = nil
  end

  v126.restoreState()
  v126.active = false

  local controller = v126.controller

  if controller and controller.Charge and controller.Charge.set then
    pcall(function() controller.Charge:set(0) end)
  end

  v126.unpatch()
end

local v139 = {
  enabled = false,
  style = "Samurai",
  patch = nil,
  controller = nil,
  generation = 0,
}

function v139.wearing()
  local controller2 = v139.controller
  local special = controller2 and controller2.Special
  local gameplaySpecial, v140

  if type(special) == "table" and type(special.get) == "function" then
    local v141, v142 = pcall(special.get, special)

    if v141 and type(v142) == "table" and type(v142.Id) == "string" and v142.Id ~= "" then
      return v142.Id == v139.style
    end

    gameplaySpecial = localPlayer:GetAttribute("Gameplay_Special")
    v140 = type(gameplaySpecial) == "string"

    if v140 and gameplaySpecial ~= "" then
      return gameplaySpecial == "Samurai"
    else
      local gameplayStyle = localPlayer:GetAttribute("Gameplay_Style")
      return gameplayStyle == "Samurai" or gameplayStyle == "Samurai2"
    end
  else
    gameplaySpecial = localPlayer:GetAttribute("Gameplay_Special")
    v140 = type(gameplaySpecial) == "string"

    if v140 and gameplaySpecial ~= "" then
      return gameplaySpecial == "Samurai"
    else
      local gameplayStyle2 = localPlayer:GetAttribute("Gameplay_Style")
      return gameplayStyle2 == "Samurai" or gameplayStyle2 == "Samurai2"
    end
  end
end

function v139.utility()
  local content = replicatedStorage:FindFirstChild("Content")
  local special2 = content and content:FindFirstChild("Special")
  local findFirstChild = special2 and special2:FindFirstChild(v139.style)
  local utility = findFirstChild and findFirstChild:FindFirstChild("Utility")

  if not utility then
    return nil, "Ronin's charge module is unavailable"
  else
    local v143, v144 = pcall(require, utility)

    if not v143 or type(v144) ~= "table" or type(v144.computeSpecialCharge) ~= "function" then
      return nil, "Ronin's charge calculation is unavailable"
    end

    return v144
  end
end

function v139.release()
  v139.enabled = false
  v139.controller = nil
  v139.generation = v139.generation + 1

  local patch = v139.patch
  v139.patch = nil

  if patch and patch.utility.computeSpecialCharge == patch.wrapper then
    patch.utility.computeSpecialCharge = patch.original
  end

  if patch and patch.heldWrapper and patch.utility.computeHeldSpecialCharge == patch.heldWrapper then
    patch.utility.computeHeldSpecialCharge = patch.heldOriginal
  end

  if patch and patch.endWrapper and patch.utility.endCharge == patch.endWrapper then
    patch.utility.endCharge = patch.endOriginal
  end
end

function v139.setEnabled(p27)
  local v145, v146, v147, computeSpecialCharge, f24, computeHeldSpecialCharge, v148, endCharge,
    v149, configuration

  if not p27 then
    v139.release()
    return true
  else
    local patch2 = v139.patch

    if patch2
      and patch2.utility.computeSpecialCharge == patch2.wrapper
      and (not patch2.heldWrapper
        or patch2.utility.computeHeldSpecialCharge == patch2.heldWrapper)
      and (not patch2.endWrapper or patch2.utility.endCharge == patch2.endWrapper) then
      v139.enabled = true
      return true
    else
      v139.release()
      local generation = v139.generation
      local v150
      v147, v150 = v139.utility()

      if generation ~= v139.generation then
        return true
      elseif not v147 then
        return false, v150
      else
        local v151, v152 = pcall(function()
          local controllers2 = replicatedFirst:FindFirstChild("Controllers")

          local specialController2 = controllers2
            and controllers2:FindFirstChild("SpecialController")

          return specialController2 and require(specialController2)
        end)

        if generation ~= v139.generation then
          return true
        end

        if v151 and type(v152) == "table" then
          v139.controller = v152
        end

        computeSpecialCharge = v147.computeSpecialCharge

        function f24(p28, p29, p30, ...)
          local enabled = v139.enabled

          local v153 = enabled and p28 == localPlayer and v139.wearing()
            and type(p29) == "number" and p29 > 0 and p29 < math.huge and type(p30) == "number"
            and p30 >= p29 and p30 < math.huge

          if v153 then
            return 1
          end

          return computeSpecialCharge(p28, p29, p30, ...)
        end

        computeHeldSpecialCharge = v147.computeHeldSpecialCharge
        v148 = nil

        if type(computeHeldSpecialCharge) == "function" then
          function v148(p31, p32, ...)
            if v139.enabled and p31 == localPlayer and v139.wearing() and type(p32) == "number"
              and p32 >= 0 and p32 < math.huge then
              return 1
            end

            return computeHeldSpecialCharge(p31, p32, ...)
          end
        end

        endCharge = v147.endCharge
        v149 = nil

        if type(endCharge) == "function" then
          configuration = v147.Configuration

          if type(configuration) ~= "table" or type(configuration.ChargeTimestampId) ~= "string"
            or configuration.ChargeTimestampId == ""
            or type(configuration.ChargeTime) ~= "number"
            or not (configuration.ChargeTime > 0 and configuration.ChargeTime < math.huge) then
            v139.controller = nil
            return false, "Ronin's charge timing is unavailable"
          end

          function v149(p33, ...)
            local generation2 = v139.generation
            local enabled2 = v139.enabled and p33 == localPlayer and v139.wearing()
            local getAttribute

            if enabled2 then
              getAttribute = p33:GetAttribute("Special_" .. configuration.ChargeTimestampId)
            end

            local v154 = type(getAttribute) == "number" and getAttribute > 0
              and getAttribute < math.huge

            local function f25(p34, p35, ...)
              local chargeTime = configuration.ChargeTime
              local v155 = v154

              if v154 then
                local enabled3 = v139.enabled

                local v156 = enabled3 and generation2 == v139.generation and v139.wearing()
                  and type(p35) == "number" and p35 >= 0 and p35 < math.huge
                  and type(chargeTime) == "number" and chargeTime > 0 and chargeTime < math.huge

                v155 = v156
              end

              if v155 then
                return 1, math.max(p35, chargeTime), ...
              end

              return p34, p35, ...
            end

            return f25(endCharge(p33, ...))
          end

          v145 = not pcall(function()
            v147.computeSpecialCharge = f24

            if v148 then
              v147.computeHeldSpecialCharge = v148
            end

            if v149 then
              v147.endCharge = v149
            end
          end)

          v146 = v145

          v146 = v145 or v147.computeSpecialCharge ~= f24
            or v148 and v147.computeHeldSpecialCharge ~= v148 or v149 and v147.endCharge ~= v149

          if v146 then
            if v147.computeSpecialCharge == f24 then
              v147.computeSpecialCharge = computeSpecialCharge
            end

            if v148 and v147.computeHeldSpecialCharge == v148 then
              v147.computeHeldSpecialCharge = computeHeldSpecialCharge
            end

            if v149 and v147.endCharge == v149 then
              v147.endCharge = endCharge
            end

            v139.controller = nil
            return false, "Ronin Bar Lock could not connect to the charge calculation"
          end

          v139.patch = {
            utility = v147,
            original = computeSpecialCharge,
            wrapper = f24,
            heldOriginal = computeHeldSpecialCharge,
            heldWrapper = v148,
            endOriginal = endCharge,
            endWrapper = v149,
          }

          v139.enabled = true

          return true
        end

        v145 = not pcall(function()
          v147.computeSpecialCharge = f24

          if v148 then
            v147.computeHeldSpecialCharge = v148
          end

          if v149 then
            v147.endCharge = v149
          end
        end)

        v146 = v145

        v146 = v145 or v147.computeSpecialCharge ~= f24
          or v148 and v147.computeHeldSpecialCharge ~= v148 or v149 and v147.endCharge ~= v149

        if v146 then
          if v147.computeSpecialCharge == f24 then
            v147.computeSpecialCharge = computeSpecialCharge
          end

          if v148 and v147.computeHeldSpecialCharge == v148 then
            v147.computeHeldSpecialCharge = computeHeldSpecialCharge
          end

          if v149 and v147.endCharge == v149 then
            v147.endCharge = endCharge
          end

          v139.controller = nil
          return false, "Ronin Bar Lock could not connect to the charge calculation"
        end

        v139.patch = {
          utility = v147,
          original = computeSpecialCharge,
          wrapper = f24,
          heldOriginal = computeHeldSpecialCharge,
          heldWrapper = v148,
          endOriginal = endCharge,
          endWrapper = v149,
        }

        v139.enabled = true

        return true
      end
    end
  end
end

local v157 = { enabled = false, patch = nil }

function v157.restore()
  v157.enabled = false
  v157.patch = nil
end

function v157.setEnabled(p36)
  local v158, chargeBar, evaluate

  if not p36 then
    v157.restore()
    return true
  elseif v157.enabled then
    return true
  else
    local controllers3 = replicatedFirst:FindFirstChild("Controllers")
    local specialController3 = controllers3 and controllers3:FindFirstChild("SpecialController")

    if not specialController3 then
      return false
    else
      local v159
      v159, v158 = pcall(require, specialController3)

      if not v159 or type(v158) ~= "table" then
        return false
      end

      chargeBar = v158.ChargeBar

      if type(chargeBar) ~= "table" or type(chargeBar.Evaluate) ~= "function" then
        return false
      end

      if type(v158.Special) ~= "table" or type(v158.Special.get) ~= "function" then
        return false
      else
        evaluate = chargeBar.Evaluate

        local v160 = { bar = chargeBar, ownEvaluate = rawget(chargeBar, "Evaluate") }

        function v160.wrapper(p37, ...)
          local v161 = evaluate(p37, ...)

          if v157.enabled and p37 == chargeBar and type(v161) == "number" then
            local get3 = v158.Special:get()

            if get3 and get3.Id == "Kazana"
              and localPlayer:GetAttribute("Special_ChargeJumpDisabled") ~= true then
              return 1
            end

            return v161
          end

          return v161
        end

        if not pcall(rawset, chargeBar, "Evaluate", v160.wrapper) then
          return false
        end

        v157.patch = v160
        v157.enabled = true

        return true
      end
    end
  end
end

local f26

function f26(p38)
  local index11 = p38

  local v162, v163 = pcall(function()
    if not index11 then
      local packages = replicatedStorage:FindFirstChild("Packages")
      index11 = packages and packages:FindFirstChild("_Index")
    end

    if not index11 then
      return nil
    else
      local sleitnickKnit170 = index11:FindFirstChild("sleitnick_knit@1.7.0")

      if not sleitnickKnit170 then
        for index12, value10 in ipairs(index11:GetChildren()) do
          local name = value10.Name

          if type(name) == "string" and name:find("sleitnick_knit", 1, true) then
            sleitnickKnit170 = value10
            break
          end
        end
      end

      if not sleitnickKnit170 then
        return nil
      else
        local knit = sleitnickKnit170:FindFirstChild("knit")
        return knit and knit:FindFirstChild("Services")
      end
    end
  end)

  if v162 then
    return v163
  end

  return nil
end

task.spawn(function()
  pcall(function()
    local waitForChild = replicatedStorage:WaitForChild("Packages", 8)

    if not waitForChild then
      return
    else
      local waitForChild2 = waitForChild:WaitForChild("_Index", 8)

      if not waitForChild2 then
        return
      else
        if not waitForChild2:FindFirstChild("sleitnick_knit@1.7.0") then
          task.wait(2)
        end

        local v164 = f26(waitForChild2)

        if not v164 then
          return
        else
          local ballService2 = v164:FindFirstChild("BallService")
          local rf2 = ballService2 and ballService2:FindFirstChild("RF")

          if rf2 then
            interact = rf2:FindFirstChild("Interact")
          end

          return
        end
      end
    end
  end)
end)

local f27, v165

function f27(p39)
  if v165[p39] then
    return true
  else
    local v166 = string.lower(tostring(p39 or ""))
    local v167 = v166 == "requestban"
    local v168 = v167

    if not v167 then
      local v169 = v166 == "requestpartykick"
      local v170 = v169

      if not v169 then
        local v171 = v166 == "playerbanned"
        local v172 = v171

        if not v171 then
          local v173 = v166 == "interact"
          local v174 = v173

          if not v173 then
            local v175 = v166 == "serve"

            local v176 = v175 or v166 == "jump" or v166 == "registermoved" or v166 == "roll"
              or v166 == "selectslot" or v166 == "selectchance" or v166 == "updatekeybind"
              or v166 == "useability" or v166 == "actionbypass"

            v174 = v176
          end

          v172 = v174
        end

        v170 = v172
      end

      v168 = v170
    end

    if v168 then
      return false
    end

    if v166:find("cheat") or v166:find("exploit") or v166:find("flag") or v166:find("anticheat")
      or v166:find("suspicious") or v166:find("detection") then
      return true
    end

    return false
  end
end

v165 = {
  SetFlag = true,
  ProccessActionBypasses = true,
  ProcessActionBypasses = true,
  ReportPlayer = true,
  FlagPlayer = true,
  ReportCheat = true,
  CheatFlag = true,
  ExploitFlag = true,
  CheatDetected = true,
  SecurityAlert = true,
  SecurityFlag = true,
  DetectionEvent = true,
  ClientFlag = true,
  ActionFlag = true,
  AntiCheatRemote = true,
  ACRemote = true,
  CheckBypass = true,
  InvalidMove = true,
  SuspiciousActivity = true,
  VerifyClient = true,
  ExploitDetected = true,
  FlagAccount = true,
  ReportExploit = true,
  KickMe = true,
  BanMe = true,
}

local f28

function f28(p40)
  return tostring(p40.Name or "")
end

local f29

function f29(p41, p42)
  if v31 and p41 == "Interact" and type(p42[1]) == "table" then
    local v177 = p42[1]
    local currentCamera4 = workspace.CurrentCamera

    if currentCamera4 and v177.LookVector ~= nil then
      local lookVector4 = currentCamera4.CFrame.LookVector
      local y = typeof(v177.LookVector) == "Vector3" and v177.LookVector.Y or 0
      local vector6 = Vector3.new(lookVector4.X, y, lookVector4.Z)

      if vector6.Magnitude > 0.001 then
        v177.LookVector = vector6.Unit
      end
    end
  end
end

local f30

function f30(p43, p44)
  if v29 and p43 == "Serve" and p44[2] ~= nil then
    p44[2] = 1
  end
end

local v178 = nil
local v179 = {}

local v180, v181 = pcall(hookmetamethod, game, "__namecall", newcclosure(function(p45, ...)
  local v182 = getnamecallmethod()

  if v182 ~= "InvokeServer" and v182 ~= "FireServer" then
    return v178(p45, ...)
  else
    local v183, v184 = pcall(f28, p45)
    local v185 = v183 and v184 or ""
    local v186 = v179[v185]

    if v186 == nil then
      v186 = f27(v185) and true or false

      if #v185 <= 64 then
        v179[v185] = v186
      end
    end

    if v186 then
      return
    end

    if v185 ~= "Interact" and v185 ~= "Serve" then
      return v178(p45, ...)
    else
      local v187 = { ... }

      pcall(f29, v185, v187)
      pcall(f30, v185, v187)

      return v178(p45, unpack(v187, 1, select("#", ...)))
    end
  end
end))

v178 = v180 and v181 or nil
local v188 = true

local v189 = {
  "ask_snapaple", "llotiiee", "Vezire123", "astratoka", "SneakyTiki1", "StarlightStarbrighht",
  "7Stxqr3", "xToruz", "koalacoco345", "Chrisdaman1122", "LebronjamesEl7a2e2ee", "PineCrumb",
  "HeyCrafted", "Dondred02", "Place_Reboot", "noahrepublic", "KumagawasFiction",
  "T0tallyN0tATr0ll", "Protori", "BarDowned", "GoodSirVolleyball",
}

local v190 = {}
local v191 = {}
local v192 = {}

for i = 1, #v189 do
  v192[i] = string.lower(v189[i])
end

local f31

function f31(p46)
  local v193 = not p46 or p46 == localPlayer
  local rank

  if v193 then
    return false, ""
  else
    local lower = tostring(p46.Name or ""):lower()
    local lower2 = tostring(p46.DisplayName or ""):lower()

    for index13, value11 in ipairs(v192) do
      if lower == value11 or lower2 == value11 then
        return true, p46.Name .. " (Staff List)"
      end
    end

    rank = nil
    local v194 = v190[p46]

    if v194 and os.clock() - v194.t < 60 then
      rank = v194.rank
    elseif pcall(function() rank = p46:GetRankInGroup(35330702) end)
      and type(rank) == "number" then
      v190[p46] = { t = os.clock(), rank = rank }
      v191[p46] = nil
    else
      rank = nil
      v191[p46] = true
    end

    if type(rank) == "number" and rank >= 50 then
      return true, p46.Name .. " (Group Rank: " .. tostring(rank) .. ")"
    end

    return false, ""
  end
end

local f32

function f32()
  for index14, value12 in ipairs(players:GetPlayers()) do
    if f11(value12, 1) then
      return true
    end
  end

  return false
end

function f11(p47, p48)
  local v195 = p48

  if not v188 or false then
    return false
  end

  if not p47 or p47 == localPlayer or not p47.Parent then
    return false
  else
    local v196, v197 = f31(p47)

    if v196 then
      localPlayer:Kick("Veyra Hub: Staff member detected [" .. tostring(v197)
        .. "]. Safety kick activated.")

      return true
    end

    v195 = v195 or 1

    if v191[p47] and v195 < 4 then
      task.delay(4, function() f11(p47, v195 + 1) end)
    end

    return false
  end
end

local f33

function f33(p49)
  f11(p49, 1)
end

f10(players.PlayerAdded, f33)
spawn(function() task.wait(2) end)

local f34

function f34(p50, p51)
  local v198 = type(p50)

  if v198 == "string" then
    p51[#p51 + 1] = p50
  elseif v198 == "table" then
    for key, value13 in pairs(p50) do
      f34(value13, p51)
    end
  elseif v198 == "userdata" then
    pcall(function() p51[#p51 + 1] = tostring(p50) end)
  end
end

local v199 = false

function f7()
  if v199 or not v45 then
    return
  end

  v199 = true

  task.spawn(function()
    while v45 and true do
      task.wait(math.max(0.12, v46))
    end

    v199 = false
  end)
end

local connect2 = nil

local f35

function f35(p52)
  if p52 then
    if not connect2 then
      connect2 = runService.Heartbeat:Connect(function() end)
    end
  elseif connect2 then
    connect2:Disconnect()
    connect2 = nil
  end
end

-- https://discord.gg/AwGHNh7Z7T
local v200 = {}
local v201 = {}
local v202 = {}

local f36

function f36(p53)
  if v201[p53] then
    if v201[p53].Line then
      v201[p53].Line:Destroy()
    end

    v201[p53] = nil
  end
end

local f37

function f37()
  for key2, value14 in pairs(v200) do
  end

  v200 = {}
end

local f38

function f38()
  for key3, value15 in pairs(v201) do
  end

  v201 = {}
end

local v203 = {}

local f39

function f39(p54)
  if v200[p54] then
    v200[p54]:Destroy()
    v200[p54] = nil
  end
end

local f40

function f40(p55)
  if v202[p55] then
    return
  else
    local v204, v205 = pcall(function()
      return p55:GetPropertyChangedSignal("Team"):Connect(function()
        pcall(function() f36(p55) end)
        pcall(function() f39(p55) end)
        v203[p55] = nil
      end)
    end)

    if v204 and v205 then
      v202[p55] = v205
    end

    return
  end
end

local team = localPlayer:GetPropertyChangedSignal("Team")

local f41

function f41()
  pcall(f38)
  pcall(f37)
  v203 = {}
end

local f42

function f42()
  for key4, value16 in pairs(workspace:GetChildren()) do
    local v206 = tostring(value16.Name or "")

    if (v206:find("CLIENT_BALL") or v206:find("BALL")) and value16:IsA("Model") then
      local extendedHitbox = value16:FindFirstChild("ExtendedHitbox")

      if extendedHitbox then
        pcall(function() extendedHitbox:Destroy() end)
      end
    end
  end
end

team:Connect(f41)

local f43

function f43(p56, enabled4)
  for key5, value17 in pairs(p56:GetDescendants()) do
    if value17:IsA("BillboardGui") or value17:IsA("SurfaceGui") then
      local lower3 = (value17.Name or ""):lower()

      if lower3:find("name") or lower3:find("tag") or lower3:find("overhead")
        or lower3:find("rank") then
        value17.Enabled = enabled4
      end
    end
  end
end

local f44, v207

function f44(p57)
  local v208, humanoid8

  if not p57 then
    return
  else
    v208 = v34[p57]
    local character7 = p57.Character

    if character7 and v208 then
      humanoid8 = character7:FindFirstChildOfClass("Humanoid")

      if humanoid8 then
        pcall(function()
          humanoid8.NameDisplayDistance = v208.NameDisplayDistance or 100

          humanoid8.DisplayDistanceType = v208.DisplayDistanceType
            or Enum.HumanoidDisplayDistanceType.Viewer
        end)
      end

      v207(character7, true)
    end

    v34[p57] = nil
    return
  end
end

local f45

function f45(p58)
  local humanoid9

  if not p58 then
    return
  else
    local character8 = p58.Character

    if not character8 then
      return
    end

    humanoid9 = character8:FindFirstChildOfClass("Humanoid")

    if humanoid9 then
      if v34[p58] == nil then
        v34[p58] = {
          NameDisplayDistance = humanoid9.NameDisplayDistance,
          DisplayDistanceType = humanoid9.DisplayDistanceType,
        }
      end

      pcall(function()
        humanoid9.NameDisplayDistance = 0
        humanoid9.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
      end)
    end

    v207(character8, false)
    return
  end
end

v207 = f43

local f46

function f46()
  for key6, value18 in pairs(players:GetPlayers()) do
    f45(value18)
  end
end

local f47

function f47()
  for key7, value19 in pairs(players:GetPlayers()) do
    f44(value19)
  end

  v34 = {}
end

f10(players.PlayerAdded, function(p59)
  f40(p59)

  p59.CharacterAdded:Connect(function()
    if v30 then
      task.defer(function() f45(p59) end)
    end
  end)
end)

for key8, value20 in pairs(players:GetPlayers()) do
  local v209 = value20
  f40(v209)

  v209.CharacterAdded:Connect(function()
    if v30 then
      task.defer(function() f45(v209) end)
    end
  end)
end

local v210 = false

function f8()
  if v210 or not v30 then
    return
  end

  v210 = true

  task.spawn(function()
    while v30 and true do
      task.wait(3)

      if v30 then
        pcall(f46)
      end
    end

    v210 = false
  end)
end

local color4 = Color3.fromRGB(0, 225, 255)
local color5 = Color3.fromRGB(170, 0, 255)

local setStatus

function setStatus(p60)
  if v28.status == p60 then
    return
  end

  v28.status = p60

  if v28.statusLabel then
    pcall(function() v28.statusLabel:SetText("State: " .. p60) end)
  end
end

v28 = {
  enabled = false,
  lineColor = color4,
  landColor = color5,
  transparency = 0.55,
  circleSize = 7,
  gravityScale = 1,
  folder = nil,
  segments = {},
  disc = nil,
  halo = nil,
  lastUpdate = 0,
  ball = nil,
  motion = {},
  deepCache = {},
  deepT = -10,
  samples = {},
  gravity = nil,
  smoothLand = nil,
  status = "off",
  statusLabel = nil,
  lastWarn = 0,
  shot = nil,
  alpha = 0,
  visible = false,
  renderConn = nil,
  velFiltered = nil,
  useBeams = true,
  rig = nil,
  atts = {},
  beams = {},
}

v28.setStatus = setStatus

function v28.container()
  local veyraBallESP = v28.folder

  if veyraBallESP and veyraBallESP.Parent then
    return veyraBallESP
  end

  veyraBallESP = Instance.new("Folder")
  veyraBallESP.Name = "VeyraBallESP"

  if not pcall(function() veyraBallESP.Parent = workspaceService.CurrentCamera end)
    or not veyraBallESP.Parent then
    pcall(function() veyraBallESP.Parent = workspaceService end)
  end

  v28.folder = veyraBallESP
  return veyraBallESP
end

function v28.ballPartOf(p61)
  local primaryPart = p61.PrimaryPart or p61:FindFirstChildWhichIsA("BasePart")

  if primaryPart and primaryPart.Name == "ExtendedHitbox" then
    primaryPart = nil

    for index15, value21 in ipairs(p61:GetDescendants()) do
      if value21:IsA("BasePart") and value21.Name ~= "ExtendedHitbox" then
        primaryPart = value21
        break
      end
    end
  end

  return primaryPart
end

function v28.cheapCandidates()
  local v211 = {}

  for index16, value22 in ipairs(workspaceService:GetChildren()) do
    local name2 = value22.Name

    if type(name2) == "string" and name2:find("CLIENT_BALL", 1, true) then
      local v212 = nil

      if value22:IsA("Model") then
        v212 = v28.ballPartOf(value22)
      elseif value22:IsA("BasePart") then
        v212 = value22
      end

      if v212 then
        v211[#v211 + 1] = v212
      end
    end
  end

  return v211
end

function v28.deepScan()
  return {}
end

function v28.observe(p62)
  local v213 = os.clock()
  local motion = v28.motion

  for index17, value23 in ipairs(p62) do
    local v214 = motion[value23]

    if v214 then
      local v215 = v213 - v214.t

      if v215 > 0.008 then
        v214.vel = (value23.Position - v214.pos) / v215
        v214.speed = v214.vel.Magnitude
        v214.pos = value23.Position
        v214.t = v213
      end
    else
      motion[value23] = {
        t = v213,
        pos = value23.Position,
        vel = Vector3.new(0, 0, 0),
        speed = 0,
      }
    end
  end

  for key9 in pairs(motion) do
    if not key9.Parent then
      motion[key9] = nil
    end
  end
end

function v28.speedOf(p63)
  local magnitude3 = p63.AssemblyLinearVelocity.Magnitude

  if magnitude3 >= 1 then
    return magnitude3
  else
    local v216 = v28.motion[p63]
    return v216 and v216.speed or 0
  end
end

function v28.velocityOf(p64)
  local assemblyLinearVelocity = p64.AssemblyLinearVelocity

  if assemblyLinearVelocity.Magnitude >= 1 then
    return assemblyLinearVelocity
  else
    local v217 = v28.motion[p64]
    return v217 and v217.vel or assemblyLinearVelocity
  end
end

function v28.pick()
  local v218 = v28.cheapCandidates()

  if #v218 == 0 then
    local v219 = os.clock()

    if v219 - v28.deepT > 1.5 then
      v28.deepT = v219
      v28.deepCache = v28.deepScan()
    end

    for index18, value24 in ipairs(v28.deepCache) do
      if value24 and value24.Parent then
        v218[#v218 + 1] = value24
      end
    end
  end

  if #v218 == 0 then
    return nil
  else
    v28.observe(v218)
    local character9 = localPlayer.Character

    local humanoidRootPart10 = character9
    humanoidRootPart10 = character9 and localPlayer.Character:FindFirstChild("HumanoidRootPart")

    local position2 = humanoidRootPart10 and humanoidRootPart10.Position

    local vector7 = position2
    vector7 = position2 or Vector3.new(0, 0, 0)

    local v220 = nil
    local v221 = -math.huge
    local ball = v28.ball

    for index19, value25 in ipairs(v218) do
      local v222 = -(value25.Position - vector7).Magnitude

      if v28.speedOf(value25) >= 2 then
        v222 = v222 + 1000
      end

      if value25 == ball then
        v222 = v222 + 25
      end

      if v222 > v221 then
        v220 = value25
        v221 = v222
      end
    end

    return v220
  end
end

function v28.sample(p65)
  local samples = v28.samples
  local v223 = os.clock()
  samples[#samples + 1] = { t = v223, p = p65.Position }

  while #samples > 4 do
    table.remove(samples, 1)
  end

  local v224 = v28.velocityOf(p65)

  if #samples >= 3 then
    local v225 = samples[#samples - 1]
    local v226 = samples[#samples]
    local v227 = samples[#samples - 2]
    local v228 = v225.t - v227.t
    local v229 = v226.t - v225.t

    if v228 > 0.001 and v229 > 0.001 then
      local v230 = -((v226.p.Y - v225.p.Y) / v229 - (v225.p.Y - v227.p.Y) / v228)
        / ((v228 + v229) * 0.5)

      if v230 > 20 and v230 < 3000 then
        local v231 = v28
        v231.gravity = v28.gravity and v28.gravity * 0.7 + v230 * 0.3 or v230
      end
    end
  end

  return v224
end

function v28.effectiveGravity()
  local gravity = v28.gravity

  if not gravity or gravity <= 0 then
    gravity = workspaceService.Gravity
  end

  if not gravity or gravity <= 0 then
    gravity = 196.2
  end

  return gravity * (v28.gravityScale or 1)
end

function v28.rayParams()
  local raycastParams = RaycastParams.new()

  if not pcall(function() raycastParams.FilterType = Enum.RaycastFilterType.Exclude end) then
    pcall(function() raycastParams.FilterType = Enum.RaycastFilterType.Blacklist end)
  end

  local v232 = {}

  if v28.folder then
    table.insert(v232, v28.folder)
  end

  for index20, value26 in ipairs(players:GetPlayers()) do
    if value26.Character then
      table.insert(v232, value26.Character)
    end
  end

  local ball2 = v28.ball

  if ball2 then
    table.insert(v232, ball2.Parent or ball2)
  end

  raycastParams.FilterDescendantsInstances = v232
  raycastParams.IgnoreWater = true

  return raycastParams
end

function v28.groundY(p66, p67)
  local raycast = workspaceService:Raycast(p66, Vector3.new(0, -500, 0), p67)
  local y2

  if raycast then
    y2 = raycast.Position.Y
  end

  if not y2 then
    local v233, v234, v235, v236 = pcall(v53.bounds)

    if v233 and type(v236) == "number" then
      y2 = v236
    end
  end

  return y2 or 0
end

function v28.solve(p68, p69, p70, p71)
  if p71 <= 0 then
    return nil
  else
    local v237 = p69.Y * p69.Y + 2 * p71 * (p68.Y - p70)

    if v237 < 0 then
      return nil
    else
      local v238 = (p69.Y + math.sqrt(v237)) / p71

      if v238 ~= v238 or v238 <= 0 or v238 > 6 then
        return nil
      end

      return v238
    end
  end
end

function v28.samplePath(p72, p73, p74, p75)
  local v239 = {}
  local v240 = -1

  while true do
    v240 = 1 + v240

    if not (33 >= v240) then
      break
    end

    local v241 = v240
    local v242 = p74 * (v241 / 33)

    v239[v241 + 1] = Vector3.new(
      p72.X + p73.X * v242, p72.Y + p73.Y * v242 - 0.5 * p75 * v242 * v242, p72.Z + p73.Z * v242
    )
  end

  return v239
end

function v28.segment(p76)
  local veyraBallPath = v28.segments[p76]

  if veyraBallPath and veyraBallPath.Parent then
    return veyraBallPath
  end

  veyraBallPath = Instance.new("Part")
  veyraBallPath.Name = "VeyraBallPath"
  veyraBallPath.Anchored = true
  veyraBallPath.CanCollide = false
  veyraBallPath.CastShadow = false
  veyraBallPath.Material = Enum.Material.Neon
  veyraBallPath.Size = Vector3.new(0.2, 0.2, 1)
  veyraBallPath.Color = v28.lineColor

  pcall(function()
    veyraBallPath.CanQuery = false
    veyraBallPath.CanTouch = false
    veyraBallPath.Massless = true
  end)

  veyraBallPath.Parent = v28.container()
  v28.segments[p76] = veyraBallPath
  return veyraBallPath
end

function v28.rigPart()
  local veyraBallRig = v28.rig

  if veyraBallRig and veyraBallRig.Parent then
    return veyraBallRig
  else
    veyraBallRig = Instance.new("Part")
    veyraBallRig.Name = "VeyraBallRig"
    veyraBallRig.Anchored = true
    veyraBallRig.CanCollide = false
    veyraBallRig.CastShadow = false
    veyraBallRig.Transparency = 1
    veyraBallRig.Size = Vector3.new(0.05, 0.05, 0.05)
    veyraBallRig.CFrame = CFrame.new()

    pcall(function()
      veyraBallRig.CanQuery = false
      veyraBallRig.CanTouch = false
      veyraBallRig.Massless = true
    end)

    veyraBallRig.Parent = v28.container()
    v28.rig = veyraBallRig
    local v243 = v28
    v28.atts = {}
    v243.beams = {}
    return veyraBallRig
  end
end

function v28.knot(p77)
  local v244 = v28.atts[p77]

  if v244 and v244.Parent then
    return v244
  else
    local attachment = Instance.new("Attachment")
    attachment.Name = "VeyraKnot" .. p77
    attachment.Parent = v28.rigPart()

    v28.atts[p77] = attachment
    return attachment
  end
end

function v28.beam(p78)
  local v245 = v28.beams[p78]

  if v245 and v245.Parent then
    return v245
  else
    local beam = Instance.new("Beam")
    beam.Name = "VeyraBallBeam" .. p78
    beam.FaceCamera = true
    beam.LightInfluence = 0
    beam.Segments = 16
    beam.Parent = v28.rigPart()

    v28.beams[p78] = beam
    return beam
  end
end

function v28.drawBeams(p79, p80, p81, p82, p83)
  if not v28.useBeams then
    return false
  end

  if not pcall(function()
    local v246 = p81 / 5
    local vector8 = Vector3.new(0, 1, 0)

    for j = 0, 5 do
      local v247 = v246 * j
      local v248 = p79 + p80 * v247 - vector8 * (0.5 * p82 * v247 * v247)
      local vector9 = p80 - vector8 * (p82 * v247)

      if vector9.Magnitude < 0.01 then
        vector9 = Vector3.new(0, -1, 0)
      end

      local v249 = v28.knot(j + 1)
      v249.CFrame = CFrame.new(v248, v248 + vector9.Unit) * CFrame.Angles(0, math.rad(90), 0)
      v249:SetAttribute("Speed", vector9.Magnitude)
    end

    local count2 = 0

    while true do
      count2 = 1 + count2

      if not (count2 <= 5) then
        break
      end

      local v250 = count2
      local v251 = v28.knot(v250)
      local v252 = v28.knot(v250 + 1)
      local v253 = (v250 - 1) / 5
      local v254 = v250 / 5

      local v255 = v28.beam(v250)
      v255.Attachment0 = v251
      v255.Attachment1 = v252
      v255.CurveSize0 = (v251:GetAttribute("Speed") or 0) * v246 / 3
      v255.CurveSize1 = (v252:GetAttribute("Speed") or 0) * v246 / 3
      v255.Width0 = 0.26 - 0.13 * v253
      v255.Width1 = 0.26 - 0.13 * v254

      local lineColor = v28.lineColor
      local v256 = math.clamp((v253 - 0.6) / 0.4, 0, 1)
      local lerp2 = lineColor:Lerp(v28.landColor, v256 * 0.6)
      local lineColor2 = v28.lineColor

      v255.Color = ColorSequence.new(lerp2, lineColor2:Lerp(
        v28.landColor, math.clamp((v254 - 0.6) / 0.4, 0, 1) * 0.6
      ))

      local v257 = math.clamp(v28.transparency + 0.28 * v253, 0, 0.97)
      local v258 = math.clamp(v28.transparency + 0.28 * v254, 0, 0.97)

      v255.Transparency = NumberSequence.new(1 - (1 - v257) * p83, 1 - (1 - v258) * p83)
      v255.Enabled = true
    end
  end) then
    v28.useBeams = false
    v28.hideBeams()
    return false
  end

  for key10, value27 in pairs(v28.segments) do
    if value27 then
      value27.Transparency = 1
    end
  end

  return true
end

function v28.hideBeams()
  for key11, value28 in pairs(v28.beams) do
    local v259 = value28

    if v259 then
      pcall(function() v259.Enabled = false end)
    end
  end
end

function v28.drawPath(p84, p85)
  local count3 = 0
  local v260 = p85 or 1
  local v261 = #p84

  for k = 1, v261 - 1 do
    local v262 = p84[k]
    local v263 = p84[k + 1]
    local v264 = v263 - v262
    local magnitude4 = v264.Magnitude

    if magnitude4 > 0.01 then
      count3 = count3 + 1
      local v265 = v28.segment(count3)
      local v266 = k / v261
      local v267 = 0.26 - 0.13 * v266

      v265.Size = Vector3.new(v267, v267, magnitude4 + 0.18)
      v265.CFrame = CFrame.new(v262 + v264 * 0.5, v263)

      local v268 = math.clamp((v266 - 0.65) / 0.35, 0, 1)

      v265.Color = v28.lineColor:Lerp(v28.landColor, v268 * 0.55)
      v265.Transparency = 1 - (1 - math.clamp(v28.transparency + 0.28 * v266, 0, 0.97)) * v260

      if not v265.Parent then
        v265.Parent = v28.container()
      end
    end
  end

  local v269 = #v28.segments
  local v270 = count3 + 1 - 1

  while true do
    v270 = 1 + v270

    if not (v270 <= v269) then
      break
    end

    local v271 = v28.segments[v270]

    if v271 then
      v271.Transparency = 1
    end
  end

  return count3
end

function v28.marker(p86, p87)
  local veyraBallLanding = v28[p86]

  if veyraBallLanding and veyraBallLanding.Parent then
    return veyraBallLanding
  end

  veyraBallLanding = Instance.new("Part")
  veyraBallLanding.Name = "VeyraBallLanding"
  veyraBallLanding.Shape = Enum.PartType.Cylinder
  veyraBallLanding.Anchored = true
  veyraBallLanding.CanCollide = false
  veyraBallLanding.CastShadow = false
  veyraBallLanding.Material = Enum.Material.Neon
  veyraBallLanding.Size = Vector3.new(p87, 1, 1)
  veyraBallLanding.Color = v28.landColor

  pcall(function()
    veyraBallLanding.CanQuery = false
    veyraBallLanding.CanTouch = false
    veyraBallLanding.Massless = true
  end)

  veyraBallLanding.Parent = v28.container()
  v28[p86] = veyraBallLanding
  return veyraBallLanding
end

function v28.drawLanding(p88, p89, p90)
  local v272 = p90 or 1
  local v273 = os.clock()
  local v274 = math.sin(v273 * 5.5)
  local v275 = math.max(v28.circleSize, 1) * (1 + 0.05 * v274)

  local v276 = v28.marker("disc", 0.14)
  v276.Size = Vector3.new(0.14, v275, v275)

  v276.CFrame = CFrame.new(p88 + p89 * 0.06, p88 + p89 * 1.06)
    * CFrame.Angles(0, math.rad(90), 0)

  v276.Color = v28.landColor
  v276.Transparency = 1 - (1 - math.clamp(v28.transparency * 0.6, 0, 0.9)) * v272

  local v277 = v28.marker("halo", 0.08)
  v277.Size = Vector3.new(0.08, v275 * 1.5, v275 * 1.5)

  v277.CFrame = CFrame.new(p88 + p89 * 0.03, p88 + p89 * 1.03)
    * CFrame.Angles(0, math.rad(90), 0)

  v277.Color = v28.landColor
  v277.Transparency = 1 - (1 - math.clamp(0.55 + v28.transparency * 0.35, 0, 0.95)) * v272
end

function v28.hideLanding()
  if v28.disc then
    v28.disc.Transparency = 1
  end

  if v28.halo then
    v28.halo.Transparency = 1
  end
end

function v28.hide()
  for key12, value29 in pairs(v28.segments) do
    if value29 then
      value29.Transparency = 1
    end
  end

  v28.hideBeams()
  v28.hideLanding()
  v28.smoothLand = nil
end

function v28.clear()
  for key13, value30 in pairs(v28.segments) do
    local v278 = value30
    pcall(function() v278:Destroy() end)
    v28.segments[key13] = nil
  end

  v28.segments = {}

  pcall(function()
    if v28.disc then
      v28.disc:Destroy()
    end
  end)

  pcall(function()
    if v28.halo then
      v28.halo:Destroy()
    end
  end)

  local v279 = v28
  v28.disc = nil
  v279.halo = nil

  for key14, value31 in pairs(v28.beams) do
    local v280 = value31
    pcall(function() v280:Destroy() end)
    v28.beams[key14] = nil
  end

  for key15, value32 in pairs(v28.atts) do
    local v281 = value32
    pcall(function() v281:Destroy() end)
    v28.atts[key15] = nil
  end

  pcall(function()
    if v28.rig then
      v28.rig:Destroy()
    end
  end)

  local v282 = v28
  local v283 = v28
  v28.rig = nil
  v282.beams = {}
  v283.atts = {}

  pcall(function()
    if v28.folder then
      v28.folder:Destroy()
    end
  end)

  v28.folder = nil
  local v284 = v28
  local v285 = v28
  v28.smoothLand = nil
  v284.ball = nil
  v285.gravity = nil

  v28.samples = {}
  v28.setStatus("off")
end

function v28.rescan()
  local v286 = v28
  v28.ball = nil
  v286.deepT = -10
  local v287 = v28
  local v288 = v28
  v28.samples = {}
  v287.motion = {}
  v288.deepCache = {}
  v28.setStatus("rescanning")
end

function v28.update()
  if not v28.enabled or false then
    return
  else
    local v289 = os.clock()

    if v289 - v28.lastUpdate < 0.022222222222222 then
      return
    else
      v28.lastUpdate = v289
      local v290 = v28.pick()

      if v290 ~= v28.ball then
        v28.ball = v290
        v28.samples = {}
        v28.smoothLand = nil
        v28.velFiltered = nil
      end

      if not v290 then
        v28.shot = nil
        v28.setStatus("no ball found")
        return
      else
        local lerp3 = v28.sample(v290)
        local velFiltered = v28.velFiltered

        if typeof(velFiltered) == "Vector3" and velFiltered.Magnitude > 1
          and lerp3.Magnitude > 1 then
          local dot3 = velFiltered.Unit:Dot(lerp3.Unit)
          local v291 = lerp3.Magnitude / velFiltered.Magnitude

          if dot3 > 0.9 and v291 > 0.66 and v291 < 1.5 then
            lerp3 = velFiltered:Lerp(lerp3, 0.45)
          end
        end

        v28.velFiltered = lerp3
        local magnitude5 = lerp3.Magnitude

        if magnitude5 < 2 then
          v28.shot = nil
          v28.setStatus(string.format("ball idle (%.0f)", magnitude5))
          return
        else
          local v292 = v28.effectiveGravity()
          local v293 = v28.rayParams()
          local v294 = v28.groundY(v290.Position, v293)
          local v295 = v28.solve(v290.Position, lerp3, v294, v292)
          local vector10 = Vector3.new(0, 1, 0)
          local vector11 = nil

          if v295 then
            vector11 = Vector3.new(
              v290.Position.X + lerp3.X * v295, v294, v290.Position.Z + lerp3.Z * v295
            )

            local raycast2 = workspaceService:Raycast(
              vector11 + Vector3.new(0, 6, 0), Vector3.new(0, -24, 0), v293
            )

            if raycast2 then
              vector11 = raycast2.Position
              vector10 = raycast2.Normal
            end
          end

          v28.shot = {
            t0 = v289,
            pos = v290.Position,
            vel = lerp3,
            g = v292,
            tEnd = v295,
            landing = vector11,
            normal = vector10,
          }

          if v295 then
            v28.setStatus(string.format("tracking · lands in %.2fs", v295))
          else
            v28.setStatus(string.format("tracking · no landing yet (%.0f studs/s)", magnitude5))
          end

          return
        end
      end
    end
  end
end

function v28.render(p91)
  if not v28.enabled or false then
    return
  else
    local v296 = math.clamp(p91 or 0.016666666666667, 0.0020833333333333, 0.1)
    local v297 = os.clock()
    local shot = v28.shot
    local v298 = shot ~= nil and v297 - shot.t0 < 0.4
    v28.alpha = v28.alpha + ((v298 and 1 or 0) - v28.alpha) * (1 - math.exp(-16 * v296))

    if v28.alpha < 0.015 then
      if v28.visible then
        v28.hide()
        v28.visible = false
      end

      return
    end

    v28.visible = true

    if not shot then
      return
    else
      local g = shot.g
      local v299 = math.clamp(v297 - shot.t0, 0, shot.tEnd or 1.25)
      local v300 = shot.pos + shot.vel * v299 - Vector3.new(0, 0.5 * g * v299 * v299, 0)
      local v301 = shot.vel - Vector3.new(0, g * v299, 0)
      local v302 = shot.tEnd and math.max(shot.tEnd - v299, 0) or 1.25

      if shot.landing then
        local smoothLand = v28.smoothLand

        if smoothLand and (smoothLand - shot.landing).Magnitude < 30 then
          v28.smoothLand = smoothLand:Lerp(shot.landing, 1 - math.exp(-20 * v296))
        else
          v28.smoothLand = shot.landing
        end
      end

      if v302 > 0.02 then
        if not v28.drawBeams(v300, v301, v302, g, v28.alpha) then
          local v303 = v28.samplePath(v300, v301, v302, g)

          if v28.smoothLand then
            v303[#v303] = v28.smoothLand
          end

          v28.drawPath(v303, v28.alpha)
        end
      else
        v28.hideBeams()

        for key16, value33 in pairs(v28.segments) do
          if value33 then
            value33.Transparency = 1
          end
        end
      end

      if v28.smoothLand and shot.landing then
        v28.drawLanding(v28.smoothLand, shot.normal, v28.alpha)
      else
        v28.hideLanding()
      end

      return
    end
  end
end

function v28.startRender()
  if v28.renderConn then
    return
  end

  v28.renderConn = runService.RenderStepped:Connect(function(delta)
    local v304, v305 = pcall(v28.render, delta)

    if not v304 then
      local v306 = os.clock()

      if v306 - v28.lastWarn > 3 then
        v28.lastWarn = v306
        warn("[Veyra][ESP Ball] render: " .. tostring(v305))
      end
    end
  end)
end

function v28.stopRender()
  if v28.renderConn then
    pcall(function() v28.renderConn:Disconnect() end)
    v28.renderConn = nil
  end

  local v307 = v28
  local v308 = v28
  v28.alpha = 0
  v307.visible = false
  v308.shot = nil
end

function v28.tick()
  local v309, v310 = pcall(v28.update)

  if v309 then
    return
  else
    local v311 = os.clock()
    local v312 = tostring(v310)
    v28.setStatus("error: " .. v312:sub(1, 60))

    if v311 - v28.lastWarn > 3 then
      v28.lastWarn = v311
      warn("[Veyra][ESP Ball] " .. tostring(v310))
    end

    return
  end
end

pcall(function()
  f10(workspaceService.ChildAdded, function(p92)
    local name3 = p92.Name

    if type(name3) == "string" and name3:upper():find("BALL", 1, true) then
      v28.deepT = -10
    end
  end)
end)

local connect3 = nil

local f48, f49

function f48()
  local enabled5 = v25 or v26 or v27 or v28.enabled or v53.enabled

  if enabled5 and not connect3 then
    connect3 = runService.Heartbeat:Connect(f49)
  elseif not enabled5 and connect3 then
    connect3:Disconnect()
    connect3 = nil
  end
end

function f49()
  if v25 then
    v11692 = os.clock()
  end

  if v28.enabled then
    v28.tick()
  end

  if v53.enabled then
    pcall(v53.refresh)
  end
end

f48()

f10(players.PlayerRemoving, function(p93)
  f39(p93)
  f36(p93)
  v203[p93] = nil
  v190[p93] = nil

  if v202[p93] then
    v202[p93] = nil
  end
end)

local v313 = false
local stateOFF = nil
local ballStReceived0 = nil
local connect4 = nil
local connect5 = nil

local v314 = {
  ball = nil,
  samples = {},
  vel = Vector3.zero,
  lastTouch = nil,
  lastFire = 0,
  firedAt = {},
  pendingJump = nil,
  state = "",
  stateT = 0,
  infoT = 0,
  tickT = 0,
  dt = 0.016,
}

local f50

function f50()
  if not (interact and interact.Parent) then
    pcall(function()
      local v315 = f26()
      local ballService3 = v315 and v315:FindFirstChild("BallService")
      local rf3 = ballService3 and ballService3:FindFirstChild("RF")

      if rf3 then
        interact = rf3:FindFirstChild("Interact")
      end
    end)
  end
end

local f51

function f51(p94, p95)
  local v316 = os.clock()

  if p94 == v314.state then
    if v316 - v314.stateT < 0.15 or v316 - v314.infoT < 0.25 then
      return
    end
  else
    v314.state = p94
    v314.stateT = v316
  end

  v314.infoT = v316
  local v317 = "State: " .. tostring(p94)

  local v318 = "Ball: " .. (p95 and p95 >= 0 and string.format("%.1f", p95) or "--")
    .. "st  |  Received: " .. tostring(0)

  local v319 = stateOFF ~= nil and v317 ~= v314.stateTxt
  local v320 = ballStReceived0 ~= nil and v318 ~= v314.infoTxt

  if not v319 and not v320 then
    return
  end

  pcall(function()
    if v319 then
      v314.stateTxt = v317
      stateOFF:SetText(v317)
    end

    if v320 then
      v314.infoTxt = v318
      ballStReceived0:SetText(v318)
    end
  end)
end

local f52

function f52()
  v314.ball = nil
  v314.samples = {}
  v314.vel = Vector3.zero
  v314.prevVel = nil
  v314.lastTouch = nil
  v314.lastFire = 0
  v314.firedAt = {}
  v314.pendingJump = nil
  v314.state = ""
  v314.stateT = 0
  v314.infoT = 0
  v314.stateTxt = nil
  v314.infoTxt = nil
end

local f53, v321

function f53(p96)
  v313 = p96

  if p96 then
    v321()

    if not connect5 then
      connect5 = workspaceService.ChildAdded:Connect(function(child)
        if child:IsA("Model") then
        end
      end)
    end

    if connect4 then
      pcall(function() connect4:Disconnect() end)
      connect4 = nil
    end

    connect4 = runService.Heartbeat:Connect(function() end)
    f51("Tracking...", nil)
  else
    v314.pendingJump = nil
    v314.stateTxt = nil
    v314.infoTxt = nil

    if connect4 then
      pcall(function() connect4:Disconnect() end)
      connect4 = nil
    end

    if connect5 then
      pcall(function() connect5:Disconnect() end)
      connect5 = nil
    end

    f51("OFF", nil)
  end
end

v321 = f52

localPlayer.CharacterAdded:Connect(function()
  v321()

  if v313 then
    task.defer(f50)
  end
end)

local veyraHubWindow = library:CreateWindow({
  Title = "◈ Veyra Hub",
  Center = true,
  AutoShow = true,
  Resizable = true,
  ShowCustomCursor = false,
  UnlockMouseWhileOpen = true,
  NotifySide = "Left",
  TabPadding = 8,
  MenuFadeTime = 0.2,
})

local v322 = {
  Main = veyraHubWindow:AddTab("Main", "activity"),
  Rage = veyraHubWindow:AddTab("Rage", "flame"),
  Boost = veyraHubWindow:AddTab("Boost", "zap"),
  Spins = veyraHubWindow:AddTab("Spins", "star"),
  DataBack = veyraHubWindow:AddTab("Data back", "database"),
  Settings = veyraHubWindow:AddTab("Settings", "settings"),
}

local addLeftGroupbox = v322.Main:AddLeftGroupbox("Features", "box")
local addLeftGroupbox2 = v322.Main:AddLeftGroupbox("Auto Receive", "activity")
local addRightGroupbox = v322.Main:AddRightGroupbox("Visual Features", "eye")
local addLeftGroupbox3 = v322.Rage:AddLeftGroupbox("Rage Features", "flame")
local addLeftGroupbox4 = v322.Rage:AddLeftGroupbox("Ball Hitbox", "box")
local addLeftGroupbox5 = v322.Rage:AddLeftGroupbox("Ronin Bar", "sword")
local addLeftGroupbox6 = v322.Rage:AddLeftGroupbox("Kazana Bar", "zap")
local addLeftGroupbox7 = v322.Boost:AddLeftGroupbox("Movement", "arrow-up")
local addLeftGroupbox8 = v322.Spins:AddLeftGroupbox("Lucky Spins", "star")
local addLeftGroupbox9 = v322.DataBack:AddLeftGroupbox("Data Back", "database")
local addLeftGroupbox10 = v322.Settings:AddLeftGroupbox("Information", "info")
local addRightGroupbox2 = v322.Settings:AddRightGroupbox("UI Settings", "settings")
local addLeftGroupbox11 = v322.Settings:AddLeftGroupbox("Key Binds", "keyboard")

v322.Settings:AddRightGroupbox("Protection", "shield"):AddToggle("AntiModToggle", {
  Text = "Anti-Moderator Protection",
  Default = v188,
  Tooltip = "Automatically kick when moderators join the server",
  Callback = function(value34)
    v188 = value34

    if v188 then
      f13("Anti-Mod Enabled", 10)
      f32()
    else
      f13("Anti-Mod Disabled", 10)
    end
  end,
})

addLeftGroupbox3:AddToggle("DirectionalHitToggle", {
  Text = "Directional Hit",
  Default = v31,
  Tooltip = "Redirect hits to camera direction",
  Callback = function(value35)
    v31 = value35
    f13(value35 and "Directional Hit Enabled" or "Directional Hit Disabled", 10)
  end,
})

addLeftGroupbox3:AddDivider()

addLeftGroupbox4:AddToggle("HitboxToggle", {
  Text = "Enable Ball Hitbox",
  Default = v25,
  Tooltip = "Expand the ball hitbox for easier hitting",
  Callback = function(value36)
    v25 = value36
    f48()

    if v25 then
      f13("Hitbox Enabled", 10)
    else
      f42()
      f13("Hitbox Disabled", 10)
    end
  end,
})

addLeftGroupbox4:AddSlider("HitboxSize", {
  Text = "Hitbox Size",
  Default = 10,
  Min = 0,
  Max = 20,
  Rounding = 0,
  Suffix = " studs",
  Callback = function(value37) end,
})

addLeftGroupbox4:AddLabel("Hitbox Color"):AddColorPicker("HitboxColor", {
  Default = color,
  Title = "Hitbox Color",
  Callback = function(value38) color = value38 end,
})

addLeftGroupbox4:AddSlider("HitboxTransparency", {
  Text = "Hitbox Transparency",
  Default = 80,
  Min = 40,
  Max = 95,
  Rounding = 0,
  Suffix = "%",
  Callback = function(value39) end,
})

addLeftGroupbox5:AddToggle("RoninBarToggle", {
  Text = "Ronin Bar Lock",
  Default = false,
  Tooltip = "Instant full Ronin charge: Charged Spike unleashes with no hold time",
  Callback = function(value40)
    local v323, v324 = v139.setEnabled(value40)

    if not v323 then
      f13(tostring(v324 or "Ronin Bar failed"), 6)

      if value40 and toggles.RoninBarToggle then
        toggles.RoninBarToggle:SetValue(false)
      end
    else
      f13(value40 and "Ronin Bar ON" or "Ronin Bar OFF", 5)
    end
  end,
}):AddKeyPicker("RoninBarKeybind", {
  Default = "R",
  SyncToggleState = true,
  Mode = "Toggle",
  Text = "Ronin Bar Key",
  Callback = function() end,
  ChangedCallback = function() end,
})

addLeftGroupbox6:AddToggle("KazanaBarToggle", {
  Text = "Kazana Bar Lock",
  Default = false,
  Tooltip = "Instant full Kazana charge bar",
  Callback = function(value41)
    if not v157.setEnabled(value41) then
      f13("Kazana Bar failed to connect", 6)

      if value41 and toggles.KazanaBarToggle then
        toggles.KazanaBarToggle:SetValue(false)
      end
    else
      f13(value41 and "Kazana Bar ON" or "Kazana Bar OFF", 5)
    end
  end,
}):AddKeyPicker("KazanaBarKeybind", {
  Default = "K",
  SyncToggleState = true,
  Mode = "Toggle",
  Text = "Kazana Bar Key",
  Callback = function() end,
  ChangedCallback = function() end,
})

addLeftGroupbox3:AddToggle("AutoCornerToggle", {
  Text = "Auto Corner",
  Default = false,
  Tooltip = "Aim spike to enemy court corners",
  Callback = function(value42)
    v53.enabled = value42

    if value42 then
      v53.installAim()
    else
      v53.lastSpot = nil
      v53.steer = nil
    end

    f48()
    f13(value42 and "Auto Corner ON" or "Auto Corner OFF", 5)
  end,
}):AddKeyPicker("AutoCornerKeybind", {
  Default = "C",
  SyncToggleState = true,
  Mode = "Toggle",
  Text = "Auto Corner Key",
  Callback = function() end,
  ChangedCallback = function() end,
})

addLeftGroupbox3:AddDropdown("AutoCornerSide", {
  Text = "Corner Side",
  Values = { "Auto", "Left", "Right" },
  Default = "Auto",
  Callback = function(value43)
    v53.side = value43
    f13("Corner Side: " .. value43, 3)
  end,
})

addLeftGroupbox3:AddDropdown("AutoCornerReach", {
  Text = "Corner Depth",
  Values = { "All", "Back", "Nearest" },
  Default = "All",
  Callback = function(value44)
    v53.reach = value44
    f13("Corner Depth: " .. value44, 3)
  end,
})

addLeftGroupbox9:AddLabel("INFO")
addLeftGroupbox9:AddLabel("This feature restores your Data, Elo,")
addLeftGroupbox9:AddLabel("and Streak to the state they were")
addLeftGroupbox9:AddLabel("in approximately 20 seconds ago.")
addLeftGroupbox9:AddLabel("Use it if you just lost a match")
addLeftGroupbox9:AddLabel("or made a mistake you want to undo.")
addLeftGroupbox9:AddDivider()

addLeftGroupbox9:AddButton({
  Text = "Click to data back",
  Func = function()
    pcall(function()
      replicatedStorage:WaitForChild("Packages"):WaitForChild("_Index"):WaitForChild("sleitnick_knit@1.7.0"):WaitForChild("knit"):WaitForChild("Services"):WaitForChild("SettingsService"):WaitForChild("RF"):WaitForChild("UpdateKeybind"):InvokeServer(
        "MouseButton1", true, "Spike​\143"
      )

      teleportService:Teleport(73956553001240)
    end)

    f13("Data back triggered...", 5)
  end,
  Tooltip = "Restores your data/elo/streak from ~20 seconds ago",
})

addLeftGroupbox7:AddToggle("JumpBoostToggle", {
  Text = "Jump Boost",
  Default = false,
  Tooltip = "3x jump power - robust and respawn-safe, restores defaults on OFF",
  Callback = function(value45)
    f35(value45)
    f13(value45 and "Jump Boost ON (x" .. tostring(v33) .. ")" or "Jump Boost OFF", 5)
  end,
})

addLeftGroupbox7:AddSlider("JumpBoostSlider", {
  Text = "Jump Multiplier",
  Default = 3,
  Min = 1,
  Max = 3,
  Rounding = 2,
  Suffix = "x",
  Callback = function(value46) v33 = value46 end,
})

addLeftGroupbox7:AddDivider()

addLeftGroupbox7:AddToggle("SpeedToggle", {
  Text = "CFrame Speed",
  Default = v47,
  Tooltip = "Increase movement speed using CFrame manipulation",
  Callback = function(value47)
    v47 = value47

    if value47 then
      f6()
    end

    f13(value47 and "Speed Enabled" or "Speed Disabled", 10)
  end,
})

addLeftGroupbox7:AddSlider("SpeedSlider", {
  Text = "Speed Value",
  Default = v48,
  Min = 0,
  Max = 10,
  Rounding = 1,
  Suffix = " speed",
  Callback = function(value48) v48 = value48 end,
})

addLeftGroupbox8:AddLabel("Auto Spin System")

addLeftGroupbox8:AddToggle("AutoSpinToggle", {
  Text = "Auto Spin",
  Default = false,
  Tooltip = "Auto roll Style/Ability with stop conditions",
  Callback = function(value49)
    v45 = value49

    if value49 then
      f7()
    end

    f13(value49 and "Auto Spin ON" or "Auto Spin OFF", 5)
  end,
})

addLeftGroupbox8:AddLabel("State: idle  |  Spins: 0")
addLeftGroupbox8:AddLabel("Last: --  |  0 spins/min")

addLeftGroupbox8:AddDropdown("AutoSpinTypeDrop", {
  Text = "Spin Type",
  Values = { "Style", "Ability" },
  Default = "Style",
  Callback = function(value50) f13("Spin Type: " .. value50, 3) end,
})

addLeftGroupbox8:AddSlider("AutoSpinSlotSlider", {
  Text = "Slot",
  Default = 1,
  Min = 1,
  Max = 5,
  Rounding = 0,
  Callback = function(value51) end,
})

addLeftGroupbox8:AddDropdown("AutoSpinStopRarityDrop", {
  Text = "Stop On Rarity (or better)",
  Values = { "None", "Secret", "Godly", "Legendary", "Ultra", "Evo" },
  Default = "None",
  Tooltip = "Stops when this rarity OR ANYTHING RARER is rolled — Legendary also catches Godly/Secret",
  Callback = function(value52) end,
})

addLeftGroupbox8:AddToggle("AutoSpinLuckyToggle", {
  Text = "Use Lucky Spin",
  Default = true,
  Callback = function(value53) end,
})

addLeftGroupbox8:AddSlider("AutoSpinSpeedSlider", {
  Text = "Spin Speed",
  Default = 0.35,
  Min = 0.15,
  Max = 1.5,
  Rounding = 2,
  Suffix = "s",
  Callback = function(value54) v46 = value54 end,
})

addLeftGroupbox8:AddSlider("AutoSpinLimitSlider", {
  Text = "Stop After",
  Default = 0,
  Min = 0,
  Max = 500,
  Rounding = 0,
  Suffix = " spins",
  Tooltip = "Stop automatically after this many spins — 0 means unlimited",
  Callback = function(value55) end,
})

addLeftGroupbox:AddToggle("AutoStrongServeEveryServeToggle", {
  Text = "Auto Strong Serve",
  Default = v29,
  Tooltip = "Forces max power boost on every serve",
  Callback = function(value56)
    v29 = value56
    f13(value56 and "Auto Strong Serve Enabled" or "Auto Strong Serve Disabled", 10)
  end,
})

addLeftGroupbox2:AddToggle("AutoReceiveToggle", {
  Text = "Auto Receive",
  Default = false,
  Tooltip = "Predicts the real ball arc and takes anything it can reach — skips balls your own team just touched",
  Callback = function(value57)
    f53(value57)
    f13(value57 and "Auto Receive ON" or "Auto Receive OFF", 4)
  end,
}):AddKeyPicker("AutoReceiveKeybind", {
  Default = "G",
  SyncToggleState = true,
  Mode = "Toggle",
  Text = "Auto Receive",
  Callback = function() end,
  ChangedCallback = function() end,
})

stateOFF = addLeftGroupbox2:AddLabel("State: OFF")
ballStReceived0 = addLeftGroupbox2:AddLabel("Ball: --st  |  Received: 0")

addLeftGroupbox2:AddDropdown("AutoReceiveMode", {
  Text = "Receive Mode",
  Values = { "Auto", "Set", "JumpSet" },
  Default = "Auto",
  Tooltip = "Auto = JumpSet in air, Set on ground",
  Callback = function(value58) f13("Receive Mode: " .. value58, 3) end,
})

addLeftGroupbox2:AddDropdown("AutoReceiveMethod", {
  Text = "Receive Method",
  Values = { "Remote", "Key", "Both" },
  Default = "Remote",
  Tooltip = "Remote = Interact (recommended). Key = detected Set/JumpSet key.",
  Callback = function(value59) f13("Receive Method: " .. value59, 3) end,
})

addLeftGroupbox:AddToggle("TSHBarLockToggle", {
  Text = "TSH Bar Lock",
  Default = false,
  Tooltip = "Keeps Timeskip Shoyo special bar full",
  Callback = function(value60)
    v126.setEnabled(value60)
    f13(value60 and "TSH Bar Lock ON" or "TSH Bar Lock OFF", 5)
  end,
}):AddKeyPicker("TSHBarLockKeybind", {
  Default = "T",
  SyncToggleState = true,
  Mode = "Toggle",
  Text = "TSH Bar Lock Key",
  Callback = function() end,
  ChangedCallback = function() end,
})

addLeftGroupbox:AddToggle("CameraJumpToggle", {
  Text = "Camera Jump",
  Default = v32,
  Tooltip = "Smoothly turn to camera direction on every jump (once per jump)",
  Callback = function(value61)
    v32 = value61
    f13(value61 and "Camera Jump Enabled" or "Camera Jump Disabled", 10)
  end,
})

addRightGroupbox:AddToggle("StreamerModeToggle", {
  Text = "Streamer Mode",
  Default = false,
  Tooltip = "Hide usernames for recording",
  Callback = function(value62)
    v30 = value62

    if value62 then
      f46()
      f8()
      f13("Streamer Mode ON", 4)
    else
      f47()
      f13("Streamer Mode OFF", 3)
    end
  end,
})

addRightGroupbox:AddDivider()

addRightGroupbox:AddToggle("JumpESPToggle", {
  Text = "Enable Jump ESP",
  Default = v26,
  Tooltip = "Highlight enemy jumps",
  Callback = function(value63)
    v26 = value63
    f48()

    if v26 then
      f13("Jump ESP Enabled", 10)
    else
      f37()
      f13("Jump ESP Disabled", 10)
    end
  end,
})

addRightGroupbox:AddLabel("Jump ESP Color"):AddColorPicker("JumpESPColor", {
  Default = color2,
  Title = "Jump ESP Color",
  Callback = function(value64) color2 = value64 end,
})

addRightGroupbox:AddDivider()

addRightGroupbox:AddToggle("PredictAimToggle", {
  Text = "Enable Predict Aim",
  Default = v27,
  Tooltip = "Show spike prediction lines",
  Callback = function(value65)
    v27 = value65
    f48()

    if v27 then
      f13("Predict Aim Enabled", 10)
    else
      f38()
      f13("Predict Aim Disabled", 10)
    end
  end,
})

addRightGroupbox:AddSlider("PredictAimLength", {
  Text = "Prediction Length",
  Default = default,
  Min = 0,
  Max = 50,
  Rounding = 0,
  Suffix = " studs",
  Callback = function(value66) default = value66 end,
})

addRightGroupbox:AddLabel("Predict Aim Color"):AddColorPicker("PredictAimColor", {
  Default = color3,
  Title = "Predict Aim Color",
  Callback = function(value67) color3 = value67 end,
})

addRightGroupbox:AddDivider()

addRightGroupbox:AddToggle("BallESPToggle", {
  Text = "Enable ESP Ball",
  Default = false,
  Tooltip = "Cyan arc along the ball's flight path + purple circle on the exact landing spot",
  Callback = function(value68)
    v28.enabled = value68
    f48()

    if value68 then
      v28.rescan()
      v28.startRender()
      f13("ESP Ball Enabled", 10)
    else
      v28.stopRender()
      v28.clear()
      f13("ESP Ball Disabled", 10)
    end
  end,
})

v28.statusLabel = addRightGroupbox:AddLabel("State: off")

addRightGroupbox:AddLabel("Ball Path Color"):AddColorPicker("BallESPLineColor", {
  Default = v28.lineColor,
  Title = "Ball Path Color",
  Callback = function(value69) v28.lineColor = value69 end,
})

addRightGroupbox:AddLabel("Landing Circle Color"):AddColorPicker("BallESPLandColor", {
  Default = v28.landColor,
  Title = "Landing Circle Color",
  Callback = function(value70) v28.landColor = value70 end,
})

addRightGroupbox:AddSlider("BallESPTransparency", {
  Text = "Path Transparency",
  Default = 0.55,
  Min = 0,
  Max = 0.95,
  Rounding = 2,
  Callback = function(value71) v28.transparency = value71 end,
})

addRightGroupbox:AddSlider("BallESPCircleSize", {
  Text = "Landing Circle Size",
  Default = 7,
  Min = 2,
  Max = 20,
  Rounding = 1,
  Suffix = " studs",
  Callback = function(value72) v28.circleSize = value72 end,
})

addRightGroupbox:AddSlider("BallESPGravity", {
  Text = "Gravity Tune",
  Default = 1,
  Min = 0.5,
  Max = 2,
  Rounding = 2,
  Tooltip = "Raise it if the circle lands short, lower it if it overshoots",
  Callback = function(value73) v28.gravityScale = value73 end,
})

pcall(function()
  addLeftGroupbox11:AddLabel("Set Key: [Q]")

  addLeftGroupbox11:AddLabel("Press to set Set key"):AddKeyPicker("ManualSetKeyPicker", {
    Default = "Q",
    Text = "Set Key",
    Mode = "Always",
    SyncToggleState = false,
    Callback = function() end,
    ChangedCallback = function(p97)
      pcall(function()
        local name4, keyboard3, unknown

        if typeof(p97) == "EnumItem" then
          if p97.EnumType == Enum.KeyCode then
            unknown = p97
            keyboard3 = Enum.UserInputType.Keyboard
            name4 = p97.Name
          else
            keyboard3 = p97
            unknown = Enum.KeyCode.Unknown
            name4 = p97.Name
          end
        elseif type(nil) == "string" then
          unknown, keyboard3, name4 = f15(nil)
        end

        if name4 and name4 ~= "" and name4 ~= "Unknown" and name4 ~= "None" then
          v35 = name4

          if unknown then
            q = unknown
          end

          if keyboard3 then
            keyboard = keyboard3
          end

          f13("Set key set to [" .. name4 .. "]", 3)
        end
      end)
    end,
  })

  addLeftGroupbox11:AddLabel("JumpSet Key: [E]")

  addLeftGroupbox11:AddLabel("Press to set JumpSet key"):AddKeyPicker("ManualJumpSetKeyPicker", {
    Default = "E",
    Text = "JumpSet Key",
    Mode = "Always",
    SyncToggleState = false,
    Callback = function() end,
    ChangedCallback = function(p98) end,
  })

  addLeftGroupbox11:AddDivider()

  addLeftGroupbox11:AddButton({
    Text = "Reset to Defaults (Q / E)",
    Func = function()
      v35 = "Q"
      q = Enum.KeyCode.Q
      keyboard = Enum.UserInputType.Keyboard
      v36 = "E"
      e = Enum.KeyCode.E
      keyboard2 = Enum.UserInputType.Keyboard
      f13("Keys reset to defaults: Set=[Q] JumpSet=[E]", 4)
    end,
    Tooltip = "Reset to VBL defaults",
  })

  addLeftGroupbox11:AddDivider()
  addLeftGroupbox11:AddLabel("How to set your keys:")
  addLeftGroupbox11:AddLabel("1. Click the key box next to")
  addLeftGroupbox11:AddLabel("Set / JumpSet above.")
  addLeftGroupbox11:AddLabel("2. Press your key in-game.")
  addLeftGroupbox11:AddLabel("Keyboard + mouse buttons")
  addLeftGroupbox11:AddLabel("both work.")
end)

addLeftGroupbox10:AddLabel("Veyra Hub v5.23")
addLeftGroupbox10:AddLabel("Last Updated: 23-09-2026")
addLeftGroupbox10:AddDivider()
addLeftGroupbox10:AddLabel("Author: Zaki")
addLeftGroupbox10:AddDivider()
addLeftGroupbox10:AddLabel("Credits")
addLeftGroupbox10:AddLabel("Author: Veyra")
addLeftGroupbox10:AddLabel("UI Library: VeyraUI (custom)")

addRightGroupbox2:AddLabel("Menu bind"):AddKeyPicker("MenuKeybind", {
  Default = "RightShift",
  NoUI = true,
  Text = "Menu keybind",
})

local addButton = nil
local v325 = false

addButton = addRightGroupbox2:AddButton({
  Text = "Unload Script",
  Func = function()
    if v325 then
      return
    end

    function v12891()
      if addButton then
        addButton:SetText("Unloading...")
      end
    end

    v325 = true
    f13("Unloading Veyra Hub...", 2)

    task.delay(0.3, function()
      pcall(function() library:Unload() end)
      local v326

      pcall(function()
        if v326 and v326.Parent then
          v326:Destroy()
        end

        local v327 = gethui and gethui() or coreGui
        local veyraUI = v327 and v327:FindFirstChild("VeyraUI")

        if veyraUI then
          veyraUI:Destroy()
        end
      end)

      warn("[VeyraHub] unload finished")
    end)
  end,
  Tooltip = "Fully unload the entire script (stops all features, removes UI)",
})

addRightGroupbox2:AddButton({
  Text = "Copy Discord Invite",
  Func = function()
    setclipboard("https://discord.gg/KVrZC5BAaF")
    f13("Copied", 3)
  end,
  Tooltip = "Copy discord invite link",
})

library.ToggleKeybind = options.MenuKeybind

task.spawn(function()
  local v328 = os.clock()

  while not themeManager and os.clock() - v328 < 30 do
    task.wait(0.1)
  end

  pcall(function()
    if type(themeManager) == "table" then
      themeManager:SetLibrary(library)
      themeManager:SetFolder("VeyraHub")
      themeManager:ApplyToTab(v322.Settings)
    end
  end)
end)

task.spawn(function()
  local v329 = os.clock()

  while not saveManager and os.clock() - v329 < 30 do
    task.wait(0.1)
  end

  pcall(function()
    if type(saveManager) == "table" then
      saveManager:SetLibrary(library)
      saveManager:SetFolder("VeyraHub")
      saveManager:IgnoreThemeSettings()
      saveManager:SetIgnoreIndexes({ "MenuKeybind" })
      saveManager:BuildConfigSection(v322.Settings)
      saveManager:LoadAutoloadConfig()

      task.defer(f9)
    end
  end)
end)

library:OnUnload(function() warn("Veyra Hub unloaded") end)

function f9()
  if options.AutoCornerKeybind and toggles.AutoCornerToggle then
    local getState2 = options.AutoCornerKeybind:GetState()

    if getState2 ~= v53.enabled then
      v53.enabled = getState2
      toggles.AutoCornerToggle:SetValue(getState2)

      if getState2 then
        pcall(v53.installAim)
      end
    end
  end

  if options.TSHBarLockKeybind and toggles.TSHBarLockToggle then
    local getState3 = options.TSHBarLockKeybind:GetState()

    if getState3 ~= v126.enabled then
      v126.setEnabled(getState3)
      toggles.TSHBarLockToggle:SetValue(getState3)
    end
  end

  if options.RoninBarKeybind and toggles.RoninBarToggle then
    local getState4 = options.RoninBarKeybind:GetState()

    if getState4 ~= v139.enabled then
      v139.setEnabled(getState4)
      toggles.RoninBarToggle:SetValue(getState4)
    end
  end

  if options.KazanaBarKeybind and toggles.KazanaBarToggle then
    local getState5 = options.KazanaBarKeybind:GetState()

    if getState5 ~= v157.enabled then
      v157.setEnabled(getState5)
      toggles.KazanaBarToggle:SetValue(getState5)
    end
  end

  if options.AutoReceiveKeybind and toggles.AutoReceiveToggle then
    local getState6 = options.AutoReceiveKeybind:GetState()

    if getState6 ~= v313 then
      f53(getState6)
      toggles.AutoReceiveToggle:SetValue(getState6)
    end
  end
end

f10(userInputService.InputBegan, function() task.defer(f9) end)
f10(userInputService.InputEnded, function() task.defer(f9) end)

task.defer(f9)
f13("Veyra Hub v5.23 ready", 6)
print("[VeyraHub] v5.23 loaded")

task.spawn(function()
  task.wait(2)

  if v188 then
    pcall(f32)
  end
end)

-- https://discord.gg/AwGHNh7Z7T
