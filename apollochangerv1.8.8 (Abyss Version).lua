local v0 = string.char;
local v1 = string.byte;
local v2 = string.sub;
local v3 = bit32 or bit;
local v4 = (v3 and v3.bxor) or function(v153, v154)
  v153, v154 = v153 % 4294967296, v154 % 4294967296;
  local v155, v156 = 0, 1;
  while (v153 > 0) or (v154 > 0) do
    local v504, v505 = v153 % 2, v154 % 2;
    if (v504 ~= v505) then
      v155 = v155 + v156;
    end
    v153, v154, v156 = (v153 - v504) / 2, (v154 - v505) / 2, v156 * 2;
  end
  return v155;
end;
local v5 = table.concat;
local v6 = table.insert;
local function v7(v157, v158)
  local v159 = {};
  for v506 = 1, #v157 do
    v6(v159, v0(v4(v1(v2(v157, v506, v506 + 1)), v1(v2(v158, 1 + (v506 % #v158), 1 + (v506 % #v158) + 1))) % 256));
  end
  return v5(v159);
end
if not game:IsLoaded() then
  game.Loaded:Wait();
end
local v8 = game:GetService("Players");
repeat
  task.wait(0.1 - 0);
until v8.LocalPlayer ~= nil;
do
  local v160 = { [19525351292 - 1899991330] = true };
  if v160[game.PlaceId] then
    task.spawn(function()
      pcall(function()
        local v758 = 118 - (88 + 30);
        local v759;
        local v760;
        while true do
          if (v758 == (772 - (720 + 51))) then
            function v760(v989)
              pcall(function()
                if (v989:IsA("LocalScript") or v989:IsA("ModuleScript")) then
                  local v1052 = 0;
                  local v1053;
                  while true do
                    if (v1052 == (0 - 0)) then
                      v1053 = v989.Name:lower():gsub("[%s_%-]", "");
                      if v759[v1053] then
                        pcall(function()
                          v989.Disabled = true;
                        end);
                        pcall(function()
                          if hookscript then
                            hookscript(v989, function()
                            end);
                          end
                        end);
                      end
                      break;
                    end
                  end
                end
              end);
            end
            game.DescendantAdded:Connect(v760);
            break;
          end
          if (v758 == (1776 - (421 + 1355))) then
            v759 = { ["anticheat"] = true, ["anti-cheat"] = true, ["anticheatclient"] = true, ["detection"] = true, ["moderation"] = true, ["securitycontroller"] = true, ["integritycheck"] = true, ["clientvalidator"] = true, ["playervalidation"] = true, ["checksumvalidator"] = true, ["acmodule"] = true, ["anomalydetector"] = true, ["camerasecurity"] = true };
            v760 = nil;
            v758 = 1 - 0;
          end
        end
      end);
      pcall(function()
        local v761 = 0 + 0;
        local v762;
        local v763;
        while true do
          if ((1083 - (286 + 797)) == v761) then
            v762 = game:GetService("NetworkClient");
            if not v762 then
              return;
            end
            v761 = 2 - 1;
          end
          if (v761 == (1 + 0)) then
            v763 = { ["anticheat"] = true, ["anticheatclient"] = true, ["detection"] = true, ["securitycontroller"] = true, ["integritycheck"] = true, ["clientvalidator"] = true, ["playervalidation"] = true, ["checksumvalidator"] = true, ["acmodule"] = true };
            v762.ChildAdded:Connect(function(v990)
              pcall(function()
                local v1036 = 0;
                local v1037;
                while true do
                  if (v1036 == (0 - 0)) then
                    v1037 = v990.Name:lower():gsub("[%s_%-]", "");
                    if v763[v1037] then
                      v990:Destroy();
                    end
                    break;
                  end
                end
              end);
            end);
            break;
          end
        end
      end);
      pcall(function()
        if not v8.LocalPlayer:FindFirstChild("ClientAlert") then
          local v887 = Instance.new("RemoteEvent");
          v887.Name = "ClientAlert";
          v887.Parent = v8.LocalPlayer;
        end
      end);
    end);
  end
end
local v8 = game:GetService("Players");
local v9 = game:GetService("TweenService");
local v10 = game:GetService("ReplicatedStorage");
local v11 = game:GetService("HttpService");
local v12 = v8.LocalPlayer;
local v13 = require(v10.Modules.CosmeticLibrary);
local v14 = require(v12.PlayerScripts.Controllers.PlayerDataController);
local v15 = require(v10.Modules.ReplicatedClass);
local v16 = require(v10.Modules.ItemLibrary);
local v17;
pcall(function()
  v17 = require(v10.Modules.EnumLibrary);
end);
local v18 = "apollo_free_config.json";
local v19 = { ["Skins"] = false, ["Wraps"] = false, ["Charms"] = false, ["MobileButton"] = true, ["IndividualUnlocks"] = { ["Skin"] = {}, ["Wrap"] = {}, ["Charm"] = {} }, ["ToggleKey"] = "RightShift", ["Accent"] = { 614 - (397 + 42), 940 - (24 + 776), 738 - (397 + 86) } };
local v20 = {};
local v21 = false;
local v22 = false;
local v23 = {};
local function v24(v161)
  local v162 = 876 - (423 + 453);
  local v163;
  while true do
    if ((785 - (222 + 563)) == v162) then
      v163 = 0;
      while true do
        if (v163 == 0) then
          table.insert(v23, v161);
          return v161;
        end
      end
      break;
    end
  end
end
local function v25(v164)
  for v507, v508 in ipairs(Enum.KeyCode:GetEnumItems()) do
    if (v508.Name == v164) then
      return v508;
    end
  end
  return Enum.KeyCode.RightShift;
end
local function v26()
  local v165 = {};
  for v509, v510 in pairs(v20) do
    local v511 = 0 - 0;
    while true do
      if ((0 + 0) == v511) then
        v165[v509] = {};
        for v799, v800 in pairs(v510) do
          if (v800 and v800.Name) then
            v165[v509][v799] = { ["Name"] = v800.Name, ["Type"] = v800.Type, ["Seed"] = v800.Seed, ["Inverted"] = v800.Inverted, ["OnlyUseFavorites"] = v800.OnlyUseFavorites };
          end
        end
        break;
      end
    end
  end
  return v165;
end
local function v27()
  local v166 = 0 + 0;
  while true do
    if (v166 == (190 - (23 + 167))) then
      if not writefile then
        return;
      end
      pcall(function()
        writefile(v18, v11:JSONEncode({ ["Skins"] = v19.Skins, ["Wraps"] = v19.Wraps, ["Charms"] = v19.Charms, ["MobileButton"] = v19.MobileButton, ["IndividualUnlocks"] = v19.IndividualUnlocks, ["ToggleKey"] = v19.ToggleKey, ["Accent"] = v19.Accent, ["Equipped"] = v26() }));
      end);
      break;
    end
  end
end
local function v28()
  if (not readfile or not isfile) then
    return;
  end
  pcall(function()
    if not isfile(v18) then
      return;
    end
    local v512 = readfile(v18);
    if (not v512 or (v512 == "")) then
      return;
    end
    local v513 = v11:JSONDecode(v512);
    if (type(v513) ~= "table") then
      return;
    end
    if (v513.Skins ~= nil) then
      v19.Skins = v513.Skins;
    end
    if (v513.Wraps ~= nil) then
      v19.Wraps = v513.Wraps;
    end
    if (v513.Charms ~= nil) then
      v19.Charms = v513.Charms;
    end
    if (v513.MobileButton ~= nil) then
      v19.MobileButton = v513.MobileButton;
    end
    if (type(v513.IndividualUnlocks) == "table") then
      for v765, v766 in pairs(v513.IndividualUnlocks) do
        if ((type(v766) == "table") and v19.IndividualUnlocks[v765]) then
          for v954, v955 in pairs(v766) do
            v19.IndividualUnlocks[v765][v954] = v955;
          end
        end
      end
    end
    if v513.ToggleKey then
      v19.ToggleKey = v513.ToggleKey;
    end
    if ((type(v513.Accent) == "table") and (#v513.Accent == (1193 - (50 + 1140)))) then
      v19.Accent = v513.Accent;
    end
    if (type(v513.Equipped) == "table") then
      for v767, v768 in pairs(v513.Equipped) do
        local v769 = 1798 - (690 + 1108);
        while true do
          if (v769 == (0 + 0)) then
            v20[v767] = {};
            for v991, v992 in pairs(v768) do
              local v993 = 0;
              local v994;
              while true do
                if (v993 == (0 + 0)) then
                  v994 = v13.Cosmetics[v992.Name];
                  if v994 then
                    local v1081 = 0 + 0;
                    local v1082;
                    while true do
                      if (v1081 == 0) then
                        v1082 = {};
                        for v1107, v1108 in pairs(v994) do
                          v1082[v1107] = v1108;
                        end
                        v1081 = 1;
                      end
                      if (v1081 == (1 + 0)) then
                        v1082.Name = v992.Name;
                        v1082.Type = v992.Type or v991;
                        v1081 = 598 - (157 + 439);
                      end
                      if ((850 - (40 + 808)) == v1081) then
                        v1082.Seed = v992.Seed or math.random(1 + 0, 3824006 - 2824006);
                        v20[v767][v991] = v1082;
                        break;
                      end
                    end
                  end
                  break;
                end
              end
            end
            break;
          end
        end
      end
    end
  end);
end
v28();
local v29 = Color3.fromRGB(v19.Accent[1 + 0], v19.Accent[2 + 0], v19.Accent[2 + 1]);
local v30 = v25(v19.ToggleKey);
local function v31(v167)
  local v168 = 0;
  while true do
    if (v168 == (571 - (47 + 524))) then
      if (v167 == "Skin") then
        return "Skins";
      elseif ((v167 == "Wrap") or (v167 == "Wrapping")) then
        return "Wraps";
      elseif (v167 == "Charm") then
        return "Charms";
      end
      return nil;
    end
  end
end
local function v32(v169)
  local v170 = 0 + 0;
  local v171;
  local v172;
  while true do
    if (v170 == (0 - 0)) then
      v171 = v13.Cosmetics[v169];
      if not v171 then
        return false;
      end
      v170 = 2 - 1;
    end
    if (v170 == (920 - (782 + 136))) then
      for v770, v771 in pairs(v19.IndividualUnlocks) do
        if v771[v169] then
          return true;
        end
      end
      return false;
    end
    if (v170 == (1 - 0)) then
      v172 = v31(v171.Type);
      if (v172 and v19[v172]) then
        return true;
      end
      v170 = 1173 - (1026 + 145);
    end
  end
end
for v173, v174 in ipairs({ "OwnsCosmetic", "OwnsCosmeticNormally", "OwnsCosmeticUniversally", "OwnsCosmeticForWeapon", "OwnsCosmeticForSomething" }) do
  local v175 = v13[v174];
  if v175 then
    v13[v174] = function(v619, ...)
      for v772, v773 in ipairs({ ... }) do
        if ((type(v773) == "string") and v13.Cosmetics[v773]) then
          if v773:find("MISSING_") then
            break;
          end
          if v32(v773) then
            return true;
          end
          break;
        end
      end
      return v175(v619, ...);
    end;
  end
end
local v33 = v14.Get;
v14.Get = function(v176, v177)
  local v178 = 0;
  local v179;
  while true do
    if (v178 == (2 - 1)) then
      return v179;
    end
    if (v178 == (0 + 0)) then
      v179 = v33(v176, v177);
      if (v177 == "CosmeticInventory") then
        local v801 = 0 - 0;
        local v802;
        while true do
          if (v801 == (0 + 0)) then
            v802 = {};
            if v179 then
              for v1055, v1056 in pairs(v179) do
                v802[v1055] = v1056;
              end
            end
            v801 = 480 - (341 + 138);
          end
          if (v801 == (1 + 0)) then
            return setmetatable(v802, { ["__index"] = function(v1038, v1039)
              local v1040 = 0 - 0;
              while true do
                if (v1040 == (326 - (89 + 237))) then
                  if ((type(v1039) == "string") and v32(v1039)) then
                    return true;
                  end
                  if v179 then
                    return v179[v1039];
                  end
                  v1040 = 3 - 2;
                end
                if (v1040 == 1) then
                  return nil;
                end
              end
            end });
          end
        end
      end
      v178 = 1 - 0;
    end
  end
end;
v24(function()
  v14.Get = v33;
end);
local v35 = v14.GetWeaponData;
if v35 then
  local v514 = 881 - (581 + 300);
  while true do
    if (v514 == (0 - 0)) then
      v14.GetWeaponData = function(v803, v804)
        local v805 = v35(v803, v804);
        if not v805 then
          return nil;
        end
        local v806 = {};
        for v891, v892 in pairs(v805) do
          v806[v891] = v892;
        end
        v806.Name = v804;
        local v808 = v20[v804];
        if v808 then
          for v995, v996 in pairs(v808) do
            local v997 = 1220 - (855 + 365);
            while true do
              if (v997 == (0 - 0)) then
                v806[v995] = v996;
                if v15 then
                  local v1083 = 0 + 0;
                  local v1084;
                  local v1085;
                  while true do
                    if (v1083 == (1235 - (1030 + 205))) then
                      v1084, v1085 = pcall(function()
                        return v15:ToEnum(v995);
                      end);
                      if (v1084 and v1085) then
                        v806[v1085] = v996;
                      end
                      break;
                    end
                  end
                end
                break;
              end
            end
          end
        end
        return v806;
      end;
      v24(function()
        v14.GetWeaponData = v35;
      end);
      break;
    end
  end
end
local v36 = v10:FindFirstChild("Remotes");
local v37 = v36 and v36:FindFirstChild("Data");
local v38 = v37 and v37:FindFirstChild("EquipCosmetic");
if v38 then
  local v515 = getrawmetatable(game);
  local v516 = v515.__namecall;
  setreadonly(v515, false);
  v515.__namecall = function(v557, ...)
    local v558 = 0 + 0;
    while true do
      if (v558 == (0 + 0)) then
        if ((v557 == v38) and (getnamecallmethod() == "FireServer")) then
          local v958 = { ... };
          local v959, v960, v961, v962 = v958[2 - 1], v958[576 - (489 + 85)], v958[6 - 3], v958[4] or {};
          local v963 = v13.Cosmetics[v961];
          if v963 then
            local v1041 = 0 - 0;
            local v1042;
            while true do
              if (v1041 == (7 - 3)) then
                v27();
                break;
              end
              if (v1041 == (0 + 0)) then
                local v1065 = 0 - 0;
                while true do
                  if (v1065 == 1) then
                    v1041 = 1 + 0;
                    break;
                  end
                  if (v1065 == (69 - (10 + 59))) then
                    v1042 = {};
                    for v1102, v1103 in pairs(v963) do
                      v1042[v1102] = v1103;
                    end
                    v1065 = 1 + 0;
                  end
                end
              end
              if (v1041 == (14 - 11)) then
                v20[v959] = v20[v959] or {};
                if ((v961 == "None") or (v961 == "")) then
                  local v1087 = 0 + 0;
                  while true do
                    if (v1087 == (1163 - (671 + 492))) then
                      v20[v959][v960] = nil;
                      if not next(v20[v959]) then
                        v20[v959] = nil;
                      end
                      break;
                    end
                  end
                else
                  v20[v959][v960] = v1042;
                end
                v1041 = 4 + 0;
              end
              if (v1041 == (1216 - (369 + 846))) then
                v1042.Name = v961;
                v1042.Type = v1042.Type or v960;
                v1041 = 1 + 1;
              end
              if (v1041 == (2 + 0)) then
                v1042.Seed = v1042.Seed or math.random(1 - 0, 368047 + 631953);
                if v17 then
                  pcall(function()
                    local v1092 = 0 - 0;
                    local v1093;
                    while true do
                      if (v1092 == (1945 - (1036 + 909))) then
                        v1093 = v17:ToEnum(v961);
                        if v1093 then
                          local v1119 = 0 + 0;
                          while true do
                            if (v1119 == (0 + 0)) then
                              v1042.Enum = v1093;
                              v1042.ObjectID = v1093;
                              break;
                            end
                          end
                        end
                        break;
                      end
                    end
                  end);
                end
                v1041 = 4 - 1;
              end
            end
          end
          return;
        end
        return v516(v557, ...);
      end
    end
  end;
  setreadonly(v515, true);
  v24(function()
    pcall(function()
      setreadonly(v515, false);
      v515.__namecall = v516;
      setreadonly(v515, true);
    end);
  end);
end
local v39 = require(v12.PlayerScripts.Modules.ClientReplicatedClasses.ClientFighter.ClientItem);
local v40 = v39.GetViewModelDetails;
if v40 then
  v39.GetViewModelDetails = function(v559, ...)
    local v560 = 0 - 0;
    local v561;
    local v562;
    local v563;
    while true do
      if (v560 == (205 - (11 + 192))) then
        v563 = v561.ViewModelName or v559.Name;
        if (v563 and v20[v563] and v20[v563].Skin) then
          local v964 = v20[v563].Skin.Name;
          local v965 = {};
          for v998, v999 in pairs(v561) do
            v965[v998] = v999;
          end
          v965.ViewModelName = v964;
          return v965;
        end
        v560 = 2 + 1;
      end
      if (v560 == (175 - (135 + 40))) then
        local v810 = 0;
        while true do
          if (v810 == (3 - 2)) then
            v560 = 2 - 1;
            break;
          end
          if (v810 == (0 - 0)) then
            v561 = v40(v559, ...);
            if (type(v561) ~= "table") then
              return v561;
            end
            v810 = 1 + 0;
          end
        end
      end
      if ((6 - 3) == v560) then
        return v561;
      end
      if (v560 == (1 - 0)) then
        v562 = v559.ClientFighter and v559.ClientFighter.Player;
        if (v562 ~= v12) then
          return v561;
        end
        v560 = 178 - (50 + 126);
      end
    end
  end;
  v24(function()
    v39.GetViewModelDetails = v40;
  end);
end
local v41 = v39._CreateViewModel;
v39._CreateViewModel = function(v181, v182)
  local v183 = v181.ClientFighter and v181.ClientFighter.Player;
  local v184 = v181.Name;
  local v185 = nil;
  if ((v183 == v12) and v20[v184]) then
    v185 = v20[v184];
  end
  if (v185 and (type(v182) == "table")) then
    pcall(function()
      local v621 = 0 - 0;
      local v622;
      while true do
        if (v621 == (0 + 0)) then
          v622 = v181:ToEnum("Data");
          if (v622 and v182[v622]) then
            local v1001 = 1413 - (1233 + 180);
            local v1002;
            while true do
              if (v1001 == (1550 - (647 + 902))) then
                if v185.Skin then
                  local v1086 = v181:ToEnum("Name");
                  if v1086 then
                    v1002[v1086] = v185.Skin.Name;
                  end
                end
                break;
              end
              if (v1001 == 0) then
                v1002 = v182[v622];
                for v1070, v1071 in pairs(v185) do
                  local v1072 = v181:ToEnum(v1070);
                  if v1072 then
                    v1002[v1072] = v1071;
                  end
                end
                v1001 = 970 - (522 + 447);
              end
            end
          end
          break;
        end
      end
    end);
  end
  local v186, v187, v188, v189;
  if (v185 and (type(v181.Data) == "table")) then
    pcall(function()
      local v623 = 1421 - (107 + 1314);
      while true do
        if (v623 == (1 + 1)) then
          if v185.Skin then
            v181.Data.Name = v185.Skin.Name;
            v181.Data.Skin = v185.Skin;
          end
          if v185.Wrap then
            v181.Data.Wrap = v185.Wrap;
          end
          v623 = 3;
        end
        if (v623 == (0 - 0)) then
          v186 = v181.Data.Name;
          v187 = v181.Data.Skin;
          v623 = 1 + 0;
        end
        if (v623 == (5 - 2)) then
          if v185.Charm then
            v181.Data.Charm = v185.Charm;
          end
          break;
        end
        if (v623 == (3 - 2)) then
          v188 = v181.Data.Wrap;
          v189 = v181.Data.Charm;
          v623 = 1912 - (716 + 1194);
        end
      end
    end);
  end
  local v190 = v41(v181, v182);
  if ((type(v181.Data) == "table") and (v186 ~= nil)) then
    pcall(function()
      local v624 = 0 + 0;
      local v625;
      while true do
        if (v624 == (0 + 0)) then
          v625 = 503 - (74 + 429);
          while true do
            if (v625 == (1 - 0)) then
              v181.Data.Wrap = v188;
              v181.Data.Charm = v189;
              break;
            end
            if (v625 == (0 + 0)) then
              v181.Data.Name = v186;
              v181.Data.Skin = v187;
              v625 = 1;
            end
          end
          break;
        end
      end
    end);
  end
  return v190;
end;
v24(function()
  v39._CreateViewModel = v41;
end);
local v43 = v16.GetViewModelImageFromWeaponData;
if v43 then
  v16.GetViewModelImageFromWeaponData = function(v566, v567, v568)
    local v569 = 0 - 0;
    local v570;
    local v571;
    while true do
      if (v569 == (0 - 0)) then
        if not v567 then
          return v43(v566, v567, v568);
        end
        v570 = v567.Name;
        v569 = 1 + 0;
      end
      if (v569 == (5 - 3)) then
        if v571 then
          local v967 = 0 - 0;
          local v968;
          while true do
            if ((0 - 0) == v967) then
              v968 = v566.ViewModels and v566.ViewModels[v571.Name];
              if v968 then
                return v968[(v568 and "ImageHighResolution") or "Image"] or v968.Image;
              end
              break;
            end
          end
        end
        return v43(v566, v567, v568);
      end
      if (v569 == (434 - (279 + 154))) then
        v571 = v567.Skin;
        if (not v571 and v20[v570] and v20[v570].Skin) then
          v571 = v20[v570].Skin;
        end
        v569 = 780 - (454 + 324);
      end
    end
  end;
  v24(function()
    v16.GetViewModelImageFromWeaponData = v43;
  end);
end
local v44 = game:GetService("UserInputService");
local v45 = game:GetService("CoreGui");
local v46 = Instance.new("ScreenGui");
v46.Name = "AbyssApollo";
v46.ResetOnSpawn = false;
v46.IgnoreGuiInset = true;
v46.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
if (syn and syn.protect_gui) then
  local v520 = 0 + 0;
  while true do
    if (v520 == 0) then
      syn.protect_gui(v46);
      v46.Parent = v45;
      break;
    end
  end
elseif gethui then
  v46.Parent = gethui();
else
  v46.Parent = v45;
end
local v52 = Instance.new("Frame");
v52.Size = UDim2.new(1 + 0, 555 - (443 + 112), 1480 - (888 + 591), 17 - (12 + 5));
v52.BackgroundColor3 = Color3.fromRGB(0 + 0, 0 - 0, 0 + 0);
v52.BackgroundTransparency = 1093.55 - (277 + 816);
v52.BorderSizePixel = 0 - 0;
v52.ZIndex = 1184 - (1058 + 125);
v52.Parent = v46;
local v59 = Instance.new("Frame");
v59.Size = UDim2.new(0 - 0, 2398 - (136 + 1542), 0 + 0, 477 + 3);
v59.Position = UDim2.new(975.5 - (815 + 160), -(261 + 99), 0.5 - 0, -(569 - 329));
v59.BackgroundColor3 = Color3.fromRGB(4 + 10, 43 - 28, 32 - 14);
v59.BorderSizePixel = 1898 - (41 + 1857);
v59.Active = true;
v59.Draggable = true;
v59.ClipsDescendants = true;
v59.ZIndex = 1102 - (770 + 322);
v59.Parent = v46;
v59.Visible = false;
v52.Visible = false;
Instance.new("UICorner", v59).CornerRadius = UDim.new(1893 - (1222 + 671), 25 - 15);
local v70 = Instance.new("Frame");
v70.Size = UDim2.new(1 - 0, 1182 - (229 + 953), 1774 - (1111 + 663), 1623 - (874 + 705));
v70.BackgroundColor3 = Color3.fromRGB(14, 40 - 25, 3 + 15);
v70.BorderSizePixel = 0 + 0;
v70.ZIndex = 22 - 11;
v70.Parent = v59;
local v76 = Instance.new("Frame");
v76.Size = UDim2.new(1 - 0, 0 + 0, 679 - (642 + 37), 1 + 0);
v76.Position = UDim2.new(0 + 0, 0 - 0, 455 - (233 + 221), -1);
v76.BackgroundColor3 = Color3.fromRGB(38 - 10, 11 + 19, 83 - 47);
v76.BorderSizePixel = 0 + 0;
v76.ZIndex = 1553 - (718 + 823);
v76.Parent = v70;
local v83 = Instance.new("TextLabel");
v83.Size = UDim2.new(0 + 0, 1065 - (266 + 539), 2 - 1, 0);
v83.Position = UDim2.new(0 + 0, 12 + 6, 0 - 0, 1225 - (636 + 589));
v83.BackgroundTransparency = 2 - 1;
v83.Text = "AbyssApollo  ·  v1.8.8";
v83.TextColor3 = Color3.fromRGB(484 - 249, 915 - 680, 191 + 49);
v83.TextSize = 6 + 9;
v83.Font = Enum.Font.GothamBold;
v83.TextXAlignment = Enum.TextXAlignment.Left;
v83.ZIndex = 12;
v83.Parent = v70;
local v96 = Instance.new("Frame");
v96.Size = UDim2.new(0, 1820 - (1199 + 121), 1016 - (657 + 358), 0);
v96.Position = UDim2.new(0 - 0, 439 - 179, 0 - 0, 1187 - (1151 + 36));
v96.BackgroundTransparency = 1;
v96.ZIndex = 12 + 0;
v96.Parent = v70;
local v102 = Instance.new("UIListLayout");
v102.FillDirection = Enum.FillDirection.Horizontal;
v102.SortOrder = Enum.SortOrder.LayoutOrder;
v102.Padding = UDim.new(0 + 0, 17 - 11);
v102.VerticalAlignment = Enum.VerticalAlignment.Center;
v102.Parent = v96;
local v111 = Instance.new("TextButton");
v111.Size = UDim2.new(1832 - (1552 + 280), 862 - (64 + 770), 0 + 0, 63 - 35);
v111.Position = UDim2.new(1 + 0, -38, 0.5 + 0, -(20 - 6));
v111.BackgroundColor3 = Color3.fromRGB(18 + 6, 1269 - (157 + 1086), 63 - 31);
v111.Text = "×";
v111.TextColor3 = Color3.fromRGB(875 - 675, 2169 - (1618 + 351), 322 - 112);
v111.TextSize = 21 - 5;
v111.Font = Enum.Font.GothamBold;
v111.AutoButtonColor = false;
v111.ZIndex = 831 - (599 + 220);
v111.Parent = v70;
Instance.new("UICorner", v111).CornerRadius = UDim.new(0 - 0, 1937 - (1813 + 118));
v111.MouseButton1Click:Connect(function()
  v59.Visible = false;
  v52.Visible = false;
end);
local v123 = Instance.new("ScrollingFrame");
v123.Size = UDim2.new(1, -(116 - 80), 1034 - (912 + 121), -(56 + 20));
v123.Position = UDim2.new(1217 - (841 + 376), 24 - 6, 0 + 0, 158 - 100);
v123.BackgroundTransparency = 860 - (464 + 395);
v123.BorderSizePixel = 0 + 0;
v123.ScrollBarThickness = 10 - 6;
v123.ScrollBarImageColor3 = Color3.fromRGB(25 + 25, 889 - (467 + 370), 123 - 63);
v123.CanvasSize = UDim2.new(0 + 0, 0, 0 - 0, 0 + 0);
v123.AutomaticCanvasSize = Enum.AutomaticSize.Y;
v123.ZIndex = 25 - 14;
v123.Parent = v59;
local v135 = Instance.new("UIListLayout");
v135.SortOrder = Enum.SortOrder.LayoutOrder;
v135.Padding = UDim.new(520 - (150 + 370), 1292 - (74 + 1208));
v135.Parent = v123;
local v139, v140, v141 = {}, {}, nil;
local function v142(v194, v195)
  local v196 = 0 - 0;
  local v197;
  local v198;
  local v199;
  local v200;
  while true do
    if (v196 == (18 - 14)) then
      v198.Font = Enum.Font.GothamMedium;
      v198.AutoButtonColor = false;
      v198.ZIndex = 10 + 3;
      v196 = 395 - (14 + 376);
    end
    if (v196 == (10 - 4)) then
      v199.Position = UDim2.new(0 + 0, 4, 1 + 0, -(2 + 0));
      v199.BackgroundColor3 = v29;
      v199.BorderSizePixel = 0 - 0;
      v196 = 2 + 5;
    end
    if (v196 == (2 + 0)) then
      v198 = Instance.new("TextButton");
      v198.Size = UDim2.new(79 - (23 + 55), 1397 - (819 + 578), 2 - 1, -(3 + 0));
      v198.BackgroundTransparency = 1 + 0;
      v196 = 1940 - (1834 + 103);
    end
    if (v196 == (1 - 0)) then
      v197.LayoutOrder = v195;
      v197.ZIndex = 4 + 8;
      v197.Parent = v96;
      v196 = 5 - 3;
    end
    if (v196 == (908 - (652 + 249))) then
      local v640 = 0;
      while true do
        if (v640 == (2 - 1)) then
          v199.Parent = v197;
          v196 = 1876 - (708 + 1160);
          break;
        end
        if (v640 == (0 - 0)) then
          v199.Visible = false;
          v199.ZIndex = 25 - 11;
          v640 = 28 - (10 + 17);
        end
      end
    end
    if (5 == v196) then
      v198.Parent = v197;
      v199 = Instance.new("Frame");
      v199.Size = UDim2.new(1 + 0, -(1774 - (1536 + 230)), 1732 - (1400 + 332), 1 + 1);
      v196 = 11 - 5;
    end
    if (v196 == (1911 - (242 + 1666))) then
      v198.Text = v194;
      v198.TextColor3 = Color3.fromRGB(60 + 80, 52 + 88, 128 + 22);
      v198.TextSize = 953 - (850 + 90);
      v196 = 3 + 1;
    end
    if (v196 == (0 - 0)) then
      v197 = Instance.new("Frame");
      v197.Size = UDim2.new(1009 - (615 + 394), 82 + 8, 0, 1422 - (360 + 1030));
      v197.BackgroundTransparency = 1 + 0;
      v196 = 4 - 3;
    end
    if (v196 == (22 - 14)) then
      v200 = { ["active"] = false };
      v140[#v140 + 1] = { ["btn"] = v198, ["underline"] = v199, ["data"] = v200, ["name"] = v194 };
      v198.MouseButton1Click:Connect(function()
        local v776 = 651 - (59 + 592);
        while true do
          if ((0 - 0) == v776) then
            for v1011, v1012 in ipairs(v140) do
              v1012.data.active = v1012.name == v194;
              v1012.btn.TextColor3 = (v1012.data.active and v29) or Color3.fromRGB(192 - 52, 1801 - (909 + 752), 1373 - (109 + 1114));
              v1012.underline.Visible = v1012.data.active;
            end
            for v1016, v1017 in pairs(v139) do
              v1017.Visible = v1016 == v194;
            end
            v776 = 1 - 0;
          end
          if (v776 == (1 + 0)) then
            v141 = v194;
            break;
          end
        end
      end);
      break;
    end
  end
end
local function v143(v201)
  local v202 = 242 - (6 + 236);
  local v203;
  local v204;
  while true do
    if (v202 == (2 + 1)) then
      v204.Padding = UDim.new(0 + 0, 10);
      v204.Parent = v203;
      v139[v201] = v203;
      v202 = 8 - 4;
    end
    if (2 == v202) then
      v203.Parent = v123;
      v204 = Instance.new("UIListLayout");
      v204.SortOrder = Enum.SortOrder.LayoutOrder;
      v202 = 3;
    end
    if (v202 == (6 - 2)) then
      return v203;
    end
    if (v202 == 0) then
      v203 = Instance.new("Frame");
      v203.Size = UDim2.new(1 + 0, 1133 - (1076 + 57), 0 + 0, 689 - (579 + 110));
      v203.AutomaticSize = Enum.AutomaticSize.Y;
      v202 = 1 + 0;
    end
    if ((1 - 0) == v202) then
      v203.BackgroundTransparency = 2 - 1;
      v203.Visible = false;
      v203.ZIndex = 5 + 6;
      v202 = 2 + 0;
    end
  end
end
local function v144(v205, v206, v207)
  local v208 = Instance.new("Frame");
  v208.Size = UDim2.new(0.5 + 0, -(3 + 2), 407 - (174 + 233), 0 - 0);
  v208.AutomaticSize = Enum.AutomaticSize.Y;
  v208.BackgroundColor3 = Color3.fromRGB(35 - 15, 10 + 11, 1199 - (663 + 511));
  v208.BorderSizePixel = 0 + 0;
  v208.LayoutOrder = v207;
  v208.ZIndex = 11 + 0;
  v208.Parent = v205;
  Instance.new("UICorner", v208).CornerRadius = UDim.new(0 + 0, 24 - 16);
  local v218 = Instance.new("TextLabel");
  v218.Size = UDim2.new(1 + 0, -20, 0, 65 - 37);
  v218.Position = UDim2.new(0 - 0, 7 + 7, 0 - 0, 5 + 1);
  v218.BackgroundTransparency = 1 + 0;
  v218.Text = v206;
  v218.TextColor3 = Color3.fromRGB(952 - (478 + 244), 747 - (440 + 77), 1041 - (768 + 33));
  v218.TextSize = 6 + 7;
  v218.Font = Enum.Font.GothamBold;
  v218.TextXAlignment = Enum.TextXAlignment.Left;
  v218.ZIndex = 43 - 31;
  v218.Parent = v208;
  local v231 = Instance.new("Frame");
  v231.Size = UDim2.new(1557 - (655 + 901), -(6 + 22), 0 + 0, 0 + 0);
  v231.Position = UDim2.new(0 - 0, 14, 1672 - (741 + 931), 38);
  v231.AutomaticSize = Enum.AutomaticSize.Y;
  v231.BackgroundTransparency = 1446 - (695 + 750);
  v231.ZIndex = 40 - 28;
  v231.Parent = v208;
  local v238 = Instance.new("UIListLayout");
  v238.SortOrder = Enum.SortOrder.LayoutOrder;
  v238.Padding = UDim.new(0 - 0, 37 - 29);
  v238.Parent = v231;
  local v243 = Instance.new("UIPadding");
  v243.PaddingBottom = UDim.new(0 + 0, 48 - 36);
  v243.Parent = v208;
  return v208, v231;
end
local function v145(v246, v247)
  local v248 = 0 + 0;
  local v249;
  local v250;
  while true do
    if (v248 == (351 - (285 + 66))) then
      local v661 = 0 - 0;
      while true do
        if (v661 == (1310 - (682 + 628))) then
          v249 = Instance.new("Frame");
          v249.Size = UDim2.new(4 - 3, 0 + 0, 494 - (64 + 430), 0);
          v661 = 1 + 0;
        end
        if (v661 == (1 + 0)) then
          v249.AutomaticSize = Enum.AutomaticSize.Y;
          v248 = 300 - (176 + 123);
          break;
        end
      end
    end
    if (v248 == (1 + 0)) then
      local v662 = 0 + 0;
      while true do
        if (v662 == (1 + 0)) then
          v249.ZIndex = 22 - 11;
          v248 = 271 - (239 + 30);
          break;
        end
        if (v662 == (0 + 0)) then
          v249.BackgroundTransparency = 1;
          v249.LayoutOrder = v247;
          v662 = 1 + 0;
        end
      end
    end
    if (v248 == 2) then
      v249.Parent = v246;
      v250 = Instance.new("UIListLayout");
      v250.FillDirection = Enum.FillDirection.Horizontal;
      v248 = 4 - 1;
    end
    if (v248 == (12 - 8)) then
      return v249;
    end
    if ((1 + 2) == v248) then
      local v666 = 315 - (306 + 9);
      while true do
        if (v666 == (3 - 2)) then
          v250.Parent = v249;
          v248 = 1 + 3;
          break;
        end
        if (v666 == (0 + 0)) then
          v250.SortOrder = Enum.SortOrder.LayoutOrder;
          v250.Padding = UDim.new(0 + 0, 28 - 18);
          v666 = 1978 - (1053 + 924);
        end
      end
    end
  end
end
local function v146(v251, v252, v253, v254)
  local v255 = Instance.new("TextButton");
  v255.Size = UDim2.new(1 + 0, 1375 - (1140 + 235), 0 + 0, 28 + 2);
  v255.BackgroundColor3 = Color3.fromRGB(8 + 20, 81 - (33 + 19), 13 + 21);
  v255.Text = v252;
  v255.TextColor3 = Color3.fromRGB(674 - 449, 100 + 125, 510 - 275);
  v255.TextSize = 5 + 7;
  v255.Font = Enum.Font.GothamMedium;
  v255.AutoButtonColor = false;
  v255.LayoutOrder = v254;
  v255.ZIndex = 24 - 11;
  v255.Parent = v251;
  Instance.new("UICorner", v255).CornerRadius = UDim.new(765 - (181 + 584), 5 + 0);
  v255.MouseEnter:Connect(function()
    v255.BackgroundColor3 = Color3.fromRGB(725 - (586 + 103), 77 - 39, 5 + 39);
  end);
  v255.MouseLeave:Connect(function()
    v255.BackgroundColor3 = Color3.fromRGB(28, 115 - 86, 104 - 70);
  end);
  v255.MouseButton1Click:Connect(v253);
  return v255;
end
local function v147(v268, v269, v270, v271)
  local v272 = 1488 - (1309 + 179);
  local v273;
  while true do
    local v523 = 0 - 0;
    while true do
      if (v523 == (1 + 1)) then
        if (v272 == (0 - 0)) then
          v273 = Instance.new("TextButton");
          v273.Size = UDim2.new(1, 0 + 0, 0 - 0, 63 - 31);
          v273.BackgroundColor3 = v29;
          v272 = 610 - (295 + 314);
        end
        break;
      end
      if (v523 == (777 - (55 + 722))) then
        if (v272 == (9 - 5)) then
          v273.MouseButton1Click:Connect(v270);
          return v273;
        end
        if (v272 == (1964 - (1300 + 662))) then
          v273.Font = Enum.Font.GothamBold;
          v273.AutoButtonColor = false;
          v273.LayoutOrder = v271;
          v272 = 3;
        end
        v523 = 1 + 0;
      end
      if (v523 == (3 - 2)) then
        if (v272 == (1756 - (1178 + 577))) then
          v273.Text = v269;
          v273.TextColor3 = Color3.fromRGB(133 + 122, 753 - 498, 1660 - (851 + 554));
          v273.TextSize = 11 + 1;
          v272 = 5 - 3;
        end
        if ((6 - 3) == v272) then
          v273.ZIndex = 315 - (115 + 187);
          v273.Parent = v268;
          Instance.new("UICorner", v273).CornerRadius = UDim.new(0 + 0, 5 + 0);
          v272 = 15 - 11;
        end
        v523 = 1163 - (160 + 1001);
      end
    end
  end
end
local function v148(v274, v275, v276, v277, v278)
  local v279 = 0 - 0;
  local v280;
  local v281;
  local v282;
  local v283;
  local v284;
  while true do
    if (v279 == (0 + 0)) then
      v280 = Instance.new("Frame");
      v280.Size = UDim2.new(1 + 0, 0 - 0, 0, 390 - (237 + 121));
      v280.BackgroundTransparency = 2 - 1;
      v280.LayoutOrder = v278;
      v280.ZIndex = 7 + 6;
      v280.Parent = v274;
      v279 = 898 - (525 + 372);
    end
    if (v279 == (3 - 1)) then
      v281.Font = Enum.Font.GothamMedium;
      v281.TextXAlignment = Enum.TextXAlignment.Left;
      v281.ZIndex = 6 + 8;
      v281.Parent = v280;
      v282 = Instance.new("TextButton");
      v282.Size = UDim2.new(0 - 0, 186 - (96 + 46), 0 + 0, 40 - 18);
      v279 = 510 - (353 + 154);
    end
    if (v279 == 1) then
      v281 = Instance.new("TextLabel");
      v281.Size = UDim2.new(778 - (643 + 134), -(22 + 38), 1 + 0, 0 - 0);
      v281.BackgroundTransparency = 3 - 2;
      v281.Text = v275;
      v281.TextColor3 = Color3.fromRGB(216 + 9, 324 - 99, 461 - 226);
      v281.TextSize = 26 - 13;
      v279 = 88 - (7 + 79);
    end
    if (v279 == (722 - (316 + 403))) then
      v282.Position = UDim2.new(1 + 0, -44, 0.5 - 0, -(23 - 12));
      v282.BackgroundColor3 = (v276 and v29) or Color3.fromRGB(15 + 25, 105 - 63, 35 + 13);
      v282.Text = "";
      v282.AutoButtonColor = false;
      v282.ZIndex = 1097 - (1038 + 45);
      v282.Parent = v280;
      v279 = 2 + 2;
    end
    if (v279 == 5) then
      v283.ZIndex = 32 - 17;
      v283.Parent = v282;
      Instance.new("UICorner", v283).CornerRadius = UDim.new(3 - 2, 0 - 0);
      v284 = v276;
      v282.MouseButton1Click:Connect(function()
        local v777 = 113 - (88 + 25);
        while true do
          if (v777 == (0 - 0)) then
            v284 = not v284;
            v282.BackgroundColor3 = (v284 and v29) or Color3.fromRGB(83 - 43, 21 + 21, 3 + 45);
            v777 = 1;
          end
          if (v777 == (1 - 0)) then
            v283.Position = (v284 and UDim2.new(1 + 0, -(52 - 34), 17.5 - (12 + 5), -(30 - 22))) or UDim2.new(0 - 0, 3, 0.5 - 0, -(19 - 11));
            v277(v284);
            break;
          end
        end
      end);
      break;
    end
    if (v279 == (1 + 3)) then
      Instance.new("UICorner", v282).CornerRadius = UDim.new(4 - 3, 0 + 0);
      v283 = Instance.new("Frame");
      v283.Size = UDim2.new(1973 - (1656 + 317), 15 + 1, 0 + 0, 42 - 26);
      v283.Position = (v276 and UDim2.new(4 - 3, -(372 - (5 + 349)), 0.5 - 0, -(4 + 4))) or UDim2.new(1271 - (266 + 1005), 2 + 1, 0.5 - 0, -(9 - 1));
      v283.BackgroundColor3 = Color3.fromRGB(1951 - (561 + 1135), 331 - 76, 838 - 583);
      v283.BorderSizePixel = 1066 - (507 + 559);
      v279 = 12 - 7;
    end
  end
end
local v149 = { ["Common"] = Color3.fromRGB(345 - (4 + 161), 556 - 376, 578 - (212 + 176)), ["Rare"] = Color3.fromRGB(995 - (250 + 655), 463 - 293, 445 - 190), ["Legendary"] = Color3.fromRGB(752 - (322 + 175), 743 - (173 + 390), 60), ["Mythical"] = Color3.fromRGB(344 - 124, 2046 - (1869 + 87), 14 + 206), ["Unique"] = Color3.fromRGB(416 - 296, 240, 2061 - (484 + 1417)), ["Unobtainable"] = Color3.fromRGB(300 - 160, 846 - (57 + 649), 234 - 94) };
v142("Home", 774 - (48 + 725));
v142("Cosmetics", 514 - (433 + 79));
v142("Settings", 4 - 1);
v143("Home");
v143("Cosmetics");
v143("Settings");
do
  local v285 = 0 + 0;
  local v286;
  local v287;
  local v288;
  local v289;
  local v290;
  local v291;
  local v292;
  local v293;
  local v294;
  local v295;
  while true do
    if (v285 == 3) then
      local v698 = 0;
      while true do
        if (v698 == (0 - 0)) then
          v288.TextSize = 13 + 9;
          v288.Font = Enum.Font.GothamBold;
          v698 = 4 - 3;
        end
        if (v698 == (4 - 2)) then
          v288.Parent = v287;
          v285 = 3 + 1;
          break;
        end
        if (v698 == 1) then
          v288.TextXAlignment = Enum.TextXAlignment.Left;
          v288.ZIndex = 4 + 8;
          v698 = 1 + 1;
        end
      end
    end
    if (v285 == (858 - (152 + 701))) then
      v289.TextColor3 = Color3.fromRGB(1461 - (430 + 881), 58 + 92, 1060 - (557 + 338));
      v289.TextSize = 29 - 16;
      v289.Font = Enum.Font.Gotham;
      v289.TextXAlignment = Enum.TextXAlignment.Left;
      v289.ZIndex = 4 + 8;
      v285 = 6;
    end
    if (v285 == (19 - 12)) then
      v293.BackgroundTransparency = 1;
      v293.Text = "✓ Working";
      v293.TextColor3 = Color3.fromRGB(1793 - (1506 + 167), 220, 490 - 350);
      v293.TextSize = 34 - 21;
      v293.Font = Enum.Font.GothamMedium;
      v285 = 14 - 6;
    end
    if (v285 == (17 - 9)) then
      v293.TextXAlignment = Enum.TextXAlignment.Left;
      v293.ZIndex = 814 - (499 + 302);
      v293.Parent = v292;
      v291, v294 = v144(v290, "Hotkey", 868 - (39 + 827));
      v295 = Instance.new("TextLabel");
      v285 = 7 + 2;
    end
    if (v285 == (0 - 0)) then
      v286 = v139["Home"];
      v287 = Instance.new("Frame");
      v287.Size = UDim2.new(1 + 0, 0 - 0, 0 - 0, 357 - 267);
      v287.BackgroundColor3 = Color3.fromRGB(357 - (258 + 79), 3 + 18, 37 - 12);
      v287.BorderSizePixel = 0 + 0;
      v285 = 1672 - (1231 + 440);
    end
    if ((67 - (34 + 24)) == v285) then
      v295.Size = UDim2.new(2 - 1, 0 + 0, 0 + 0, 37 - 13);
      v295.BackgroundTransparency = 105 - (103 + 1);
      v295.Text = v19.ToggleKey;
      v295.TextColor3 = v29;
      v295.TextSize = 570 - (475 + 79);
      v285 = 21 - 11;
    end
    if (v285 == 4) then
      v289 = Instance.new("TextLabel");
      v289.Size = UDim2.new(2 - 1, -40, 0 - 0, 64 - 44);
      v289.Position = UDim2.new(1589 - (877 + 712), 3 + 17, 0 + 0, 104 - 54);
      v289.BackgroundTransparency = 1504 - (1395 + 108);
      v289.Text = "AbyssApollo";
      v285 = 14 - 9;
    end
    if (v285 == (1210 - (7 + 1197))) then
      v289.Parent = v287;
      v290 = v145(v286, 1 + 1);
      v291, v292 = v144(v290, "Status", 1 + 0);
      v293 = Instance.new("TextLabel");
      v293.Size = UDim2.new(320 - (27 + 292), 0 + 0, 0 - 0, 58 - 38);
      v285 = 8 - 1;
    end
    if (10 == v285) then
      v295.Font = Enum.Font.GothamBold;
      v295.TextXAlignment = Enum.TextXAlignment.Left;
      v295.ZIndex = 13 + 0;
      v295.Parent = v294;
      break;
    end
    if (v285 == (1 + 0)) then
      v287.LayoutOrder = 1 + 0;
      v287.ZIndex = 46 - 35;
      v287.Parent = v286;
      Instance.new("UICorner", v287).CornerRadius = UDim.new(0 - 0, 14 - 6);
      v288 = Instance.new("TextLabel");
      v285 = 141 - (43 + 96);
    end
    if (v285 == (8 - 6)) then
      local v742 = 1284 - (299 + 985);
      while true do
        if (v742 == (0 - 0)) then
          v288.Size = UDim2.new(1, -(34 + 6), 0 + 0, 59 - 29);
          v288.Position = UDim2.new(0 + 0, 20, 880 - (672 + 208), 33 - 15);
          v742 = 1 + 0;
        end
        if ((133 - (14 + 118)) == v742) then
          v288.BackgroundTransparency = 1 + 0;
          v288.Text = "AbyssApollo";
          v742 = 1753 - (1414 + 337);
        end
        if (v742 == (1942 - (1642 + 298))) then
          v288.TextColor3 = Color3.fromRGB(612 - 377, 675 - 440, 726 - 481);
          v285 = 1 + 2;
          break;
        end
      end
    end
  end
end
local function v150(v296)
  local v297 = 0 + 0;
  local v298;
  local v299;
  while true do
    if (v297 == (976 - (357 + 615))) then
      v299.Font = Enum.Font.GothamBold;
      v299.ZIndex = 8868 + 132;
      v299.Parent = v46;
      v297 = 8 - 3;
    end
    if ((3 + 0) == v297) then
      v299.Text = "✓ " .. tostring(v296);
      v299.TextColor3 = Color3.fromRGB(625 - 370, 175 + 80, 219 + 36);
      v299.TextSize = 13;
      v297 = 4;
    end
    if (v297 == (2 - 1)) then
      local v750 = 0 + 0;
      local v751;
      while true do
        if (v750 == (0 + 0)) then
          v751 = 0 + 0;
          while true do
            if (v751 == (1 - 0)) then
              v299.Size = UDim2.new(1301 - (384 + 917), 897 - (128 + 569), 1543 - (1407 + 136), 341 - (105 + 202));
              v297 = 2;
              break;
            end
            if (v751 == 0) then
              v299 = Instance.new("TextLabel");
              v299.Name = "ApolloToast";
              v751 = 1;
            end
          end
          break;
        end
      end
    end
    if (v297 == (1892 - (687 + 1200))) then
      Instance.new("UICorner", v299).CornerRadius = UDim.new(1710 - (556 + 1154), 28 - 20);
      v9:Create(v299, TweenInfo.new(95.25 - (9 + 86)), { ["Position"] = UDim2.new(0.5, -(255 - 155), 0, 20 + 0) }):Play();
      task.delay(2.5 - 1, function()
        if (v299 and v299.Parent) then
          local v935 = v9:Create(v299, TweenInfo.new(421.3 - (275 + 146)), { ["Position"] = UDim2.new(0.5 + 0, -(164 - (29 + 35)), 1068 - (728 + 340), -(1830 - (816 + 974))), ["BackgroundTransparency"] = 2 - 1, ["TextTransparency"] = 4 - 3 });
          v935:Play();
          v935.Completed:Connect(function()
            if v299 then
              v299:Destroy();
            end
          end);
        end
      end);
      break;
    end
    if ((0 - 0) == v297) then
      local v753 = 0 - 0;
      while true do
        if (v753 == (1 + 0)) then
          if v298 then
            v298:Destroy();
          end
          v297 = 1013 - (53 + 959);
          break;
        end
        if (v753 == (0 - 0)) then
          if (not v46 or v22) then
            return;
          end
          v298 = v46:FindFirstChild("ApolloToast");
          v753 = 409 - (312 + 96);
        end
      end
    end
    if (v297 == (3 - 1)) then
      local v754 = 285 - (147 + 138);
      while true do
        if (v754 == (899 - (813 + 86))) then
          v299.Position = UDim2.new(0.5 + 0, -100, 0 + 0, -(74 - 34));
          v299.BackgroundColor3 = Color3.fromRGB(552 - (18 + 474), 190, 38 + 72);
          v754 = 1;
        end
        if (v754 == (3 - 2)) then
          v299.BorderSizePixel = 0;
          v297 = 3;
          break;
        end
      end
    end
  end
end
local function v151(v300, v301, v302, v303)
  local v304 = 46 - (45 + 1);
  local v305;
  while true do
    if (v304 == 2) then
      if ((v302 == "None") or (v302 == "")) then
        v20[v300][v301] = nil;
        if not next(v20[v300]) then
          v20[v300] = nil;
        end
      else
        local v814 = 1086 - (860 + 226);
        local v815;
        while true do
          if (v814 == (1 + 0)) then
            v815.Name = v302;
            v815.Type = v305.Type or v301;
            v814 = 2;
          end
          if ((305 - (121 + 182)) == v814) then
            v815.Seed = v815.Seed or math.random(1 + 0, 1001212 - (583 + 629));
            if (v303 ~= nil) then
              v815.Inverted = v303;
            end
            v814 = 1243 - (988 + 252);
          end
          if (v814 == (0 + 0)) then
            local v1022 = 0 + 0;
            while true do
              if ((1970 - (49 + 1921)) == v1022) then
                v815 = {};
                for v1073, v1074 in pairs(v305) do
                  v815[v1073] = v1074;
                end
                v1022 = 891 - (223 + 667);
              end
              if (v1022 == (1 + 0)) then
                v814 = 53 - (51 + 1);
                break;
              end
            end
          end
          if (v814 == (5 - 2)) then
            if v17 then
              pcall(function()
                local v1060 = 0 - 0;
                local v1061;
                while true do
                  if (v1060 == (1125 - (146 + 979))) then
                    v1061 = v17:ToEnum(v302);
                    if v1061 then
                      local v1105 = 0 + 0;
                      while true do
                        if (v1105 == (605 - (311 + 294))) then
                          v815.Enum = v1061;
                          v815.ObjectID = v1061;
                          break;
                        end
                      end
                    end
                    break;
                  end
                end
              end);
            end
            v20[v300][v301] = v815;
            break;
          end
        end
      end
      v27();
      v304 = 8 - 5;
    end
    if (v304 == (0 + 0)) then
      if ((type(v300) ~= "string") or (v300 == "")) then
        return;
      end
      v305 = v13.Cosmetics[v302];
      v304 = 1444 - (496 + 947);
    end
    if (3 == v304) then
      if (v301 == "Skin") then
        task.spawn(function()
          pcall(function()
            local v973 = 1358 - (1233 + 125);
            local v974;
            while true do
              if (v973 == (0 + 0)) then
                v974 = require(v12.PlayerScripts.Controllers.FighterController);
                if (v974.LocalFighter and v974.LocalFighter.EquippedItem) then
                  local v1076 = 0;
                  local v1077;
                  while true do
                    if (v1076 == (0 + 0)) then
                      v1077 = v974.LocalFighter.EquippedItem;
                      if ((v1077.Name == v300) and v1077.Data) then
                        local v1111 = 0 + 0;
                        local v1112;
                        while true do
                          if (v1111 == (0 + 0)) then
                            v1112 = v1077.Data.ItemIndex;
                            if v1112 then
                              local v1121 = 0 + 0;
                              while true do
                                if (v1121 == (1645 - (963 + 682))) then
                                  v974.LocalFighter:EquipItem((v1112 % (3 + 0)) + (1505 - (504 + 1000)));
                                  task.wait(0.1);
                                  v1121 = 1;
                                end
                                if (v1121 == 1) then
                                  v974.LocalFighter:EquipItem(v1112);
                                  break;
                                end
                              end
                            end
                            break;
                          end
                        end
                      end
                      break;
                    end
                  end
                end
                break;
              end
            end
          end);
        end);
      end
      break;
    end
    if (v304 == (1 + 0)) then
      if not v305 then
        return;
      end
      v20[v300] = v20[v300] or {};
      v304 = 2 + 0;
    end
  end
end
getgenv().ApolloApplyCosmetic = v151;
_G.ApolloApplyCosmetic = v151;
do
  local v306 = v139["Cosmetics"];
  local v307 = nil;
  local v308 = "Wrap";
  local v309 = Instance.new("Frame");
  v309.Size = UDim2.new(1 + 0, 0 - 0, 0 + 0, 420);
  v309.BackgroundTransparency = 1 + 0;
  v309.LayoutOrder = 183 - (156 + 26);
  v309.ZIndex = 7 + 4;
  v309.Parent = v306;
  local v315 = Instance.new("Frame");
  v315.Size = UDim2.new(1859.38 - (1541 + 318), -(7 - 2), 1, 0);
  v315.BackgroundColor3 = Color3.fromRGB(184 - (149 + 15), 16 + 5, 985 - (890 + 70));
  v315.BorderSizePixel = 0;
  v315.ZIndex = 128 - (39 + 78);
  v315.Parent = v309;
  Instance.new("UICorner", v315).CornerRadius = UDim.new(482 - (14 + 468), 17 - 9);
  local v322 = Instance.new("TextLabel");
  v322.Size = UDim2.new(1, -(55 - 35), 0 + 0, 28);
  v322.Position = UDim2.new(0 + 0, 14, 0 + 0, 3 + 3);
  v322.BackgroundTransparency = 1 + 0;
  v322.Text = "Weapons";
  v322.TextColor3 = Color3.fromRGB(230, 440 - 210, 238 + 2);
  v322.TextSize = 45 - 32;
  v322.Font = Enum.Font.GothamBold;
  v322.TextXAlignment = Enum.TextXAlignment.Left;
  v322.ZIndex = 1 + 11;
  v322.Parent = v315;
  local v335 = Instance.new("TextBox");
  v335.Size = UDim2.new(52 - (12 + 39), -(27 + 1), 0 - 0, 92 - 66);
  v335.Position = UDim2.new(0 + 0, 8 + 6, 0 - 0, 36);
  v335.BackgroundColor3 = Color3.fromRGB(70 - 42, 20 + 9, 514 - (91 + 389));
  v335.BorderSizePixel = 0;
  v335.PlaceholderText = "Search weapons...";
  v335.PlaceholderColor3 = Color3.fromRGB(387 - (90 + 207), 90, 507 - 402);
  v335.Text = "";
  v335.TextColor3 = Color3.fromRGB(1940 - (1596 + 114), 600 - 370, 953 - (164 + 549));
  v335.TextSize = 1450 - (1059 + 379);
  v335.Font = Enum.Font.Gotham;
  v335.ClearTextOnFocus = false;
  v335.TextXAlignment = Enum.TextXAlignment.Left;
  v335.ZIndex = 14 - 2;
  v335.Parent = v315;
  Instance.new("UICorner", v335).CornerRadius = UDim.new(0 + 0, 1 + 4);
  local v352 = Instance.new("UIPadding", v335);
  v352.PaddingLeft = UDim.new(392 - (145 + 247), 7 + 1);
  local v354 = Instance.new("ScrollingFrame");
  v354.Size = UDim2.new(844 - (268 + 575), -(1322 - (919 + 375)), 1 + 0, -(1051 - (180 + 791)));
  v354.Position = UDim2.new(0 - 0, 3 + 11, 0, 59 + 9);
  v354.BackgroundTransparency = 1919 - (1177 + 741);
  v354.BorderSizePixel = 0;
  v354.ScrollBarThickness = 1 + 3;
  v354.ScrollBarImageColor3 = Color3.fromRGB(50, 83 - 31, 780 - (254 + 466));
  v354.CanvasSize = UDim2.new(560 - (544 + 16), 0 - 0, 0, 0);
  v354.AutomaticCanvasSize = Enum.AutomaticSize.Y;
  v354.ZIndex = 640 - (294 + 334);
  v354.Parent = v315;
  local v366 = Instance.new("UIGridLayout");
  v366.CellSize = UDim2.new(109 - (96 + 13), 2017 - (962 + 959), 0 - 0, 357 - (236 + 17));
  v366.SortOrder = Enum.SortOrder.LayoutOrder;
  v366.Parent = v354;
  local v371 = Instance.new("Frame");
  v371.Size = UDim2.new(0.62 + 0, -5, 1 + 0, 0 - 0);
  v371.Position = UDim2.new(0.38 + 0, 5 + 0, 0, 198 - (37 + 161));
  v371.BackgroundColor3 = Color3.fromRGB(20, 8 + 13, 93 - 68);
  v371.BorderSizePixel = 0 - 0;
  v371.ZIndex = 6 + 5;
  v371.Parent = v309;
  Instance.new("UICorner", v371).CornerRadius = UDim.new(0 + 0, 802 - (413 + 381));
  local v379 = Instance.new("TextLabel");
  v379.Size = UDim2.new(1 + 0, -(20 + 0), 0, 59 - 31);
  v379.Position = UDim2.new(0 - 0, 1984 - (582 + 1388), 0 - 0, 5 + 1);
  v379.BackgroundTransparency = 686 - (375 + 310);
  v379.Text = "Select a weapon";
  v379.TextColor3 = Color3.fromRGB(594 - (326 + 38), 680 - 450, 342 - 102);
  v379.TextSize = 3 + 10;
  v379.Font = Enum.Font.GothamBold;
  v379.TextXAlignment = Enum.TextXAlignment.Left;
  v379.ZIndex = 5 + 7;
  v379.Parent = v371;
  local v390 = Instance.new("Frame");
  v390.Size = UDim2.new(621 - (47 + 573), -(10 + 18), 0 + 0, 110 - 84);
  v390.Position = UDim2.new(0 - 0, 1678 - (1269 + 395), 492 - (76 + 416), 479 - (319 + 124));
  v390.BackgroundTransparency = 2 - 1;
  v390.ZIndex = 77 - (39 + 26);
  v390.Parent = v371;
  local v396 = Instance.new("UIListLayout");
  v396.FillDirection = Enum.FillDirection.Horizontal;
  v396.SortOrder = Enum.SortOrder.LayoutOrder;
  v396.Padding = UDim.new(0, 4);
  v396.Parent = v390;
  local v402 = Instance.new("TextBox");
  v402.Size = UDim2.new(1008 - (564 + 443), -(172 - (54 + 90)), 198 - (45 + 153), 26);
  v402.Position = UDim2.new(0 - 0, 472 - (337 + 121), 0 + 0, 620 - (457 + 95));
  v402.BackgroundColor3 = Color3.fromRGB(81 - 53, 29, 113 - 79);
  v402.BorderSizePixel = 0;
  v402.PlaceholderText = "Search cosmetics...";
  v402.PlaceholderColor3 = Color3.fromRGB(2001 - (1261 + 650), 39 + 51, 166 - 61);
  v402.Text = "";
  v402.TextColor3 = Color3.fromRGB(2047 - (772 + 1045), 33 + 197, 240);
  v402.TextSize = 156 - (102 + 42);
  v402.Font = Enum.Font.Gotham;
  v402.ClearTextOnFocus = false;
  v402.TextXAlignment = Enum.TextXAlignment.Left;
  v402.ZIndex = 1856 - (1524 + 320);
  v402.Parent = v371;
  Instance.new("UICorner", v402).CornerRadius = UDim.new(0 + 0, 5);
  local v418 = Instance.new("UIPadding", v402);
  v418.PaddingLeft = UDim.new(0, 1278 - (1049 + 221));
  local v420 = Instance.new("ScrollingFrame");
  v420.Size = UDim2.new(1, -(84 - 56), 157 - (18 + 138), -(274 - 162));
  v420.Position = UDim2.new(1102 - (67 + 1035), 362 - (136 + 212), 0 - 0, 81 + 19);
  v420.BackgroundTransparency = 1 + 0;
  v420.BorderSizePixel = 0;
  v420.ScrollBarThickness = 1608 - (240 + 1364);
  v420.ScrollBarImageColor3 = Color3.fromRGB(8 + 42, 1134 - (1050 + 32), 214 - 154);
  v420.CanvasSize = UDim2.new(0, 0 + 0, 1055 - (331 + 724), 1347 - (634 + 713));
  v420.AutomaticCanvasSize = Enum.AutomaticSize.Y;
  v420.ZIndex = 550 - (493 + 45);
  v420.Parent = v371;
  local v431 = Instance.new("UIGridLayout");
  v431.CellSize = UDim2.new(0, 7 + 77, 0 + 0, 880 - (158 + 626));
  v431.SortOrder = Enum.SortOrder.LayoutOrder;
  v431.Parent = v420;
  local v435 = {};
  local function v436()
    for v573, v574 in ipairs(v435) do
      if (v574.name == v308) then
        v574.btn.BackgroundColor3 = v29;
        v574.btn.TextColor3 = Color3.fromRGB(899 - (269 + 375), 980 - (267 + 458), 80 + 175);
      else
        local v780 = 0;
        while true do
          if (v780 == (0 - 0)) then
            v574.btn.BackgroundColor3 = Color3.fromRGB(846 - (667 + 151), 1526 - (1410 + 87), 2 + 32);
            v574.btn.TextColor3 = Color3.fromRGB(1271 - (1035 + 56), 1139 - (114 + 845), 76 + 119);
            break;
          end
        end
      end
    end
  end
  local function v437()
    local v524 = 0;
    local v525;
    local v526;
    while true do
      if (v524 == (1898 - (1504 + 393))) then
        local v781 = 0 - 0;
        while true do
          if (v781 == (0 - 0)) then
            if (v525 and (type(v526) == "string")) then
              return v526;
            end
            return "";
          end
        end
      end
      if (v524 == 0) then
        if not v307 then
          return "";
        end
        v525, v526 = pcall(function()
          return v16.ViewModels and v16.ViewModels[v307] and v16.ViewModels[v307].Image;
        end);
        v524 = 2 - 1;
      end
    end
  end
  local function v438(v527, v528, v529)
    local v530 = 0 - 0;
    while true do
      if (v530 == (796 - (461 + 335))) then
        if (not v527 or (type(v527) ~= "table")) then
          return false;
        end
        if (v527.Type ~= v308) then
          return false;
        end
        v530 = 1 + 0;
      end
      if (v530 == (1762 - (1730 + 31))) then
        if not v529 then
          return false;
        end
        if (v308 == "Skin") then
          return v527.ItemName == v529;
        end
        v530 = 1669 - (728 + 939);
      end
      if (v530 == (6 - 4)) then
        return true;
      end
    end
  end
  local function v439()
    for v575, v576 in ipairs(v420:GetChildren()) do
      if (v576:IsA("TextButton") or v576:IsA("Frame")) then
        v576:Destroy();
      end
    end
    local v531 = v307;
    if not v531 then
      return;
    end
    local v532 = (v402.Text or ""):lower();
    local v533 = {};
    for v577, v578 in pairs(v13.Cosmetics) do
      if v438(v578, v577, v531) then
        if ((v532 == "") or v577:lower():find(v532, 1 - 0, true)) then
          v533[#v533 + 1] = v577;
        end
      end
    end
    table.sort(v533);
    for v579, v580 in ipairs(v533) do
      local v581 = 0 - 0;
      local v582;
      local v583;
      local v584;
      local v585;
      local v586;
      local v587;
      while true do
        if (v581 == (1 + 1)) then
          Instance.new("UICorner", v583).CornerRadius = UDim.new(0, 1073 - (138 + 930));
          v584 = Instance.new("UIStroke");
          v584.Color = v149[v582.Rarity] or Color3.fromRGB(55 + 5, 47 + 13, 1086 - (334 + 677));
          v584.Thickness = 1 + 0;
          v584.Transparency = 0.4 - 0;
          v581 = 1769 - (459 + 1307);
        end
        if (v581 == (1873 - (474 + 1396))) then
          v584.Parent = v583;
          v585 = v582.Image;
          if (not v585 or (v585 == "")) then
            v585 = v437();
          end
          v586 = Instance.new("ImageLabel");
          v586.Size = UDim2.new(1 - 0, -(8 + 0), 0 + 0, 171 - 111);
          v581 = 1 + 3;
        end
        if (v581 == (7 - 3)) then
          v586.Position = UDim2.new(0, 13 - 9, 0, 4);
          v586.BackgroundTransparency = 4 - 3;
          v586.Image = v585;
          v586.ScaleType = Enum.ScaleType.Fit;
          v586.ZIndex = 14;
          v581 = 596 - (562 + 29);
        end
        if (v581 == (5 + 0)) then
          v586.Parent = v583;
          v587 = Instance.new("TextLabel");
          v587.Size = UDim2.new(1421 - (1004 + 416), -(1427 - (374 + 1045)), 0 + 0, 80 - 54);
          v587.Position = UDim2.new(638 - (448 + 190), 2 + 2, 1 + 0, -(88 - 58));
          v587.BackgroundTransparency = 1 + 0;
          v581 = 6;
        end
        if (7 == v581) then
          v587.TextXAlignment = Enum.TextXAlignment.Center;
          v587.TextYAlignment = Enum.TextYAlignment.Center;
          v587.ZIndex = 10 + 4;
          v587.Parent = v583;
          v583.MouseEnter:Connect(function()
            v583.BackgroundColor3 = Color3.fromRGB(153 - 113, 130 - 88, 1542 - (1307 + 187));
            v584.Transparency = 0;
          end);
          v581 = 31 - 23;
        end
        if (0 == v581) then
          v582 = v13.Cosmetics[v580];
          v583 = Instance.new("TextButton");
          v583.Size = UDim2.new(0 - 0, 196 - 112, 0 - 0, 779 - (232 + 451));
          v583.BackgroundColor3 = Color3.fromRGB(28, 28 + 1, 31 + 3);
          v583.BorderSizePixel = 564 - (510 + 54);
          v581 = 1 - 0;
        end
        if (v581 == (44 - (13 + 23))) then
          v583.MouseLeave:Connect(function()
            local v942 = 0 - 0;
            local v943;
            while true do
              if ((0 - 0) == v942) then
                v943 = 0;
                while true do
                  if ((0 - 0) == v943) then
                    v583.BackgroundColor3 = Color3.fromRGB(1116 - (830 + 258), 102 - 73, 64 - 30);
                    v584.Transparency = 0.4 + 0;
                    break;
                  end
                end
                break;
              end
            end
          end);
          v583.MouseButton1Click:Connect(function()
            local v944 = 0 + 0;
            local v945;
            while true do
              if (v944 == (0 + 0)) then
                v945 = 1441 - (860 + 581);
                while true do
                  if (v945 == (0 - 0)) then
                    v150("Applied!");
                    v151(v531, v308, v580, false);
                    break;
                  end
                end
                break;
              end
            end
          end);
          break;
        end
        if (v581 == (5 + 1)) then
          local v843 = 0;
          while true do
            if (v843 == (0 + 0)) then
              v587.Text = v580;
              v587.TextColor3 = Color3.fromRGB(194 + 26, 97 + 123, 471 - (237 + 4));
              v843 = 2 - 1;
            end
            if (v843 == (4 - 2)) then
              v587.TextWrapped = true;
              v581 = 12 - 5;
              break;
            end
            if (v843 == 1) then
              v587.TextSize = 9 + 1;
              v587.Font = Enum.Font.Gotham;
              v843 = 2 + 0;
            end
          end
        end
        if (v581 == (3 - 2)) then
          v583.Text = "";
          v583.AutoButtonColor = false;
          v583.LayoutOrder = v579;
          v583.ZIndex = 21 - 8;
          v583.Parent = v420;
          v581 = 1343 - (391 + 950);
        end
      end
    end
  end
  local function v440()
    for v588, v589 in ipairs(v354:GetChildren()) do
      if (v589:IsA("TextButton") or v589:IsA("Frame")) then
        v589:Destroy();
      end
    end
    local v534 = (v335.Text or ""):lower();
    local v535 = {};
    local v536 = {};
    local function v537(v590)
      local v591 = 0;
      while true do
        if (v591 == (0 + 0)) then
          if ((type(v590) ~= "string") or v536[v590]) then
            return;
          end
          if (v590 == "MISSING_WEAPON") then
            return;
          end
          v591 = 1 + 0;
        end
        if (v591 == 1) then
          v536[v590] = true;
          if ((v534 == "") or v590:lower():find(v534, 1, true)) then
            v535[#v535 + (2 - 1)] = v590;
          end
          break;
        end
      end
    end
    pcall(function()
      local v592 = 1426 - (85 + 1341);
      local v593;
      while true do
        if (v592 == 0) then
          v593 = 0 - 0;
          while true do
            if (v593 == (0 - 0)) then
              if (type(v16.ItemOrder) == "table") then
                for v1062, v1063 in ipairs(v16.ItemOrder) do
                  v537(v1063);
                end
              end
              if ((#v535 == (0 + 0)) and (type(v16.Items) == "table")) then
                for v1064 in pairs(v16.Items) do
                  v537(v1064);
                end
              end
              break;
            end
          end
          break;
        end
      end
    end);
    table.sort(v535);
    for v594, v595 in ipairs(v535) do
      local v596 = 0 - 0;
      local v597;
      local v598;
      local v599;
      local v600;
      local v601;
      local v602;
      while true do
        if (v596 == (377 - (45 + 327))) then
          v602.TextXAlignment = Enum.TextXAlignment.Center;
          v602.TextYAlignment = Enum.TextYAlignment.Center;
          v602.ZIndex = 25 - 11;
          v602.Parent = v600;
          if (v595 == v307) then
            v600.BackgroundColor3 = v29;
          end
          v600.MouseEnter:Connect(function()
            if (v595 ~= v307) then
              v600.BackgroundColor3 = Color3.fromRGB(542 - (444 + 58), 38 + 4, 21 + 27);
            end
          end);
          v596 = 6;
        end
        if (v596 == (1 + 0)) then
          v600.BorderSizePixel = 0 + 0;
          v600.Text = "";
          v600.AutoButtonColor = false;
          v600.LayoutOrder = v594;
          v600.ZIndex = 37 - 24;
          v600.Parent = v354;
          v596 = 2;
        end
        if (v596 == (1738 - (64 + 1668))) then
          v600.MouseLeave:Connect(function()
            if (v595 ~= v307) then
              v600.BackgroundColor3 = Color3.fromRGB(2001 - (1227 + 746), 88 - 59, 34);
            end
          end);
          v600.MouseButton1Click:Connect(function()
            local v946 = 0 + 0;
            local v947;
            while true do
              if (v946 == (0 - 0)) then
                v947 = 494 - (415 + 79);
                while true do
                  if (v947 == (0 + 0)) then
                    v307 = v595;
                    v379.Text = v595;
                    v947 = 1 + 0;
                  end
                  if (v947 == (492 - (142 + 349))) then
                    v440();
                    v439();
                    break;
                  end
                end
                break;
              end
            end
          end);
          break;
        end
        if ((0 + 0) == v596) then
          v597 = "";
          v598, v599 = pcall(function()
            return v16.ViewModels and v16.ViewModels[v595];
          end);
          if (v598 and v599 and (type(v599.Image) == "string")) then
            v597 = v599.Image;
          end
          v600 = Instance.new("TextButton");
          v600.Size = UDim2.new(697 - (335 + 362), 131 - 35, 0 + 0, 156 - 52);
          v600.BackgroundColor3 = Color3.fromRGB(20 + 8, 78 - 49, 126 - 92);
          v596 = 2 - 1;
        end
        if ((1868 - (1710 + 154)) == v596) then
          v602.BackgroundTransparency = 319 - (200 + 118);
          v602.Text = v595;
          v602.TextColor3 = Color3.fromRGB(786 - (237 + 329), 88 + 132, 152 + 78);
          v602.TextSize = 17 - 7;
          v602.Font = Enum.Font.Gotham;
          v602.TextWrapped = true;
          v596 = 7 - 2;
        end
        if (v596 == (3 + 0)) then
          v601.ScaleType = Enum.ScaleType.Fit;
          v601.ZIndex = 14 + 0;
          v601.Parent = v600;
          v602 = Instance.new("TextLabel");
          v602.Size = UDim2.new(1 + 0, -(2 + 6), 0 - 0, 851 - (344 + 477));
          v602.Position = UDim2.new(1250 - (363 + 887), 6 - 2, 4 - 3, -(6 + 28));
          v596 = 1765 - (1188 + 573);
        end
        if ((1 + 1) == v596) then
          Instance.new("UICorner", v600).CornerRadius = UDim.new(0 - 0, 4 + 1);
          v601 = Instance.new("ImageLabel");
          v601.Size = UDim2.new(1665 - (674 + 990), -8, 0 + 0, 27 + 37);
          v601.Position = UDim2.new(0 - 0, 1059 - (507 + 548), 1529 - (508 + 1021), 4 + 0);
          v601.BackgroundTransparency = 1;
          v601.Image = v597;
          v596 = 840 - (289 + 548);
        end
      end
    end
  end
  v440();
  v436();
  for v538, v539 in ipairs({ "Skin", "Wrap", "Charm" }) do
    local v540 = 0 + 0;
    local v541;
    while true do
      if (v540 == (2 + 1)) then
        v541.MouseButton1Click:Connect(function()
          v308 = v539;
          v436();
          v439();
        end);
        v435[#v435 + (1502 - (251 + 1250))] = { ["name"] = v539, ["btn"] = v541 };
        break;
      end
      if ((2 - 1) == v540) then
        v541.Text = v539;
        v541.TextColor3 = Color3.fromRGB(124 + 56, 83 + 97, 99 + 96);
        v541.TextSize = 1043 - (809 + 223);
        v541.Font = Enum.Font.GothamMedium;
        v540 = 2 - 0;
      end
      if (v540 == (0 - 0)) then
        v541 = Instance.new("TextButton");
        v541.Size = UDim2.new(0 - 0, 1972 - (122 + 1782), 1 + 0, 0);
        v541.BackgroundColor3 = Color3.fromRGB(15 + 13, 646 - (14 + 603), 163 - (118 + 11));
        v541.BorderSizePixel = 0 + 0;
        v540 = 2 - 1;
      end
      if (v540 == 2) then
        v541.AutoButtonColor = false;
        v541.ZIndex = 13 + 0;
        v541.Parent = v390;
        Instance.new("UICorner", v541).CornerRadius = UDim.new(0 + 0, 11 - 7);
        v540 = 14 - 11;
      end
    end
  end
  v436();
  v335:GetPropertyChangedSignal("Text"):Connect(v440);
  v402:GetPropertyChangedSignal("Text"):Connect(v439);
end
do
  local v441 = v139["Settings"];
  local v442 = v145(v441, 950 - (551 + 398));
  local v443, v444 = v144(v442, "Keybind", 1 + 0);
  local v445 = Instance.new("TextButton");
  v445.Size = UDim2.new(1 + 0, 0 + 0, 0 - 0, 27 + 5);
  v445.BackgroundColor3 = Color3.fromRGB(104 - 76, 66 - 37, 12 + 22);
  v445.Text = v19.ToggleKey;
  v445.TextColor3 = v29;
  v445.TextSize = 14;
  v445.Font = Enum.Font.GothamBold;
  v445.AutoButtonColor = false;
  v445.LayoutOrder = 3 - 2;
  v445.ZIndex = 297 - (242 + 42);
  v445.Parent = v444;
  Instance.new("UICorner", v445).CornerRadius = UDim.new(0, 9 - 4);
  v445.MouseButton1Click:Connect(function()
    if v21 then
      return;
    end
    v21 = true;
    v445.Text = "Press key...";
    local v543;
    v543 = v44.InputBegan:Connect(function(v603, v604)
      if (v603.UserInputType == Enum.UserInputType.Keyboard) then
        local v795 = 0 + 0;
        while true do
          if (v795 == (91 - (40 + 49))) then
            v27();
            v543:Disconnect();
            break;
          end
          if (v795 == (0 - 0)) then
            v19.ToggleKey = v603.KeyCode.Name;
            v30 = v603.KeyCode;
            v795 = 3 - 2;
          end
          if (v795 == (491 - (99 + 391))) then
            v445.Text = v603.KeyCode.Name;
            v21 = false;
            v795 = 2 + 0;
          end
        end
      end
    end);
  end);
  local v443, v459 = v144(v442, "Accent Color", 2 + 0);
  local v460 = Instance.new("TextBox");
  v460.Size = UDim2.new(1635 - (497 + 1137), 0 - 0, 0 - 0, 32 + 0);
  v460.BackgroundColor3 = Color3.fromRGB(17 + 11, 76 - 47, 1638 - (1032 + 572));
  v460.BorderSizePixel = 417 - (203 + 214);
  v460.PlaceholderText = "RGB or Hex";
  v460.Text = tostring(v19.Accent[1818 - (568 + 1249)]) .. ", " .. tostring(v19.Accent[2 + 0]) .. ", " .. tostring(v19.Accent[3]);
  v460.TextColor3 = Color3.fromRGB(55 + 175, 552 - 322, 927 - 687);
  v460.TextSize = 1318 - (913 + 393);
  v460.Font = Enum.Font.Gotham;
  v460.ClearTextOnFocus = false;
  v460.LayoutOrder = 1404 - (1183 + 220);
  v460.ZIndex = 36 - 23;
  v460.Parent = v459;
  Instance.new("UICorner", v460).CornerRadius = UDim.new(0 - 0, 6 - 1);
  local v475 = Instance.new("UIPadding", v460);
  v475.PaddingLeft = UDim.new(0 - 0, 418 - (269 + 141));
  v147(v459, "Apply", function()
    local v544 = 527 - (187 + 340);
    local v545;
    local v546;
    local v547;
    local v548;
    while true do
      if (v544 == (0 - 0)) then
        v545 = v460.Text;
        v546, v547, v548 = v545:match("(%d+)%s*,%s*(%d+)%s*,%s*(%d+)");
        v544 = 1982 - (362 + 1619);
      end
      if (v544 == (1626 - (950 + 675))) then
        if (v546 and v547 and v548) then
          local v948 = 0 + 0;
          while true do
            if (v948 == (1180 - (216 + 963))) then
              v27();
              return;
            end
            if (v948 == 0) then
              v29 = Color3.fromRGB(tonumber(v546), tonumber(v547), tonumber(v548));
              v19.Accent = { tonumber(v546), tonumber(v547), tonumber(v548) };
              v948 = 1 + 0;
            end
          end
        end
        if ((v545:sub(1 + 0, 1602 - (635 + 966)) == "#") and (#v545 >= (6 + 1))) then
          local v949 = 42 - (5 + 37);
          local v950;
          local v951;
          local v952;
          while true do
            if (v949 == (1 + 0)) then
              v952 = nil;
              while true do
                if (v950 == (2 - 1)) then
                  if v952 then
                    local v1090 = 0 - 0;
                    local v1091;
                    while true do
                      if (v1090 == (1 + 0)) then
                        v19.Accent = { math.floor(v1091.R * (120 + 135)), math.floor(v1091.G * (529 - 274)), math.floor(v1091.B * (631 - (365 + 11))) };
                        v27();
                        break;
                      end
                      if ((0 + 0) == v1090) then
                        local v1114 = 0;
                        while true do
                          if (v1114 == (0 - 0)) then
                            v1091 = Color3.fromRGB(bit32.rshift(bit32.band(v952, 39956830 - 23245150), 12 + 4), bit32.rshift(bit32.band(v952, 65809 - (318 + 211)), 8), bit32.band(v952, 255));
                            v29 = v1091;
                            v1114 = 4 - 3;
                          end
                          if (v1114 == (1588 - (963 + 624))) then
                            v1090 = 925 - (837 + 87);
                            break;
                          end
                        end
                      end
                    end
                  end
                  break;
                end
                if (v950 == (0 + 0)) then
                  v951 = v545:gsub("#", "");
                  v952 = tonumber(v951, 862 - (518 + 328));
                  v950 = 1 + 0;
                end
              end
              break;
            end
            if (v949 == (0 - 0)) then
              v950 = 0 - 0;
              v951 = nil;
              v949 = 318 - (301 + 16);
            end
          end
        end
        break;
      end
    end
  end, 5 - 3);
  local v477 = v145(v441, 5 - 3);
  local v443, v478 = v144(v477, "Mobile", 2 - 1);
  local v479 = nil;
  local v480 = v19.MobileButton;
  v148(v478, "Mobile Menu Button", v480, function(v549)
    v19.MobileButton = v549;
    if v479 then
      v479.Visible = v549;
    end
    v27();
  end, 1 + 0);
  local v443, v481 = v144(v477, "Danger Zone", 2 + 0);
  v146(v481, "Clear Saved Config", function()
    local v551 = 0 - 0;
    local v552;
    while true do
      if (v551 == 0) then
        v552 = 0 + 0;
        while true do
          if (v552 == (1 + 2)) then
            pcall(function()
              v14.CurrentData:Replicate("CosmeticInventory");
              v14.CurrentData:Replicate("WeaponInventory");
            end);
            v150("Config cleared!");
            break;
          end
          if (v552 == (0 - 0)) then
            v20 = {};
            v19.Skins = false;
            v552 = 1 + 0;
          end
          if (v552 == (1 + 1)) then
            v19.IndividualUnlocks = { ["Skin"] = {}, ["Wrap"] = {}, ["Charm"] = {} };
            pcall(function()
              if (delfile and isfile and isfile(v18)) then
                delfile(v18);
              elseif writefile then
                writefile(v18, "{}");
              end
            end);
            v552 = 1022 - (829 + 190);
          end
          if ((3 - 2) == v552) then
            v19.Wraps = false;
            v19.Charms = false;
            v552 = 2 - 0;
          end
        end
        break;
      end
    end
  end, 1);
  local function v482()
    local v553 = 0 - 0;
    local v554;
    while true do
      if (0 == v553) then
        v554 = 260 - (197 + 63);
        while true do
          if (v554 == 2) then
            _G.ApolloFreeUnload = nil;
            pcall(function()
              if v46 then
                v46:Destroy();
              end
            end);
            v554 = 7 - 4;
          end
          if (v554 == (1 + 0)) then
            for v1032, v1033 in ipairs(v23) do
              pcall(v1033);
            end
            v23 = {};
            v554 = 1 + 1;
          end
          if (v554 == (1 + 2)) then
            pcall(function()
              if (v14.CurrentData and v14.CurrentData.Replicate) then
                local v1051 = 0 - 0;
                while true do
                  if (v1051 == (0 + 0)) then
                    v14.CurrentData:Replicate("CosmeticInventory");
                    v14.CurrentData:Replicate("WeaponInventory");
                    break;
                  end
                end
              end
            end);
            break;
          end
          if (v554 == (0 + 0)) then
            if v22 then
              return;
            end
            v22 = true;
            v554 = 1370 - (618 + 751);
          end
        end
        break;
      end
    end
  end
  _G.ApolloFreeUnload = v482;
  v146(v481, "Unload Script", v482, 615 - (520 + 93));
  local v483 = Instance.new("TextButton");
  v483.Size = UDim2.new(0 + 0, 346 - (259 + 17), 0 - 0, 32);
  v483.Position = UDim2.new(0, 1 + 15, 0, 36 + 64);
  v483.BackgroundColor3 = Color3.fromRGB(67 - 47, 21, 1531 - (396 + 1110));
  v483.Text = "MENU";
  v483.TextColor3 = v29;
  v483.TextSize = 603 - (396 + 195);
  v483.Font = Enum.Font.GothamBold;
  v483.AutoButtonColor = false;
  v483.Active = true;
  v483.Draggable = true;
  v483.Visible = v19.MobileButton;
  v483.ZIndex = 58 - 38;
  v483.Parent = v46;
  Instance.new("UICorner", v483).CornerRadius = UDim.new(0 + 0, 1767 - (440 + 1321));
  v479 = v483;
  v483.MouseButton1Click:Connect(function()
    local v555 = 1829 - (1059 + 770);
    while true do
      if (v555 == (0 - 0)) then
        v59.Visible = not v59.Visible;
        v52.Visible = v59.Visible;
        break;
      end
    end
  end);
end
for v499, v500 in ipairs(v140) do
  if (v500.name == "Home") then
    local v605 = 545 - (424 + 121);
    while true do
      if (v605 == (1 + 1)) then
        v141 = "Home";
        break;
      end
      if (v605 == (976 - (230 + 746))) then
        v500.data.active = true;
        v500.btn.TextColor3 = v29;
        v605 = 1348 - (641 + 706);
      end
      if (v605 == (1 + 0)) then
        v500.underline.Visible = true;
        v139["Home"].Visible = true;
        v605 = 442 - (249 + 191);
      end
    end
  end
end
v44.InputBegan:Connect(function(v501, v502)
  local v503 = 48 - (39 + 9);
  while true do
    if (v503 == (266 - (38 + 228))) then
      if v502 then
        return;
      end
      if v22 then
        return;
      end
      v503 = 4 - 3;
    end
    if (v503 == (1 + 0)) then
      if v21 then
        return;
      end
      if (v501.KeyCode == v30) then
        local v886 = 0 - 0;
        while true do
          if (v886 == (1862 - (354 + 1508))) then
            v59.Visible = not v59.Visible;
            v52.Visible = v59.Visible;
            break;
          end
        end
      end
      break;
    end
  end
end);
pcall(function()
  if (v14.CurrentData and v14.CurrentData.Replicate) then
    v14.CurrentData:Replicate("WeaponInventory");
    v14.CurrentData:Replicate("CosmeticInventory");
  end
end);
print("Apollo Made by abyss");
