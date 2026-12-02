local stringChar = string.char;
local stringByte = string.byte;
local stringSub = string.sub;
local bitLibrary = bit32 or bit;
local bitXor = (bitLibrary and bitLibrary.bxor) or function(leftValue, rightValue)
  leftValue, rightValue = leftValue % 4294967296, rightValue % 4294967296;
  local result, bitMultiplier = 0, 1;
  while (leftValue > 0) or (rightValue > 0) do
    local leftBit, rightBit = leftValue % 2, rightValue % 2;
    if (leftBit ~= rightBit) then
      result = result + bitMultiplier;
    end
    leftValue, rightValue, bitMultiplier = (leftValue - leftBit) / 2, (rightValue - rightBit) / 2, bitMultiplier * 2;
  end
  return result;
end;
local tableConcat = table.concat;
local tableInsert = table.insert;
local function decodeString(encodedText, keyText)
  local decodedCharacters = {};
  for characterIndex = 1, #encodedText do
    tableInsert(decodedCharacters, stringChar(bitXor(stringByte(stringSub(encodedText, characterIndex, characterIndex + 1)), stringByte(stringSub(keyText, 1 + (characterIndex % #keyText), 1 + (characterIndex % #keyText) + 1))) % 256));
  end
  return tableConcat(decodedCharacters);
end
if not game:IsLoaded() then
  game.Loaded:Wait();
end
local players = game:GetService("Players");
repeat
  task.wait(0.1 - 0);
until players.LocalPlayer ~= nil;
do
  local blockedPlaceLookup = { [19525351292 - 1899991330] = true };
  if blockedPlaceLookup[game.PlaceId] then
    task.spawn(function()
      pcall(function()
        local antiCheatState = 118 - (88 + 30);
        local blockedScriptNames;
        local descendantCallback;
        while true do
          if (antiCheatState == (772 - (720 + 51))) then
            function descendantCallback(descendantScript)
              pcall(function()
                if (descendantScript:IsA("LocalScript") or descendantScript:IsA("ModuleScript")) then
                  local scriptLoopState = 0;
                  local normalizedScriptName;
                  while true do
                    if (scriptLoopState == (0 - 0)) then
                      normalizedScriptName = descendantScript.Name:lower():gsub("[%s_%-]", "");
                      if blockedScriptNames[normalizedScriptName] then
                        pcall(function()
                          descendantScript.Disabled = true;
                        end);
                        pcall(function()
                          if hookscript then
                            hookscript(descendantScript, function()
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
            game.DescendantAdded:Connect(descendantCallback);
            break;
          end
          if (antiCheatState == (1776 - (421 + 1355))) then
            blockedScriptNames = { ["anticheat"] = true, ["anti-cheat"] = true, ["anticheatclient"] = true, ["detection"] = true, ["moderation"] = true, ["securitycontroller"] = true, ["integritycheck"] = true, ["clientvalidator"] = true, ["playervalidation"] = true, ["checksumvalidator"] = true, ["acmodule"] = true, ["anomalydetector"] = true, ["camerasecurity"] = true };
            descendantCallback = nil;
            antiCheatState = 1 - 0;
          end
        end
      end);
      pcall(function()
        local networkLoopState = 0 + 0;
        local networkClient;
        local blockedNetworkNames;
        while true do
          if ((1083 - (286 + 797)) == networkLoopState) then
            networkClient = game:GetService("NetworkClient");
            if not networkClient then
              return;
            end
            networkLoopState = 2 - 1;
          end
          if (networkLoopState == (1 + 0)) then
            blockedNetworkNames = { ["anticheat"] = true, ["anticheatclient"] = true, ["detection"] = true, ["securitycontroller"] = true, ["integritycheck"] = true, ["clientvalidator"] = true, ["playervalidation"] = true, ["checksumvalidator"] = true, ["acmodule"] = true };
            networkClient.ChildAdded:Connect(function(networkChild)
              pcall(function()
                local networkChildLoopState = 0;
                local normalizedNetworkName;
                while true do
                  if (networkChildLoopState == (0 - 0)) then
                    normalizedNetworkName = networkChild.Name:lower():gsub("[%s_%-]", "");
                    if blockedNetworkNames[normalizedNetworkName] then
                      networkChild:Destroy();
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
        if not players.LocalPlayer:FindFirstChild("ClientAlert") then
          local clientAlert = Instance.new("RemoteEvent");
          clientAlert.Name = "ClientAlert";
          clientAlert.Parent = players.LocalPlayer;
        end
      end);
    end);
  end
end
local players = game:GetService("Players");
local tweenService = game:GetService("TweenService");
local replicatedStorage = game:GetService("ReplicatedStorage");
local httpService = game:GetService("HttpService");
local localPlayer = players.LocalPlayer;
local cosmeticLibrary = require(replicatedStorage.Modules.CosmeticLibrary);
local playerDataController = require(localPlayer.PlayerScripts.Controllers.PlayerDataController);
local replicatedClass = require(replicatedStorage.Modules.ReplicatedClass);
local itemLibrary = require(replicatedStorage.Modules.ItemLibrary);
local enumLibrary;
pcall(function()
  enumLibrary = require(replicatedStorage.Modules.EnumLibrary);
end);
local configFileName = "apollo_free_config.json";
local config = { ["Skins"] = false, ["Wraps"] = false, ["Charms"] = false, ["MobileButton"] = true, ["IndividualUnlocks"] = { ["Skin"] = {}, ["Wrap"] = {}, ["Charm"] = {} }, ["ToggleKey"] = "RightShift", ["Accent"] = { 614 - (397 + 42), 940 - (24 + 776), 738 - (397 + 86) } };
local equippedCosmetics = {};
local isMenuOpen = false;
local isBusy = false;
local cleanupCallbacks = {};
local function registerCleanup(cleanupCallback)
  local cleanupLoopState = 876 - (423 + 453);
  local cleanupSubState;
  while true do
    if ((785 - (222 + 563)) == cleanupLoopState) then
      cleanupSubState = 0;
      while true do
        if (cleanupSubState == 0) then
          table.insert(cleanupCallbacks, cleanupCallback);
          return cleanupCallback;
        end
      end
      break;
    end
  end
end
local function getKeyCode(keyName)
  for keyIndex, keyCode in ipairs(Enum.KeyCode:GetEnumItems()) do
    if (keyCode.Name == keyName) then
      return keyCode;
    end
  end
  return Enum.KeyCode.RightShift;
end
local function serializeEquippedCosmetics()
  local serializedCosmetics = {};
  for weaponName, weaponCosmetics in pairs(equippedCosmetics) do
    local serializeLoopState = 0 - 0;
    while true do
      if ((0 + 0) == serializeLoopState) then
        serializedCosmetics[weaponName] = {};
        for cosmeticSlot, cosmeticData in pairs(weaponCosmetics) do
          if (cosmeticData and cosmeticData.Name) then
            serializedCosmetics[weaponName][cosmeticSlot] = { ["Name"] = cosmeticData.Name, ["Type"] = cosmeticData.Type, ["Seed"] = cosmeticData.Seed, ["Inverted"] = cosmeticData.Inverted, ["OnlyUseFavorites"] = cosmeticData.OnlyUseFavorites };
          end
        end
        break;
      end
    end
  end
  return serializedCosmetics;
end
local function saveConfig()
  local saveLoopState = 0 + 0;
  while true do
    if (saveLoopState == (190 - (23 + 167))) then
      if not writefile then
        return;
      end
      pcall(function()
        writefile(configFileName, httpService:JSONEncode({ ["Skins"] = config.Skins, ["Wraps"] = config.Wraps, ["Charms"] = config.Charms, ["MobileButton"] = config.MobileButton, ["IndividualUnlocks"] = config.IndividualUnlocks, ["ToggleKey"] = config.ToggleKey, ["Accent"] = config.Accent, ["Equipped"] = serializeEquippedCosmetics() }));
      end);
      break;
    end
  end
end
local function loadConfig()
  if (not readfile or not isfile) then
    return;
  end
  pcall(function()
    if not isfile(configFileName) then
      return;
    end
    local savedConfigJson = readfile(configFileName);
    if (not savedConfigJson or (savedConfigJson == "")) then
      return;
    end
    local decodedConfig = httpService:JSONDecode(savedConfigJson);
    if (type(decodedConfig) ~= "table") then
      return;
    end
    if (decodedConfig.Skins ~= nil) then
      config.Skins = decodedConfig.Skins;
    end
    if (decodedConfig.Wraps ~= nil) then
      config.Wraps = decodedConfig.Wraps;
    end
    if (decodedConfig.Charms ~= nil) then
      config.Charms = decodedConfig.Charms;
    end
    if (decodedConfig.MobileButton ~= nil) then
      config.MobileButton = decodedConfig.MobileButton;
    end
    if (type(decodedConfig.IndividualUnlocks) == "table") then
      for unlockCategory, categoryUnlocks in pairs(decodedConfig.IndividualUnlocks) do
        if ((type(categoryUnlocks) == "table") and config.IndividualUnlocks[unlockCategory]) then
          for unlockName, unlockValue in pairs(categoryUnlocks) do
            config.IndividualUnlocks[unlockCategory][unlockName] = unlockValue;
          end
        end
      end
    end
    if decodedConfig.ToggleKey then
      config.ToggleKey = decodedConfig.ToggleKey;
    end
    if ((type(decodedConfig.Accent) == "table") and (#decodedConfig.Accent == (1193 - (50 + 1140)))) then
      config.Accent = decodedConfig.Accent;
    end
    if (type(decodedConfig.Equipped) == "table") then
      for equippedWeaponName, equippedWeaponCosmetics in pairs(decodedConfig.Equipped) do
        local loadEquipmentLoopState = 1798 - (690 + 1108);
        while true do
          if (loadEquipmentLoopState == (0 + 0)) then
            equippedCosmetics[equippedWeaponName] = {};
            for cosmeticSlot, savedCosmetic in pairs(equippedWeaponCosmetics) do
              local loadedCosmeticLoopState = 0;
              local cosmeticDefinition;
              while true do
                if (loadedCosmeticLoopState == (0 + 0)) then
                  cosmeticDefinition = cosmeticLibrary.Cosmetics[savedCosmetic.Name];
                  if cosmeticDefinition then
                    local loadCosmeticState = 0 + 0;
                    local loadedCosmetic;
                    while true do
                      if (loadCosmeticState == 0) then
                        loadedCosmetic = {};
                        for cosmeticProperty, cosmeticPropertyValue in pairs(cosmeticDefinition) do
                          loadedCosmetic[cosmeticProperty] = cosmeticPropertyValue;
                        end
                        loadCosmeticState = 1;
                      end
                      if (loadCosmeticState == (1 + 0)) then
                        loadedCosmetic.Name = savedCosmetic.Name;
                        loadedCosmetic.Type = savedCosmetic.Type or cosmeticSlot;
                        loadCosmeticState = 598 - (157 + 439);
                      end
                      if ((850 - (40 + 808)) == loadCosmeticState) then
                        loadedCosmetic.Seed = savedCosmetic.Seed or math.random(1 + 0, 3824006 - 2824006);
                        equippedCosmetics[equippedWeaponName][cosmeticSlot] = loadedCosmetic;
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
loadConfig();
local accentColor = Color3.fromRGB(config.Accent[1 + 0], config.Accent[2 + 0], config.Accent[2 + 1]);
local toggleKeyCode = getKeyCode(config.ToggleKey);
local function getCosmeticCategory(cosmeticTypeName)
  local categoryLoopState = 0;
  while true do
    if (categoryLoopState == (571 - (47 + 524))) then
      if (cosmeticTypeName == "Skin") then
        return "Skins";
      elseif ((cosmeticTypeName == "Wrap") or (cosmeticTypeName == "Wrapping")) then
        return "Wraps";
      elseif (cosmeticTypeName == "Charm") then
        return "Charms";
      end
      return nil;
    end
  end
end
local function isCosmeticUnlocked(cosmeticName)
  local unlockLoopState = 0 + 0;
  local cosmeticDefinition;
  local cosmeticCategory;
  while true do
    if (unlockLoopState == (0 - 0)) then
      cosmeticDefinition = cosmeticLibrary.Cosmetics[cosmeticName];
      if not cosmeticDefinition then
        return false;
      end
      unlockLoopState = 2 - 1;
    end
    if (unlockLoopState == (920 - (782 + 136))) then
      for unlockCategory, categoryUnlocks in pairs(config.IndividualUnlocks) do
        if categoryUnlocks[cosmeticName] then
          return true;
        end
      end
      return false;
    end
    if (unlockLoopState == (1 - 0)) then
      cosmeticCategory = getCosmeticCategory(cosmeticDefinition.Type);
      if (cosmeticCategory and config[cosmeticCategory]) then
        return true;
      end
      unlockLoopState = 1173 - (1026 + 145);
    end
  end
end
for cosmeticMethodIndex, cosmeticMethodName in ipairs({ "OwnsCosmetic", "OwnsCosmeticNormally", "OwnsCosmeticUniversally", "OwnsCosmeticForWeapon", "OwnsCosmeticForSomething" }) do
  local originalCosmeticCheck = cosmeticLibrary[cosmeticMethodName];
  if originalCosmeticCheck then
    cosmeticLibrary[cosmeticMethodName] = function(cosmeticCheckTarget, ...)
      for argumentIndex, argumentValue in ipairs({ ... }) do
        if ((type(argumentValue) == "string") and cosmeticLibrary.Cosmetics[argumentValue]) then
          if argumentValue:find("MISSING_") then
            break;
          end
          if isCosmeticUnlocked(argumentValue) then
            return true;
          end
          break;
        end
      end
      return originalCosmeticCheck(cosmeticCheckTarget, ...);
    end;
  end
end
local originalGetData = playerDataController.Get;
playerDataController.Get = function(playerDataTarget, dataKey)
  local dataLoopState = 0;
  local playerData;
  while true do
    if (dataLoopState == (2 - 1)) then
      return playerData;
    end
    if (dataLoopState == (0 + 0)) then
      playerData = originalGetData(playerDataTarget, dataKey);
      if (dataKey == "CosmeticInventory") then
        local inventoryLoopState = 0 - 0;
        local inventoryCopy;
        while true do
          if (inventoryLoopState == (0 + 0)) then
            inventoryCopy = {};
            if playerData then
              for inventoryKey, inventoryValue in pairs(playerData) do
                inventoryCopy[inventoryKey] = inventoryValue;
              end
            end
            inventoryLoopState = 480 - (341 + 138);
          end
          if (inventoryLoopState == (1 + 0)) then
            return setmetatable(inventoryCopy, {
              ["__index"] = function(inventoryTable, inventoryKey)
                local inventoryLookupLoopState = 0 - 0;
                while true do
                  if (inventoryLookupLoopState == (326 - (89 + 237))) then
                    if ((type(inventoryKey) == "string") and isCosmeticUnlocked(inventoryKey)) then
                      return true;
                    end
                    if playerData then
                      return playerData[inventoryKey];
                    end
                    inventoryLookupLoopState = 3 - 2;
                  end
                  if (inventoryLookupLoopState == 1) then
                    return nil;
                  end
                end
              end,
            });
          end
        end
      end
      dataLoopState = 1 - 0;
    end
  end
end;
registerCleanup(function()
  playerDataController.Get = originalGetData;
end);
local originalGetWeaponData = playerDataController.GetWeaponData;
if originalGetWeaponData then
  local weaponDataLoopState = 881 - (581 + 300);
  while true do
    if (weaponDataLoopState == (0 - 0)) then
      playerDataController.GetWeaponData = function(weaponDataTarget, weaponName)
        local weaponData = originalGetWeaponData(weaponDataTarget, weaponName);
        if not weaponData then
          return nil;
        end
        local modifiedWeaponData = {};
        for weaponProperty, weaponPropertyValue in pairs(weaponData) do
          modifiedWeaponData[weaponProperty] = weaponPropertyValue;
        end
        modifiedWeaponData.Name = weaponName;
        local equippedWeaponCosmetics = equippedCosmetics[weaponName];
        if equippedWeaponCosmetics then
          for cosmeticSlot, cosmeticData in pairs(equippedWeaponCosmetics) do
            local weaponDataUpdateLoopState = 1220 - (855 + 365);
            while true do
              if (weaponDataUpdateLoopState == (0 - 0)) then
                modifiedWeaponData[cosmeticSlot] = cosmeticData;
                if replicatedClass then
                  local weaponEnumLoopState = 0 + 0;
                  local enumLookupSucceeded;
                  local enumValue;
                  while true do
                    if (weaponEnumLoopState == (1235 - (1030 + 205))) then
                      enumLookupSucceeded, enumValue = pcall(function()
                        return replicatedClass:ToEnum(cosmeticSlot);
                      end);
                      if (enumLookupSucceeded and enumValue) then
                        modifiedWeaponData[enumValue] = cosmeticData;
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
        return modifiedWeaponData;
      end;
      registerCleanup(function()
        playerDataController.GetWeaponData = originalGetWeaponData;
      end);
      break;
    end
  end
end
local networkFolder = replicatedStorage:FindFirstChild("Remotes");
local remoteFolder = networkFolder and networkFolder:FindFirstChild("Data");
local cosmeticRemote = remoteFolder and remoteFolder:FindFirstChild("EquipCosmetic");
if cosmeticRemote then
  local gameMetatable = getrawmetatable(game);
  local originalNamecall = gameMetatable.__namecall;
  setreadonly(gameMetatable, false);
  gameMetatable.__namecall = function(namecallTarget, ...)
    local namecallLoopState = 0 + 0;
    while true do
      if (namecallLoopState == (0 + 0)) then
        if ((namecallTarget == cosmeticRemote) and (getnamecallmethod() == "FireServer")) then
          local namecallArguments = { ... };
          local weaponName, cosmeticSlot, cosmeticName, cosmeticOptions = namecallArguments[2 - 1], namecallArguments[576 - (489 + 85)], namecallArguments[6 - 3], namecallArguments[4] or {};
          local cosmeticDefinition = cosmeticLibrary.Cosmetics[cosmeticName];
          if cosmeticDefinition then
            local cosmeticEquipLoopState = 0 - 0;
            local equippedCosmetic;
            while true do
              if (cosmeticEquipLoopState == (7 - 3)) then
                saveConfig();
                break;
              end
              if (cosmeticEquipLoopState == (0 + 0)) then
                local cosmeticCopyLoopState = 0 - 0;
                while true do
                  if (cosmeticCopyLoopState == 1) then
                    cosmeticEquipLoopState = 1 + 0;
                    break;
                  end
                  if (cosmeticCopyLoopState == (69 - (10 + 59))) then
                    equippedCosmetic = {};
                    for cosmeticProperty, cosmeticPropertyValue in pairs(cosmeticDefinition) do
                      equippedCosmetic[cosmeticProperty] = cosmeticPropertyValue;
                    end
                    cosmeticCopyLoopState = 1 + 0;
                  end
                end
              end
              if (cosmeticEquipLoopState == (14 - 11)) then
                equippedCosmetics[weaponName] = equippedCosmetics[weaponName] or {};
                if ((cosmeticName == "None") or (cosmeticName == "")) then
                  local cosmeticRemoveLoopState = 0 + 0;
                  while true do
                    if (cosmeticRemoveLoopState == (1163 - (671 + 492))) then
                      equippedCosmetics[weaponName][cosmeticSlot] = nil;
                      if not next(equippedCosmetics[weaponName]) then
                        equippedCosmetics[weaponName] = nil;
                      end
                      break;
                    end
                  end
                else
                  equippedCosmetics[weaponName][cosmeticSlot] = equippedCosmetic;
                end
                cosmeticEquipLoopState = 4 + 0;
              end
              if (cosmeticEquipLoopState == (1216 - (369 + 846))) then
                equippedCosmetic.Name = cosmeticName;
                equippedCosmetic.Type = equippedCosmetic.Type or cosmeticSlot;
                cosmeticEquipLoopState = 1 + 1;
              end
              if (cosmeticEquipLoopState == (2 + 0)) then
                equippedCosmetic.Seed = equippedCosmetic.Seed or math.random(1 - 0, 368047 + 631953);
                if enumLibrary then
                  pcall(function()
                    local cosmeticEnumLoopState = 0 - 0;
                    local cosmeticEnum;
                    while true do
                      if (cosmeticEnumLoopState == (1945 - (1036 + 909))) then
                        cosmeticEnum = enumLibrary:ToEnum(cosmeticName);
                        if cosmeticEnum then
                          local cosmeticEnumAssignLoopState = 0 + 0;
                          while true do
                            if (cosmeticEnumAssignLoopState == (0 + 0)) then
                              equippedCosmetic.Enum = cosmeticEnum;
                              equippedCosmetic.ObjectID = cosmeticEnum;
                              break;
                            end
                          end
                        end
                        break;
                      end
                    end
                  end);
                end
                cosmeticEquipLoopState = 4 - 1;
              end
            end
          end
          return;
        end
        return originalNamecall(namecallTarget, ...);
      end
    end
  end;
  setreadonly(gameMetatable, true);
  registerCleanup(function()
    pcall(function()
      setreadonly(gameMetatable, false);
      gameMetatable.__namecall = originalNamecall;
      setreadonly(gameMetatable, true);
    end);
  end);
end
local clientItem = require(localPlayer.PlayerScripts.Modules.ClientReplicatedClasses.ClientFighter.ClientItem);
local originalGetViewModelDetails = clientItem.GetViewModelDetails;
if originalGetViewModelDetails then
  clientItem.GetViewModelDetails = function(itemInstance, ...)
    local viewModelLoopState = 0 - 0;
    local viewModelDetails;
    local viewModelOwner;
    local viewModelName;
    while true do
      if (viewModelLoopState == (205 - (11 + 192))) then
        viewModelName = viewModelDetails.ViewModelName or itemInstance.Name;
        if (viewModelName and equippedCosmetics[viewModelName] and equippedCosmetics[viewModelName].Skin) then
          local equippedSkinName = equippedCosmetics[viewModelName].Skin.Name;
          local modifiedViewModelDetails = {};
          for viewModelProperty, viewModelPropertyValue in pairs(viewModelDetails) do
            modifiedViewModelDetails[viewModelProperty] = viewModelPropertyValue;
          end
          modifiedViewModelDetails.ViewModelName = equippedSkinName;
          return modifiedViewModelDetails;
        end
        viewModelLoopState = 2 + 1;
      end
      if (viewModelLoopState == (175 - (135 + 40))) then
        local viewModelDetailsLoopState = 0;
        while true do
          if (viewModelDetailsLoopState == (3 - 2)) then
            viewModelLoopState = 2 - 1;
            break;
          end
          if (viewModelDetailsLoopState == (0 - 0)) then
            viewModelDetails = originalGetViewModelDetails(itemInstance, ...);
            if (type(viewModelDetails) ~= "table") then
              return viewModelDetails;
            end
            viewModelDetailsLoopState = 1 + 0;
          end
        end
      end
      if ((6 - 3) == viewModelLoopState) then
        return viewModelDetails;
      end
      if (viewModelLoopState == (1 - 0)) then
        viewModelOwner = itemInstance.ClientFighter and itemInstance.ClientFighter.Player;
        if (viewModelOwner ~= localPlayer) then
          return viewModelDetails;
        end
        viewModelLoopState = 178 - (50 + 126);
      end
    end
  end;
  registerCleanup(function()
    clientItem.GetViewModelDetails = originalGetViewModelDetails;
  end);
end
local originalCreateViewModel = clientItem._CreateViewModel;
clientItem._CreateViewModel = function(fighter, viewModelOverrides)
  local fighterOwner = fighter.ClientFighter and fighter.ClientFighter.Player;
  local fighterName = fighter.Name;
  local equippedFighterCosmetics = nil;
  if ((fighterOwner == localPlayer) and equippedCosmetics[fighterName]) then
    equippedFighterCosmetics = equippedCosmetics[fighterName];
  end
  if (equippedFighterCosmetics and (type(viewModelOverrides) == "table")) then
    pcall(function()
      local viewModelEnumLoopState = 0 - 0;
      local fighterDataEnum;
      while true do
        if (viewModelEnumLoopState == (0 + 0)) then
          fighterDataEnum = fighter:ToEnum("Data");
          if (fighterDataEnum and viewModelOverrides[fighterDataEnum]) then
            local viewModelDataLoopState = 1413 - (1233 + 180);
            local fighterDataTable;
            while true do
              if (viewModelDataLoopState == (1550 - (647 + 902))) then
                if equippedFighterCosmetics.Skin then
                  local fighterNameEnum = fighter:ToEnum("Name");
                  if fighterNameEnum then
                    fighterDataTable[fighterNameEnum] = equippedFighterCosmetics.Skin.Name;
                  end
                end
                break;
              end
              if (viewModelDataLoopState == 0) then
                fighterDataTable = viewModelOverrides[fighterDataEnum];
                for cosmeticCategory, cosmeticData in pairs(equippedFighterCosmetics) do
                  local cosmeticCategoryEnum = fighter:ToEnum(cosmeticCategory);
                  if cosmeticCategoryEnum then
                    fighterDataTable[cosmeticCategoryEnum] = cosmeticData;
                  end
                end
                viewModelDataLoopState = 970 - (522 + 447);
              end
            end
          end
          break;
        end
      end
    end);
  end
  local originalFighterName, originalFighterSkin, originalFighterWrap, originalFighterCharm;
  if (equippedFighterCosmetics and (type(fighter.Data) == "table")) then
    pcall(function()
      local fighterRestoreLoopState = 1421 - (107 + 1314);
      while true do
        if (fighterRestoreLoopState == (1 + 1)) then
          if equippedFighterCosmetics.Skin then
            fighter.Data.Name = equippedFighterCosmetics.Skin.Name;
            fighter.Data.Skin = equippedFighterCosmetics.Skin;
          end
          if equippedFighterCosmetics.Wrap then
            fighter.Data.Wrap = equippedFighterCosmetics.Wrap;
          end
          fighterRestoreLoopState = 3;
        end
        if (fighterRestoreLoopState == (0 - 0)) then
          originalFighterName = fighter.Data.Name;
          originalFighterSkin = fighter.Data.Skin;
          fighterRestoreLoopState = 1 + 0;
        end
        if (fighterRestoreLoopState == (5 - 2)) then
          if equippedFighterCosmetics.Charm then
            fighter.Data.Charm = equippedFighterCosmetics.Charm;
          end
          break;
        end
        if (fighterRestoreLoopState == (3 - 2)) then
          originalFighterWrap = fighter.Data.Wrap;
          originalFighterCharm = fighter.Data.Charm;
          fighterRestoreLoopState = 1912 - (716 + 1194);
        end
      end
    end);
  end
  local createdViewModel = originalCreateViewModel(fighter, viewModelOverrides);
  if ((type(fighter.Data) == "table") and (originalFighterName ~= nil)) then
    pcall(function()
      local viewModelRestoreLoopState = 0 + 0;
      local viewModelRestoreSubState;
      while true do
        if (viewModelRestoreLoopState == (0 + 0)) then
          viewModelRestoreSubState = 503 - (74 + 429);
          while true do
            if (viewModelRestoreSubState == (1 - 0)) then
              fighter.Data.Wrap = originalFighterWrap;
              fighter.Data.Charm = originalFighterCharm;
              break;
            end
            if (viewModelRestoreSubState == (0 + 0)) then
              fighter.Data.Name = originalFighterName;
              fighter.Data.Skin = originalFighterSkin;
              viewModelRestoreSubState = 1;
            end
          end
          break;
        end
      end
    end);
  end
  return createdViewModel;
end;
registerCleanup(function()
  clientItem._CreateViewModel = originalCreateViewModel;
end);
local originalGetViewModelImage = itemLibrary.GetViewModelImageFromWeaponData;
if originalGetViewModelImage then
  itemLibrary.GetViewModelImageFromWeaponData = function(imageSelf, weaponData, imageSizeOption)
    local weaponImageLoopState = 0 - 0;
    local weaponName;
    local weaponSkin;
    while true do
      if (weaponImageLoopState == (0 - 0)) then
        if not weaponData then
          return originalGetViewModelImage(imageSelf, weaponData, imageSizeOption);
        end
        weaponName = weaponData.Name;
        weaponImageLoopState = 1 + 0;
      end
      if (weaponImageLoopState == (5 - 3)) then
        if weaponSkin then
          local weaponViewModelLoopState = 0 - 0;
          local weaponViewModel;
          while true do
            if ((0 - 0) == weaponViewModelLoopState) then
              weaponViewModel = imageSelf.ViewModels and imageSelf.ViewModels[weaponSkin.Name];
              if weaponViewModel then
                return weaponViewModel[(imageSizeOption and "ImageHighResolution") or "Image"] or weaponViewModel.Image;
              end
              break;
            end
          end
        end
        return originalGetViewModelImage(imageSelf, weaponData, imageSizeOption);
      end
      if (weaponImageLoopState == (434 - (279 + 154))) then
        weaponSkin = weaponData.Skin;
        if (not weaponSkin and equippedCosmetics[weaponName] and equippedCosmetics[weaponName].Skin) then
          weaponSkin = equippedCosmetics[weaponName].Skin;
        end
        weaponImageLoopState = 780 - (454 + 324);
      end
    end
  end;
  registerCleanup(function()
    itemLibrary.GetViewModelImageFromWeaponData = originalGetViewModelImage;
  end);
end
local guiService = game:GetService("UserInputService");
local coreGui = game:GetService("CoreGui");
local screenGui = Instance.new("ScreenGui");
screenGui.Name = "ApolloFree";
screenGui.ResetOnSpawn = false;
screenGui.IgnoreGuiInset = true;
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
if (syn and syn.protect_gui) then
  local guiProtectionLoopState = 0 + 0;
  while true do
    if (guiProtectionLoopState == 0) then
      syn.protect_gui(screenGui);
      screenGui.Parent = coreGui;
      break;
    end
  end
elseif gethui then
  screenGui.Parent = gethui();
else
  screenGui.Parent = coreGui;
end
local backgroundOverlay = Instance.new("Frame");
backgroundOverlay.Size = UDim2.new(1 + 0, 555 - (443 + 112), 1480 - (888 + 591), 17 - (12 + 5));
backgroundOverlay.BackgroundColor3 = Color3.fromRGB(0 + 0, 0 - 0, 0 + 0);
backgroundOverlay.BackgroundTransparency = 1093.55 - (277 + 816);
backgroundOverlay.BorderSizePixel = 0 - 0;
backgroundOverlay.ZIndex = 1184 - (1058 + 125);
backgroundOverlay.Parent = screenGui;
local mainWindow = Instance.new("Frame");
mainWindow.Size = UDim2.new(0 - 0, 2398 - (136 + 1542), 0 + 0, 477 + 3);
mainWindow.Position = UDim2.new(975.5 - (815 + 160), -(261 + 99), 0.5 - 0, -(569 - 329));
mainWindow.BackgroundColor3 = Color3.fromRGB(4 + 10, 43 - 28, 32 - 14);
mainWindow.BorderSizePixel = 1898 - (41 + 1857);
mainWindow.Active = true;
mainWindow.Draggable = true;
mainWindow.ClipsDescendants = true;
mainWindow.ZIndex = 1102 - (770 + 322);
mainWindow.Parent = screenGui;
Instance.new("UICorner", mainWindow).CornerRadius = UDim.new(1893 - (1222 + 671), 25 - 15);
local titleBar = Instance.new("Frame");
titleBar.Size = UDim2.new(1 - 0, 1182 - (229 + 953), 1774 - (1111 + 663), 1623 - (874 + 705));
titleBar.BackgroundColor3 = Color3.fromRGB(14, 40 - 25, 3 + 15);
titleBar.BorderSizePixel = 0 + 0;
titleBar.ZIndex = 22 - 11;
titleBar.Parent = mainWindow;
local titleAccentLine = Instance.new("Frame");
titleAccentLine.Size = UDim2.new(1 - 0, 0 + 0, 679 - (642 + 37), 1 + 0);
titleAccentLine.Position = UDim2.new(0 + 0, 0 - 0, 455 - (233 + 221), -1);
titleAccentLine.BackgroundColor3 = Color3.fromRGB(38 - 10, 11 + 19, 83 - 47);
titleAccentLine.BorderSizePixel = 0 + 0;
titleAccentLine.ZIndex = 1553 - (718 + 823);
titleAccentLine.Parent = titleBar;
local titleLabel = Instance.new("TextLabel");
titleLabel.Size = UDim2.new(0 + 0, 1065 - (266 + 539), 2 - 1, 0);
titleLabel.Position = UDim2.new(0 + 0, 12 + 6, 0 - 0, 1225 - (636 + 589));
titleLabel.BackgroundTransparency = 2 - 1;
titleLabel.Text = "Apollo Free  ·  v1.8.8";
titleLabel.TextColor3 = Color3.fromRGB(484 - 249, 915 - 680, 191 + 49);
titleLabel.TextSize = 6 + 9;
titleLabel.Font = Enum.Font.GothamBold;
titleLabel.TextXAlignment = Enum.TextXAlignment.Left;
titleLabel.ZIndex = 12;
titleLabel.Parent = titleBar;
local tabBar = Instance.new("Frame");
tabBar.Size = UDim2.new(0, 1820 - (1199 + 121), 1016 - (657 + 358), 0);
tabBar.Position = UDim2.new(0 - 0, 439 - 179, 0 - 0, 1187 - (1151 + 36));
tabBar.BackgroundTransparency = 1;
tabBar.ZIndex = 12 + 0;
tabBar.Parent = titleBar;
local tabLayout = Instance.new("UIListLayout");
tabLayout.FillDirection = Enum.FillDirection.Horizontal;
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder;
tabLayout.Padding = UDim.new(0 + 0, 17 - 11);
tabLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
tabLayout.Parent = tabBar;
local closeButton = Instance.new("TextButton");
closeButton.Size = UDim2.new(1832 - (1552 + 280), 862 - (64 + 770), 0 + 0, 63 - 35);
closeButton.Position = UDim2.new(1 + 0, -38, 0.5 + 0, -(20 - 6));
closeButton.BackgroundColor3 = Color3.fromRGB(18 + 6, 1269 - (157 + 1086), 63 - 31);
closeButton.Text = "×";
closeButton.TextColor3 = Color3.fromRGB(875 - 675, 2169 - (1618 + 351), 322 - 112);
closeButton.TextSize = 21 - 5;
closeButton.Font = Enum.Font.GothamBold;
closeButton.AutoButtonColor = false;
closeButton.ZIndex = 831 - (599 + 220);
closeButton.Parent = titleBar;
Instance.new("UICorner", closeButton).CornerRadius = UDim.new(0 - 0, 1937 - (1813 + 118));
closeButton.MouseButton1Click:Connect(function()
  mainWindow.Visible = false;
  backgroundOverlay.Visible = false;
end);
local contentScroll = Instance.new("ScrollingFrame");
contentScroll.Size = UDim2.new(1, -(116 - 80), 1034 - (912 + 121), -(56 + 20));
contentScroll.Position = UDim2.new(1217 - (841 + 376), 24 - 6, 0 + 0, 158 - 100);
contentScroll.BackgroundTransparency = 860 - (464 + 395);
contentScroll.BorderSizePixel = 0 + 0;
contentScroll.ScrollBarThickness = 10 - 6;
contentScroll.ScrollBarImageColor3 = Color3.fromRGB(25 + 25, 889 - (467 + 370), 123 - 63);
contentScroll.CanvasSize = UDim2.new(0 + 0, 0, 0 - 0, 0 + 0);
contentScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y;
contentScroll.ZIndex = 25 - 14;
contentScroll.Parent = mainWindow;
local contentLayout = Instance.new("UIListLayout");
contentLayout.SortOrder = Enum.SortOrder.LayoutOrder;
contentLayout.Padding = UDim.new(520 - (150 + 370), 1292 - (74 + 1208));
contentLayout.Parent = contentScroll;
local tabPages, tabButtons, activeTab = {}, {}, nil;
local function createTabButton(tabName, tabLayoutOrder)
  local tabCreationLoopState = 0 - 0;
  local tabContainer;
  local tabButton;
  local tabIndicator;
  local tabPage;
  while true do
    if (tabCreationLoopState == (18 - 14)) then
      tabButton.Font = Enum.Font.GothamMedium;
      tabButton.AutoButtonColor = false;
      tabButton.ZIndex = 10 + 3;
      tabCreationLoopState = 395 - (14 + 376);
    end
    if (tabCreationLoopState == (10 - 4)) then
      tabIndicator.Position = UDim2.new(0 + 0, 4, 1 + 0, -(2 + 0));
      tabIndicator.BackgroundColor3 = accentColor;
      tabIndicator.BorderSizePixel = 0 - 0;
      tabCreationLoopState = 2 + 5;
    end
    if (tabCreationLoopState == (2 + 0)) then
      tabButton = Instance.new("TextButton");
      tabButton.Size = UDim2.new(79 - (23 + 55), 1397 - (819 + 578), 2 - 1, -(3 + 0));
      tabButton.BackgroundTransparency = 1 + 0;
      tabCreationLoopState = 1940 - (1834 + 103);
    end
    if (tabCreationLoopState == (1 - 0)) then
      tabContainer.LayoutOrder = tabLayoutOrder;
      tabContainer.ZIndex = 4 + 8;
      tabContainer.Parent = tabBar;
      tabCreationLoopState = 5 - 3;
    end
    if (tabCreationLoopState == (908 - (652 + 249))) then
      local tabIndicatorLoopState = 0;
      while true do
        if (tabIndicatorLoopState == (2 - 1)) then
          tabIndicator.Parent = tabContainer;
          tabCreationLoopState = 1876 - (708 + 1160);
          break;
        end
        if (tabIndicatorLoopState == (0 - 0)) then
          tabIndicator.Visible = false;
          tabIndicator.ZIndex = 25 - 11;
          tabIndicatorLoopState = 28 - (10 + 17);
        end
      end
    end
    if (5 == tabCreationLoopState) then
      tabButton.Parent = tabContainer;
      tabIndicator = Instance.new("Frame");
      tabIndicator.Size = UDim2.new(1 + 0, -(1774 - (1536 + 230)), 1732 - (1400 + 332), 1 + 1);
      tabCreationLoopState = 11 - 5;
    end
    if (tabCreationLoopState == (1911 - (242 + 1666))) then
      tabButton.Text = tabName;
      tabButton.TextColor3 = Color3.fromRGB(60 + 80, 52 + 88, 128 + 22);
      tabButton.TextSize = 953 - (850 + 90);
      tabCreationLoopState = 3 + 1;
    end
    if (tabCreationLoopState == (0 - 0)) then
      tabContainer = Instance.new("Frame");
      tabContainer.Size = UDim2.new(1009 - (615 + 394), 82 + 8, 0, 1422 - (360 + 1030));
      tabContainer.BackgroundTransparency = 1 + 0;
      tabCreationLoopState = 4 - 3;
    end
    if (tabCreationLoopState == (22 - 14)) then
      tabPage = { ["active"] = false };
      tabButtons[#tabButtons + 1] = { ["btn"] = tabButton, ["underline"] = tabIndicator, ["data"] = tabPage, ["name"] = tabName };
      tabButton.MouseButton1Click:Connect(function()
        local tabSwitchLoopState = 651 - (59 + 592);
        while true do
          if ((0 - 0) == tabSwitchLoopState) then
            for tabButtonIndex, tabButtonEntry in ipairs(tabButtons) do
              tabButtonEntry.data.active = tabButtonEntry.name == tabName;
              tabButtonEntry.btn.TextColor3 = (tabButtonEntry.data.active and accentColor) or Color3.fromRGB(192 - 52, 1801 - (909 + 752), 1373 - (109 + 1114));
              tabButtonEntry.underline.Visible = tabButtonEntry.data.active;
            end
            for tabPageName, tabPageWidget in pairs(tabPages) do
              tabPageWidget.Visible = tabPageName == tabName;
            end
            tabSwitchLoopState = 1 - 0;
          end
          if (tabSwitchLoopState == (1 + 0)) then
            activeTab = tabName;
            break;
          end
        end
      end);
      break;
    end
  end
end
local function createTabPage(tabName)
  local tabPageLoopState = 242 - (6 + 236);
  local tabPage;
  local tabPageLayout;
  while true do
    if (tabPageLoopState == (2 + 1)) then
      tabPageLayout.Padding = UDim.new(0 + 0, 10);
      tabPageLayout.Parent = tabPage;
      tabPages[tabName] = tabPage;
      tabPageLoopState = 8 - 4;
    end
    if (2 == tabPageLoopState) then
      tabPage.Parent = contentScroll;
      tabPageLayout = Instance.new("UIListLayout");
      tabPageLayout.SortOrder = Enum.SortOrder.LayoutOrder;
      tabPageLoopState = 3;
    end
    if (tabPageLoopState == (6 - 2)) then
      return tabPage;
    end
    if (tabPageLoopState == 0) then
      tabPage = Instance.new("Frame");
      tabPage.Size = UDim2.new(1 + 0, 1133 - (1076 + 57), 0 + 0, 689 - (579 + 110));
      tabPage.AutomaticSize = Enum.AutomaticSize.Y;
      tabPageLoopState = 1 + 0;
    end
    if ((1 - 0) == tabPageLoopState) then
      tabPage.BackgroundTransparency = 2 - 1;
      tabPage.Visible = false;
      tabPage.ZIndex = 5 + 6;
      tabPageLoopState = 2 + 0;
    end
  end
end
local function createSection(sectionParent, sectionTitle, sectionLayoutOrder)
  local sectionFrame = Instance.new("Frame");
  sectionFrame.Size = UDim2.new(0.5 + 0, -(3 + 2), 407 - (174 + 233), 0 - 0);
  sectionFrame.AutomaticSize = Enum.AutomaticSize.Y;
  sectionFrame.BackgroundColor3 = Color3.fromRGB(35 - 15, 10 + 11, 1199 - (663 + 511));
  sectionFrame.BorderSizePixel = 0 + 0;
  sectionFrame.LayoutOrder = sectionLayoutOrder;
  sectionFrame.ZIndex = 11 + 0;
  sectionFrame.Parent = sectionParent;
  Instance.new("UICorner", sectionFrame).CornerRadius = UDim.new(0 + 0, 24 - 16);
  local sectionTitleLabel = Instance.new("TextLabel");
  sectionTitleLabel.Size = UDim2.new(1 + 0, -20, 0, 65 - 37);
  sectionTitleLabel.Position = UDim2.new(0 - 0, 7 + 7, 0 - 0, 5 + 1);
  sectionTitleLabel.BackgroundTransparency = 1 + 0;
  sectionTitleLabel.Text = sectionTitle;
  sectionTitleLabel.TextColor3 = Color3.fromRGB(952 - (478 + 244), 747 - (440 + 77), 1041 - (768 + 33));
  sectionTitleLabel.TextSize = 6 + 7;
  sectionTitleLabel.Font = Enum.Font.GothamBold;
  sectionTitleLabel.TextXAlignment = Enum.TextXAlignment.Left;
  sectionTitleLabel.ZIndex = 43 - 31;
  sectionTitleLabel.Parent = sectionFrame;
  local sectionContent = Instance.new("Frame");
  sectionContent.Size = UDim2.new(1557 - (655 + 901), -(6 + 22), 0 + 0, 0 + 0);
  sectionContent.Position = UDim2.new(0 - 0, 14, 1672 - (741 + 931), 38);
  sectionContent.AutomaticSize = Enum.AutomaticSize.Y;
  sectionContent.BackgroundTransparency = 1446 - (695 + 750);
  sectionContent.ZIndex = 40 - 28;
  sectionContent.Parent = sectionFrame;
  local sectionLayout = Instance.new("UIListLayout");
  sectionLayout.SortOrder = Enum.SortOrder.LayoutOrder;
  sectionLayout.Padding = UDim.new(0 - 0, 37 - 29);
  sectionLayout.Parent = sectionContent;
  local sectionPadding = Instance.new("UIPadding");
  sectionPadding.PaddingBottom = UDim.new(0 + 0, 48 - 36);
  sectionPadding.Parent = sectionFrame;
  return sectionFrame, sectionContent;
end
local function createRow(rowParent, rowLayoutOrder)
  local rowLoopState = 0 + 0;
  local rowFrame;
  local rowLayout;
  while true do
    if (rowLoopState == (351 - (285 + 66))) then
      local rowFrameLoopState = 0 - 0;
      while true do
        if (rowFrameLoopState == (1310 - (682 + 628))) then
          rowFrame = Instance.new("Frame");
          rowFrame.Size = UDim2.new(4 - 3, 0 + 0, 494 - (64 + 430), 0);
          rowFrameLoopState = 1 + 0;
        end
        if (rowFrameLoopState == (1 + 0)) then
          rowFrame.AutomaticSize = Enum.AutomaticSize.Y;
          rowLoopState = 300 - (176 + 123);
          break;
        end
      end
    end
    if (rowLoopState == (1 + 0)) then
      local rowLayoutLoopState = 0 + 0;
      while true do
        if (rowLayoutLoopState == (1 + 0)) then
          rowFrame.ZIndex = 22 - 11;
          rowLoopState = 271 - (239 + 30);
          break;
        end
        if (rowLayoutLoopState == (0 + 0)) then
          rowFrame.BackgroundTransparency = 1;
          rowFrame.LayoutOrder = rowLayoutOrder;
          rowLayoutLoopState = 1 + 0;
        end
      end
    end
    if (rowLoopState == 2) then
      rowFrame.Parent = rowParent;
      rowLayout = Instance.new("UIListLayout");
      rowLayout.FillDirection = Enum.FillDirection.Horizontal;
      rowLoopState = 4 - 1;
    end
    if (rowLoopState == (12 - 8)) then
      return rowFrame;
    end
    if ((1 + 2) == rowLoopState) then
      local rowLayoutSubState = 315 - (306 + 9);
      while true do
        if (rowLayoutSubState == (3 - 2)) then
          rowLayout.Parent = rowFrame;
          rowLoopState = 1 + 3;
          break;
        end
        if (rowLayoutSubState == (0 + 0)) then
          rowLayout.SortOrder = Enum.SortOrder.LayoutOrder;
          rowLayout.Padding = UDim.new(0 + 0, 28 - 18);
          rowLayoutSubState = 1978 - (1053 + 924);
        end
      end
    end
  end
end
local function createActionButton(actionParent, actionText, actionCallback, actionLayoutOrder)
  local actionButton = Instance.new("TextButton");
  actionButton.Size = UDim2.new(1 + 0, 1375 - (1140 + 235), 0 + 0, 28 + 2);
  actionButton.BackgroundColor3 = Color3.fromRGB(8 + 20, 81 - (33 + 19), 13 + 21);
  actionButton.Text = actionText;
  actionButton.TextColor3 = Color3.fromRGB(674 - 449, 100 + 125, 510 - 275);
  actionButton.TextSize = 5 + 7;
  actionButton.Font = Enum.Font.GothamMedium;
  actionButton.AutoButtonColor = false;
  actionButton.LayoutOrder = actionLayoutOrder;
  actionButton.ZIndex = 24 - 11;
  actionButton.Parent = actionParent;
  Instance.new("UICorner", actionButton).CornerRadius = UDim.new(765 - (181 + 584), 5 + 0);
  actionButton.MouseEnter:Connect(function()
    actionButton.BackgroundColor3 = Color3.fromRGB(725 - (586 + 103), 77 - 39, 5 + 39);
  end);
  actionButton.MouseLeave:Connect(function()
    actionButton.BackgroundColor3 = Color3.fromRGB(28, 115 - 86, 104 - 70);
  end);
  actionButton.MouseButton1Click:Connect(actionCallback);
  return actionButton;
end
local function createPrimaryButton(buttonParent, buttonText, buttonCallback, buttonLayoutOrder)
  local primaryButtonLoopState = 1488 - (1309 + 179);
  local primaryButton;
  while true do
    local primaryButtonSubState = 0 - 0;
    while true do
      if (primaryButtonSubState == (1 + 1)) then
        if (primaryButtonLoopState == (0 - 0)) then
          primaryButton = Instance.new("TextButton");
          primaryButton.Size = UDim2.new(1, 0 + 0, 0 - 0, 63 - 31);
          primaryButton.BackgroundColor3 = accentColor;
          primaryButtonLoopState = 610 - (295 + 314);
        end
        break;
      end
      if (primaryButtonSubState == (777 - (55 + 722))) then
        if (primaryButtonLoopState == (9 - 5)) then
          primaryButton.MouseButton1Click:Connect(buttonCallback);
          return primaryButton;
        end
        if (primaryButtonLoopState == (1964 - (1300 + 662))) then
          primaryButton.Font = Enum.Font.GothamBold;
          primaryButton.AutoButtonColor = false;
          primaryButton.LayoutOrder = buttonLayoutOrder;
          primaryButtonLoopState = 3;
        end
        primaryButtonSubState = 1 + 0;
      end
      if (primaryButtonSubState == (3 - 2)) then
        if (primaryButtonLoopState == (1756 - (1178 + 577))) then
          primaryButton.Text = buttonText;
          primaryButton.TextColor3 = Color3.fromRGB(133 + 122, 753 - 498, 1660 - (851 + 554));
          primaryButton.TextSize = 11 + 1;
          primaryButtonLoopState = 5 - 3;
        end
        if ((6 - 3) == primaryButtonLoopState) then
          primaryButton.ZIndex = 315 - (115 + 187);
          primaryButton.Parent = buttonParent;
          Instance.new("UICorner", primaryButton).CornerRadius = UDim.new(0 + 0, 5 + 0);
          primaryButtonLoopState = 15 - 11;
        end
        primaryButtonSubState = 1163 - (160 + 1001);
      end
    end
  end
end
local function createToggle(toggleParent, toggleLabel, toggleInitialValue, toggleCallback, toggleLayoutOrder)
  local toggleLoopState = 0 - 0;
  local toggleContainer;
  local toggleLabelWidget;
  local toggleTrack;
  local toggleKnob;
  local toggleEnabled;
  while true do
    if (toggleLoopState == (0 + 0)) then
      toggleContainer = Instance.new("Frame");
      toggleContainer.Size = UDim2.new(1 + 0, 0 - 0, 0, 390 - (237 + 121));
      toggleContainer.BackgroundTransparency = 2 - 1;
      toggleContainer.LayoutOrder = toggleLayoutOrder;
      toggleContainer.ZIndex = 7 + 6;
      toggleContainer.Parent = toggleParent;
      toggleLoopState = 898 - (525 + 372);
    end
    if (toggleLoopState == (3 - 1)) then
      toggleLabelWidget.Font = Enum.Font.GothamMedium;
      toggleLabelWidget.TextXAlignment = Enum.TextXAlignment.Left;
      toggleLabelWidget.ZIndex = 6 + 8;
      toggleLabelWidget.Parent = toggleContainer;
      toggleTrack = Instance.new("TextButton");
      toggleTrack.Size = UDim2.new(0 - 0, 186 - (96 + 46), 0 + 0, 40 - 18);
      toggleLoopState = 510 - (353 + 154);
    end
    if (toggleLoopState == 1) then
      toggleLabelWidget = Instance.new("TextLabel");
      toggleLabelWidget.Size = UDim2.new(778 - (643 + 134), -(22 + 38), 1 + 0, 0 - 0);
      toggleLabelWidget.BackgroundTransparency = 3 - 2;
      toggleLabelWidget.Text = toggleLabel;
      toggleLabelWidget.TextColor3 = Color3.fromRGB(216 + 9, 324 - 99, 461 - 226);
      toggleLabelWidget.TextSize = 26 - 13;
      toggleLoopState = 88 - (7 + 79);
    end
    if (toggleLoopState == (722 - (316 + 403))) then
      toggleTrack.Position = UDim2.new(1 + 0, -44, 0.5 - 0, -(23 - 12));
      toggleTrack.BackgroundColor3 = (toggleInitialValue and accentColor) or Color3.fromRGB(15 + 25, 105 - 63, 35 + 13);
      toggleTrack.Text = "";
      toggleTrack.AutoButtonColor = false;
      toggleTrack.ZIndex = 1097 - (1038 + 45);
      toggleTrack.Parent = toggleContainer;
      toggleLoopState = 2 + 2;
    end
    if (toggleLoopState == 5) then
      toggleKnob.ZIndex = 32 - 17;
      toggleKnob.Parent = toggleTrack;
      Instance.new("UICorner", toggleKnob).CornerRadius = UDim.new(3 - 2, 0 - 0);
      toggleEnabled = toggleInitialValue;
      toggleTrack.MouseButton1Click:Connect(function()
        local toggleUpdateLoopState = 113 - (88 + 25);
        while true do
          if (toggleUpdateLoopState == (0 - 0)) then
            toggleEnabled = not toggleEnabled;
            toggleTrack.BackgroundColor3 = (toggleEnabled and accentColor) or Color3.fromRGB(83 - 43, 21 + 21, 3 + 45);
            toggleUpdateLoopState = 1;
          end
          if (toggleUpdateLoopState == (1 - 0)) then
            toggleKnob.Position = (toggleEnabled and UDim2.new(1 + 0, -(52 - 34), 17.5 - (12 + 5), -(30 - 22))) or UDim2.new(0 - 0, 3, 0.5 - 0, -(19 - 11));
            toggleCallback(toggleEnabled);
            break;
          end
        end
      end);
      break;
    end
    if (toggleLoopState == (1 + 3)) then
      Instance.new("UICorner", toggleTrack).CornerRadius = UDim.new(4 - 3, 0 + 0);
      toggleKnob = Instance.new("Frame");
      toggleKnob.Size = UDim2.new(1973 - (1656 + 317), 15 + 1, 0 + 0, 42 - 26);
      toggleKnob.Position = (toggleInitialValue and UDim2.new(4 - 3, -(372 - (5 + 349)), 0.5 - 0, -(4 + 4))) or UDim2.new(1271 - (266 + 1005), 2 + 1, 0.5 - 0, -(9 - 1));
      toggleKnob.BackgroundColor3 = Color3.fromRGB(1951 - (561 + 1135), 331 - 76, 838 - 583);
      toggleKnob.BorderSizePixel = 1066 - (507 + 559);
      toggleLoopState = 12 - 7;
    end
  end
end
local categoryColors = { ["Common"] = Color3.fromRGB(345 - (4 + 161), 556 - 376, 578 - (212 + 176)), ["Rare"] = Color3.fromRGB(995 - (250 + 655), 463 - 293, 445 - 190), ["Legendary"] = Color3.fromRGB(752 - (322 + 175), 743 - (173 + 390), 60), ["Mythical"] = Color3.fromRGB(344 - 124, 2046 - (1869 + 87), 14 + 206), ["Unique"] = Color3.fromRGB(416 - 296, 240, 2061 - (484 + 1417)), ["Unobtainable"] = Color3.fromRGB(300 - 160, 846 - (57 + 649), 234 - 94) };
createTabButton("Home", 774 - (48 + 725));
createTabButton("Cosmetics", 514 - (433 + 79));
createTabButton("Settings", 4 - 1);
createTabPage("Home");
createTabPage("Cosmetics");
createTabPage("Settings");
do
  local homePageLoopState = 0 + 0;
  local homePage;
  local homeHeader;
  local homeTitle;
  local homeDescription;
  local homeRows;
  local statusSection;
  local statusContent;
  local statusLabel;
  local hotkeySection;
  local hotkeyLabel;
  while true do
    if (homePageLoopState == 3) then
      local homeHeaderLoopState = 0;
      while true do
        if (homeHeaderLoopState == (0 - 0)) then
          homeTitle.TextSize = 13 + 9;
          homeTitle.Font = Enum.Font.GothamBold;
          homeHeaderLoopState = 4 - 3;
        end
        if (homeHeaderLoopState == (4 - 2)) then
          homeTitle.Parent = homeHeader;
          homePageLoopState = 3 + 1;
          break;
        end
        if (homeHeaderLoopState == 1) then
          homeTitle.TextXAlignment = Enum.TextXAlignment.Left;
          homeTitle.ZIndex = 4 + 8;
          homeHeaderLoopState = 1 + 1;
        end
      end
    end
    if (homePageLoopState == (858 - (152 + 701))) then
      homeDescription.TextColor3 = Color3.fromRGB(1461 - (430 + 881), 58 + 92, 1060 - (557 + 338));
      homeDescription.TextSize = 29 - 16;
      homeDescription.Font = Enum.Font.Gotham;
      homeDescription.TextXAlignment = Enum.TextXAlignment.Left;
      homeDescription.ZIndex = 4 + 8;
      homePageLoopState = 6;
    end
    if (homePageLoopState == (19 - 12)) then
      statusLabel.BackgroundTransparency = 1;
      statusLabel.Text = "✓ Working";
      statusLabel.TextColor3 = Color3.fromRGB(1793 - (1506 + 167), 220, 490 - 350);
      statusLabel.TextSize = 34 - 21;
      statusLabel.Font = Enum.Font.GothamMedium;
      homePageLoopState = 14 - 6;
    end
    if (homePageLoopState == (17 - 9)) then
      statusLabel.TextXAlignment = Enum.TextXAlignment.Left;
      statusLabel.ZIndex = 814 - (499 + 302);
      statusLabel.Parent = statusContent;
      statusSection, hotkeySection = createSection(homeRows, "Hotkey", 868 - (39 + 827));
      hotkeyLabel = Instance.new("TextLabel");
      homePageLoopState = 7 + 2;
    end
    if (homePageLoopState == (0 - 0)) then
      homePage = tabPages["Home"];
      homeHeader = Instance.new("Frame");
      homeHeader.Size = UDim2.new(1 + 0, 0 - 0, 0 - 0, 357 - 267);
      homeHeader.BackgroundColor3 = Color3.fromRGB(357 - (258 + 79), 3 + 18, 37 - 12);
      homeHeader.BorderSizePixel = 0 + 0;
      homePageLoopState = 1672 - (1231 + 440);
    end
    if ((67 - (34 + 24)) == homePageLoopState) then
      hotkeyLabel.Size = UDim2.new(2 - 1, 0 + 0, 0 + 0, 37 - 13);
      hotkeyLabel.BackgroundTransparency = 105 - (103 + 1);
      hotkeyLabel.Text = config.ToggleKey;
      hotkeyLabel.TextColor3 = accentColor;
      hotkeyLabel.TextSize = 570 - (475 + 79);
      homePageLoopState = 21 - 11;
    end
    if (homePageLoopState == 4) then
      homeDescription = Instance.new("TextLabel");
      homeDescription.Size = UDim2.new(2 - 1, -40, 0 - 0, 64 - 44);
      homeDescription.Position = UDim2.new(1589 - (877 + 712), 3 + 17, 0 + 0, 104 - 54);
      homeDescription.BackgroundTransparency = 1504 - (1395 + 108);
      homeDescription.Text = "thanks for using apollo free!";
      homePageLoopState = 14 - 9;
    end
    if (homePageLoopState == (1210 - (7 + 1197))) then
      homeDescription.Parent = homeHeader;
      homeRows = createRow(homePage, 1 + 1);
      statusSection, statusContent = createSection(homeRows, "Status", 1 + 0);
      statusLabel = Instance.new("TextLabel");
      statusLabel.Size = UDim2.new(320 - (27 + 292), 0 + 0, 0 - 0, 58 - 38);
      homePageLoopState = 8 - 1;
    end
    if (10 == homePageLoopState) then
      hotkeyLabel.Font = Enum.Font.GothamBold;
      hotkeyLabel.TextXAlignment = Enum.TextXAlignment.Left;
      hotkeyLabel.ZIndex = 13 + 0;
      hotkeyLabel.Parent = hotkeySection;
      break;
    end
    if (homePageLoopState == (1 + 0)) then
      homeHeader.LayoutOrder = 1 + 0;
      homeHeader.ZIndex = 46 - 35;
      homeHeader.Parent = homePage;
      Instance.new("UICorner", homeHeader).CornerRadius = UDim.new(0 - 0, 14 - 6);
      homeTitle = Instance.new("TextLabel");
      homePageLoopState = 141 - (43 + 96);
    end
    if (homePageLoopState == (8 - 6)) then
      local homeTitleLoopState = 1284 - (299 + 985);
      while true do
        if (homeTitleLoopState == (0 - 0)) then
          homeTitle.Size = UDim2.new(1, -(34 + 6), 0 + 0, 59 - 29);
          homeTitle.Position = UDim2.new(0 + 0, 20, 880 - (672 + 208), 33 - 15);
          homeTitleLoopState = 1 + 0;
        end
        if ((133 - (14 + 118)) == homeTitleLoopState) then
          homeTitle.BackgroundTransparency = 1 + 0;
          homeTitle.Text = "apollo free";
          homeTitleLoopState = 1753 - (1414 + 337);
        end
        if (homeTitleLoopState == (1942 - (1642 + 298))) then
          homeTitle.TextColor3 = Color3.fromRGB(612 - 377, 675 - 440, 726 - 481);
          homePageLoopState = 1 + 2;
          break;
        end
      end
    end
  end
end
local function showNotification(notificationMessage)
  local notificationLoopState = 0 + 0;
  local existingToast;
  local toastLabel;
  while true do
    if (notificationLoopState == (976 - (357 + 615))) then
      toastLabel.Font = Enum.Font.GothamBold;
      toastLabel.ZIndex = 8868 + 132;
      toastLabel.Parent = screenGui;
      notificationLoopState = 8 - 3;
    end
    if ((3 + 0) == notificationLoopState) then
      toastLabel.Text = "✓ " .. tostring(notificationMessage);
      toastLabel.TextColor3 = Color3.fromRGB(625 - 370, 175 + 80, 219 + 36);
      toastLabel.TextSize = 13;
      notificationLoopState = 4;
    end
    if (notificationLoopState == (2 - 1)) then
      local toastLabelLoopState = 0 + 0;
      local toastLabelSubState;
      while true do
        if (toastLabelLoopState == (0 + 0)) then
          toastLabelSubState = 0 + 0;
          while true do
            if (toastLabelSubState == (1 - 0)) then
              toastLabel.Size = UDim2.new(1301 - (384 + 917), 897 - (128 + 569), 1543 - (1407 + 136), 341 - (105 + 202));
              notificationLoopState = 2;
              break;
            end
            if (toastLabelSubState == 0) then
              toastLabel = Instance.new("TextLabel");
              toastLabel.Name = "ApolloToast";
              toastLabelSubState = 1;
            end
          end
          break;
        end
      end
    end
    if (notificationLoopState == (1892 - (687 + 1200))) then
      Instance.new("UICorner", toastLabel).CornerRadius = UDim.new(1710 - (556 + 1154), 28 - 20);
      tweenService:Create(toastLabel, TweenInfo.new(95.25 - (9 + 86)), { ["Position"] = UDim2.new(0.5, -(255 - 155), 0, 20 + 0) }):Play();
      task.delay(2.5 - 1, function()
        if (toastLabel and toastLabel.Parent) then
          local toastTween = tweenService:Create(toastLabel, TweenInfo.new(421.3 - (275 + 146)), { ["Position"] = UDim2.new(0.5 + 0, -(164 - (29 + 35)), 1068 - (728 + 340), -(1830 - (816 + 974))), ["BackgroundTransparency"] = 2 - 1, ["TextTransparency"] = 4 - 3 });
          toastTween:Play();
          toastTween.Completed:Connect(function()
            if toastLabel then
              toastLabel:Destroy();
            end
          end);
        end
      end);
      break;
    end
    if ((0 - 0) == notificationLoopState) then
      local toastPreparationLoopState = 0 - 0;
      while true do
        if (toastPreparationLoopState == (1 + 0)) then
          if existingToast then
            existingToast:Destroy();
          end
          notificationLoopState = 1013 - (53 + 959);
          break;
        end
        if (toastPreparationLoopState == (0 - 0)) then
          if (not screenGui or isBusy) then
            return;
          end
          existingToast = screenGui:FindFirstChild("ApolloToast");
          toastPreparationLoopState = 409 - (312 + 96);
        end
      end
    end
    if (notificationLoopState == (3 - 1)) then
      local toastStyleLoopState = 285 - (147 + 138);
      while true do
        if (toastStyleLoopState == (899 - (813 + 86))) then
          toastLabel.Position = UDim2.new(0.5 + 0, -100, 0 + 0, -(74 - 34));
          toastLabel.BackgroundColor3 = Color3.fromRGB(552 - (18 + 474), 190, 38 + 72);
          toastStyleLoopState = 1;
        end
        if (toastStyleLoopState == (3 - 2)) then
          toastLabel.BorderSizePixel = 0;
          notificationLoopState = 3;
          break;
        end
      end
    end
  end
end
local function applyCosmetic(weaponName, cosmeticSlot, cosmeticName, isInverted)
  local applyCosmeticLoopState = 46 - (45 + 1);
  local cosmeticDefinition;
  while true do
    if (applyCosmeticLoopState == 2) then
      if ((cosmeticName == "None") or (cosmeticName == "")) then
        equippedCosmetics[weaponName][cosmeticSlot] = nil;
        if not next(equippedCosmetics[weaponName]) then
          equippedCosmetics[weaponName] = nil;
        end
      else
        local equippedCosmeticLoopState = 1086 - (860 + 226);
        local equippedCosmeticCopy;
        while true do
          if (equippedCosmeticLoopState == (1 + 0)) then
            equippedCosmeticCopy.Name = cosmeticName;
            equippedCosmeticCopy.Type = cosmeticDefinition.Type or cosmeticSlot;
            equippedCosmeticLoopState = 2;
          end
          if ((305 - (121 + 182)) == equippedCosmeticLoopState) then
            equippedCosmeticCopy.Seed = equippedCosmeticCopy.Seed or math.random(1 + 0, 1001212 - (583 + 629));
            if (isInverted ~= nil) then
              equippedCosmeticCopy.Inverted = isInverted;
            end
            equippedCosmeticLoopState = 1243 - (988 + 252);
          end
          if (equippedCosmeticLoopState == (0 + 0)) then
            local cosmeticCopyLoopState = 0 + 0;
            while true do
              if ((1970 - (49 + 1921)) == cosmeticCopyLoopState) then
                equippedCosmeticCopy = {};
                for cosmeticProperty, cosmeticPropertyValue in pairs(cosmeticDefinition) do
                  equippedCosmeticCopy[cosmeticProperty] = cosmeticPropertyValue;
                end
                cosmeticCopyLoopState = 891 - (223 + 667);
              end
              if (cosmeticCopyLoopState == (1 + 0)) then
                equippedCosmeticLoopState = 53 - (51 + 1);
                break;
              end
            end
          end
          if (equippedCosmeticLoopState == (5 - 2)) then
            if enumLibrary then
              pcall(function()
                local cosmeticEnumLoopState = 0 - 0;
                local cosmeticEnum;
                while true do
                  if (cosmeticEnumLoopState == (1125 - (146 + 979))) then
                    cosmeticEnum = enumLibrary:ToEnum(cosmeticName);
                    if cosmeticEnum then
                      local cosmeticEnumAssignLoopState = 0 + 0;
                      while true do
                        if (cosmeticEnumAssignLoopState == (605 - (311 + 294))) then
                          equippedCosmeticCopy.Enum = cosmeticEnum;
                          equippedCosmeticCopy.ObjectID = cosmeticEnum;
                          break;
                        end
                      end
                    end
                    break;
                  end
                end
              end);
            end
            equippedCosmetics[weaponName][cosmeticSlot] = equippedCosmeticCopy;
            break;
          end
        end
      end
      saveConfig();
      applyCosmeticLoopState = 8 - 5;
    end
    if (applyCosmeticLoopState == (0 + 0)) then
      if ((type(weaponName) ~= "string") or (weaponName == "")) then
        return;
      end
      cosmeticDefinition = cosmeticLibrary.Cosmetics[cosmeticName];
      applyCosmeticLoopState = 1444 - (496 + 947);
    end
    if (3 == applyCosmeticLoopState) then
      if (cosmeticSlot == "Skin") then
        task.spawn(function()
          pcall(function()
            local fighterControllerLoopState = 1358 - (1233 + 125);
            local fighterController;
            while true do
              if (fighterControllerLoopState == (0 + 0)) then
                fighterController = require(localPlayer.PlayerScripts.Controllers.FighterController);
                if (fighterController.LocalFighter and fighterController.LocalFighter.EquippedItem) then
                  local equippedItemLoopState = 0;
                  local equippedItem;
                  while true do
                    if (equippedItemLoopState == (0 + 0)) then
                      equippedItem = fighterController.LocalFighter.EquippedItem;
                      if ((equippedItem.Name == weaponName) and equippedItem.Data) then
                        local itemIndexLoopState = 0 + 0;
                        local itemIndex;
                        while true do
                          if (itemIndexLoopState == (0 + 0)) then
                            itemIndex = equippedItem.Data.ItemIndex;
                            if itemIndex then
                              local itemEquipLoopState = 0 + 0;
                              while true do
                                if (itemEquipLoopState == (1645 - (963 + 682))) then
                                  fighterController.LocalFighter:EquipItem((itemIndex % (3 + 0)) + (1505 - (504 + 1000)));
                                  task.wait(0.1);
                                  itemEquipLoopState = 1;
                                end
                                if (itemEquipLoopState == 1) then
                                  fighterController.LocalFighter:EquipItem(itemIndex);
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
    if (applyCosmeticLoopState == (1 + 0)) then
      if not cosmeticDefinition then
        return;
      end
      equippedCosmetics[weaponName] = equippedCosmetics[weaponName] or {};
      applyCosmeticLoopState = 2 + 0;
    end
  end
end
getgenv().ApolloApplyCosmetic = applyCosmetic;
_G.ApolloApplyCosmetic = applyCosmetic;
do
  local cosmeticsPage = tabPages["Cosmetics"];
  local selectedWeapon = nil;
  local selectedCosmeticType = "Wrap";
  local cosmeticsContent = Instance.new("Frame");
  cosmeticsContent.Size = UDim2.new(1 + 0, 0 - 0, 0 + 0, 420);
  cosmeticsContent.BackgroundTransparency = 1 + 0;
  cosmeticsContent.LayoutOrder = 183 - (156 + 26);
  cosmeticsContent.ZIndex = 7 + 4;
  cosmeticsContent.Parent = cosmeticsPage;
  local weaponPanel = Instance.new("Frame");
  weaponPanel.Size = UDim2.new(1859.38 - (1541 + 318), -(7 - 2), 1, 0);
  weaponPanel.BackgroundColor3 = Color3.fromRGB(184 - (149 + 15), 16 + 5, 985 - (890 + 70));
  weaponPanel.BorderSizePixel = 0;
  weaponPanel.ZIndex = 128 - (39 + 78);
  weaponPanel.Parent = cosmeticsContent;
  Instance.new("UICorner", weaponPanel).CornerRadius = UDim.new(482 - (14 + 468), 17 - 9);
  local weaponPanelTitle = Instance.new("TextLabel");
  weaponPanelTitle.Size = UDim2.new(1, -(55 - 35), 0 + 0, 28);
  weaponPanelTitle.Position = UDim2.new(0 + 0, 14, 0 + 0, 3 + 3);
  weaponPanelTitle.BackgroundTransparency = 1 + 0;
  weaponPanelTitle.Text = "Weapons";
  weaponPanelTitle.TextColor3 = Color3.fromRGB(230, 440 - 210, 238 + 2);
  weaponPanelTitle.TextSize = 45 - 32;
  weaponPanelTitle.Font = Enum.Font.GothamBold;
  weaponPanelTitle.TextXAlignment = Enum.TextXAlignment.Left;
  weaponPanelTitle.ZIndex = 1 + 11;
  weaponPanelTitle.Parent = weaponPanel;
  local weaponSearchBox = Instance.new("TextBox");
  weaponSearchBox.Size = UDim2.new(52 - (12 + 39), -(27 + 1), 0 - 0, 92 - 66);
  weaponSearchBox.Position = UDim2.new(0 + 0, 8 + 6, 0 - 0, 36);
  weaponSearchBox.BackgroundColor3 = Color3.fromRGB(70 - 42, 20 + 9, 514 - (91 + 389));
  weaponSearchBox.BorderSizePixel = 0;
  weaponSearchBox.PlaceholderText = "Search weapons...";
  weaponSearchBox.PlaceholderColor3 = Color3.fromRGB(387 - (90 + 207), 90, 507 - 402);
  weaponSearchBox.Text = "";
  weaponSearchBox.TextColor3 = Color3.fromRGB(1940 - (1596 + 114), 600 - 370, 953 - (164 + 549));
  weaponSearchBox.TextSize = 1450 - (1059 + 379);
  weaponSearchBox.Font = Enum.Font.Gotham;
  weaponSearchBox.ClearTextOnFocus = false;
  weaponSearchBox.TextXAlignment = Enum.TextXAlignment.Left;
  weaponSearchBox.ZIndex = 14 - 2;
  weaponSearchBox.Parent = weaponPanel;
  Instance.new("UICorner", weaponSearchBox).CornerRadius = UDim.new(0 + 0, 1 + 4);
  local weaponSearchPadding = Instance.new("UIPadding", weaponSearchBox);
  weaponSearchPadding.PaddingLeft = UDim.new(392 - (145 + 247), 7 + 1);
  local weaponScroll = Instance.new("ScrollingFrame");
  weaponScroll.Size = UDim2.new(844 - (268 + 575), -(1322 - (919 + 375)), 1 + 0, -(1051 - (180 + 791)));
  weaponScroll.Position = UDim2.new(0 - 0, 3 + 11, 0, 59 + 9);
  weaponScroll.BackgroundTransparency = 1919 - (1177 + 741);
  weaponScroll.BorderSizePixel = 0;
  weaponScroll.ScrollBarThickness = 1 + 3;
  weaponScroll.ScrollBarImageColor3 = Color3.fromRGB(50, 83 - 31, 780 - (254 + 466));
  weaponScroll.CanvasSize = UDim2.new(560 - (544 + 16), 0 - 0, 0, 0);
  weaponScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y;
  weaponScroll.ZIndex = 640 - (294 + 334);
  weaponScroll.Parent = weaponPanel;
  local weaponGridLayout = Instance.new("UIGridLayout");
  weaponGridLayout.CellSize = UDim2.new(109 - (96 + 13), 2017 - (962 + 959), 0 - 0, 357 - (236 + 17));
  weaponGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
  weaponGridLayout.Parent = weaponScroll;
  local cosmeticPanel = Instance.new("Frame");
  cosmeticPanel.Size = UDim2.new(0.62 + 0, -5, 1 + 0, 0 - 0);
  cosmeticPanel.Position = UDim2.new(0.38 + 0, 5 + 0, 0, 198 - (37 + 161));
  cosmeticPanel.BackgroundColor3 = Color3.fromRGB(20, 8 + 13, 93 - 68);
  cosmeticPanel.BorderSizePixel = 0 - 0;
  cosmeticPanel.ZIndex = 6 + 5;
  cosmeticPanel.Parent = cosmeticsContent;
  Instance.new("UICorner", cosmeticPanel).CornerRadius = UDim.new(0 + 0, 802 - (413 + 381));
  local selectedWeaponLabel = Instance.new("TextLabel");
  selectedWeaponLabel.Size = UDim2.new(1 + 0, -(20 + 0), 0, 59 - 31);
  selectedWeaponLabel.Position = UDim2.new(0 - 0, 1984 - (582 + 1388), 0 - 0, 5 + 1);
  selectedWeaponLabel.BackgroundTransparency = 686 - (375 + 310);
  selectedWeaponLabel.Text = "Select a weapon";
  selectedWeaponLabel.TextColor3 = Color3.fromRGB(594 - (326 + 38), 680 - 450, 342 - 102);
  selectedWeaponLabel.TextSize = 3 + 10;
  selectedWeaponLabel.Font = Enum.Font.GothamBold;
  selectedWeaponLabel.TextXAlignment = Enum.TextXAlignment.Left;
  selectedWeaponLabel.ZIndex = 5 + 7;
  selectedWeaponLabel.Parent = cosmeticPanel;
  local cosmeticTypeButtons = Instance.new("Frame");
  cosmeticTypeButtons.Size = UDim2.new(621 - (47 + 573), -(10 + 18), 0 + 0, 110 - 84);
  cosmeticTypeButtons.Position = UDim2.new(0 - 0, 1678 - (1269 + 395), 492 - (76 + 416), 479 - (319 + 124));
  cosmeticTypeButtons.BackgroundTransparency = 2 - 1;
  cosmeticTypeButtons.ZIndex = 77 - (39 + 26);
  cosmeticTypeButtons.Parent = cosmeticPanel;
  local cosmeticTypeLayout = Instance.new("UIListLayout");
  cosmeticTypeLayout.FillDirection = Enum.FillDirection.Horizontal;
  cosmeticTypeLayout.SortOrder = Enum.SortOrder.LayoutOrder;
  cosmeticTypeLayout.Padding = UDim.new(0, 4);
  cosmeticTypeLayout.Parent = cosmeticTypeButtons;
  local cosmeticSearchBox = Instance.new("TextBox");
  cosmeticSearchBox.Size = UDim2.new(1008 - (564 + 443), -(172 - (54 + 90)), 198 - (45 + 153), 26);
  cosmeticSearchBox.Position = UDim2.new(0 - 0, 472 - (337 + 121), 0 + 0, 620 - (457 + 95));
  cosmeticSearchBox.BackgroundColor3 = Color3.fromRGB(81 - 53, 29, 113 - 79);
  cosmeticSearchBox.BorderSizePixel = 0;
  cosmeticSearchBox.PlaceholderText = "Search cosmetics...";
  cosmeticSearchBox.PlaceholderColor3 = Color3.fromRGB(2001 - (1261 + 650), 39 + 51, 166 - 61);
  cosmeticSearchBox.Text = "";
  cosmeticSearchBox.TextColor3 = Color3.fromRGB(2047 - (772 + 1045), 33 + 197, 240);
  cosmeticSearchBox.TextSize = 156 - (102 + 42);
  cosmeticSearchBox.Font = Enum.Font.Gotham;
  cosmeticSearchBox.ClearTextOnFocus = false;
  cosmeticSearchBox.TextXAlignment = Enum.TextXAlignment.Left;
  cosmeticSearchBox.ZIndex = 1856 - (1524 + 320);
  cosmeticSearchBox.Parent = cosmeticPanel;
  Instance.new("UICorner", cosmeticSearchBox).CornerRadius = UDim.new(0 + 0, 5);
  local cosmeticSearchPadding = Instance.new("UIPadding", cosmeticSearchBox);
  cosmeticSearchPadding.PaddingLeft = UDim.new(0, 1278 - (1049 + 221));
  local cosmeticScroll = Instance.new("ScrollingFrame");
  cosmeticScroll.Size = UDim2.new(1, -(84 - 56), 157 - (18 + 138), -(274 - 162));
  cosmeticScroll.Position = UDim2.new(1102 - (67 + 1035), 362 - (136 + 212), 0 - 0, 81 + 19);
  cosmeticScroll.BackgroundTransparency = 1 + 0;
  cosmeticScroll.BorderSizePixel = 0;
  cosmeticScroll.ScrollBarThickness = 1608 - (240 + 1364);
  cosmeticScroll.ScrollBarImageColor3 = Color3.fromRGB(8 + 42, 1134 - (1050 + 32), 214 - 154);
  cosmeticScroll.CanvasSize = UDim2.new(0, 0 + 0, 1055 - (331 + 724), 1347 - (634 + 713));
  cosmeticScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y;
  cosmeticScroll.ZIndex = 550 - (493 + 45);
  cosmeticScroll.Parent = cosmeticPanel;
  local cosmeticGridLayout = Instance.new("UIGridLayout");
  cosmeticGridLayout.CellSize = UDim2.new(0, 7 + 77, 0 + 0, 880 - (158 + 626));
  cosmeticGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
  cosmeticGridLayout.Parent = cosmeticScroll;
  local cosmeticTypeButtonEntries = {};
  local function updateCosmeticTypeButtons()
    for cosmeticTypeIndex, cosmeticTypeEntry in ipairs(cosmeticTypeButtonEntries) do
      if (cosmeticTypeEntry.name == selectedCosmeticType) then
        cosmeticTypeEntry.btn.BackgroundColor3 = accentColor;
        cosmeticTypeEntry.btn.TextColor3 = Color3.fromRGB(899 - (269 + 375), 980 - (267 + 458), 80 + 175);
      else
        local cosmeticButtonStateLoop = 0;
        while true do
          if (cosmeticButtonStateLoop == (0 - 0)) then
            cosmeticTypeEntry.btn.BackgroundColor3 = Color3.fromRGB(846 - (667 + 151), 1526 - (1410 + 87), 2 + 32);
            cosmeticTypeEntry.btn.TextColor3 = Color3.fromRGB(1271 - (1035 + 56), 1139 - (114 + 845), 76 + 119);
            break;
          end
        end
      end
    end
  end
  local function getSelectedWeaponImage()
    local weaponImageLoopState = 0;
    local weaponImageLookupSucceeded;
    local weaponImage;
    while true do
      if (weaponImageLoopState == (1898 - (1504 + 393))) then
        local weaponImageSubState = 0 - 0;
        while true do
          if (weaponImageSubState == (0 - 0)) then
            if (weaponImageLookupSucceeded and (type(weaponImage) == "string")) then
              return weaponImage;
            end
            return "";
          end
        end
      end
      if (weaponImageLoopState == 0) then
        if not selectedWeapon then
          return "";
        end
        weaponImageLookupSucceeded, weaponImage = pcall(function()
          return itemLibrary.ViewModels and itemLibrary.ViewModels[selectedWeapon] and itemLibrary.ViewModels[selectedWeapon].Image;
        end);
        weaponImageLoopState = 2 - 1;
      end
    end
  end
  local function isCosmeticVisibleForWeapon(cosmeticDefinition, cosmeticName, weaponName)
    local cosmeticFilterLoopState = 0 - 0;
    while true do
      if (cosmeticFilterLoopState == (796 - (461 + 335))) then
        if (not cosmeticDefinition or (type(cosmeticDefinition) ~= "table")) then
          return false;
        end
        if (cosmeticDefinition.Type ~= selectedCosmeticType) then
          return false;
        end
        cosmeticFilterLoopState = 1 + 0;
      end
      if (cosmeticFilterLoopState == (1762 - (1730 + 31))) then
        if not weaponName then
          return false;
        end
        if (selectedCosmeticType == "Skin") then
          return cosmeticDefinition.ItemName == weaponName;
        end
        cosmeticFilterLoopState = 1669 - (728 + 939);
      end
      if (cosmeticFilterLoopState == (6 - 4)) then
        return true;
      end
    end
  end
  local function refreshCosmeticList()
    for weaponCardIndex, weaponCard in ipairs(cosmeticScroll:GetChildren()) do
      if (weaponCard:IsA("TextButton") or weaponCard:IsA("Frame")) then
        weaponCard:Destroy();
      end
    end
    local selectedWeapon = selectedWeapon;
    if not selectedWeapon then
      return;
    end
    local cosmeticSearchText = (cosmeticSearchBox.Text or ""):lower();
    local filteredCosmetics = {};
    for cosmeticName, cosmeticDefinition in pairs(cosmeticLibrary.Cosmetics) do
      if isCosmeticVisibleForWeapon(cosmeticDefinition, cosmeticName, selectedWeapon) then
        if ((cosmeticSearchText == "") or cosmeticName:lower():find(cosmeticSearchText, 1 - 0, true)) then
          filteredCosmetics[#filteredCosmetics + 1] = cosmeticName;
        end
      end
    end
    table.sort(filteredCosmetics);
    for cosmeticCardIndex, cosmeticName in ipairs(filteredCosmetics) do
      local cosmeticCardLoopState = 0 - 0;
      local cosmeticDefinition;
      local cosmeticCard;
      local cosmeticCardStroke;
      local cosmeticImage;
      local cosmeticImageLabel;
      local cosmeticNameLabel;
      while true do
        if (cosmeticCardLoopState == (1 + 1)) then
          Instance.new("UICorner", cosmeticCard).CornerRadius = UDim.new(0, 1073 - (138 + 930));
          cosmeticCardStroke = Instance.new("UIStroke");
          cosmeticCardStroke.Color = categoryColors[cosmeticDefinition.Rarity] or Color3.fromRGB(55 + 5, 47 + 13, 1086 - (334 + 677));
          cosmeticCardStroke.Thickness = 1 + 0;
          cosmeticCardStroke.Transparency = 0.4 - 0;
          cosmeticCardLoopState = 1769 - (459 + 1307);
        end
        if (cosmeticCardLoopState == (1873 - (474 + 1396))) then
          cosmeticCardStroke.Parent = cosmeticCard;
          cosmeticImage = cosmeticDefinition.Image;
          if (not cosmeticImage or (cosmeticImage == "")) then
            cosmeticImage = getSelectedWeaponImage();
          end
          cosmeticImageLabel = Instance.new("ImageLabel");
          cosmeticImageLabel.Size = UDim2.new(1 - 0, -(8 + 0), 0 + 0, 171 - 111);
          cosmeticCardLoopState = 1 + 3;
        end
        if (cosmeticCardLoopState == (7 - 3)) then
          cosmeticImageLabel.Position = UDim2.new(0, 13 - 9, 0, 4);
          cosmeticImageLabel.BackgroundTransparency = 4 - 3;
          cosmeticImageLabel.Image = cosmeticImage;
          cosmeticImageLabel.ScaleType = Enum.ScaleType.Fit;
          cosmeticImageLabel.ZIndex = 14;
          cosmeticCardLoopState = 596 - (562 + 29);
        end
        if (cosmeticCardLoopState == (5 + 0)) then
          cosmeticImageLabel.Parent = cosmeticCard;
          cosmeticNameLabel = Instance.new("TextLabel");
          cosmeticNameLabel.Size = UDim2.new(1421 - (1004 + 416), -(1427 - (374 + 1045)), 0 + 0, 80 - 54);
          cosmeticNameLabel.Position = UDim2.new(638 - (448 + 190), 2 + 2, 1 + 0, -(88 - 58));
          cosmeticNameLabel.BackgroundTransparency = 1 + 0;
          cosmeticCardLoopState = 6;
        end
        if (7 == cosmeticCardLoopState) then
          cosmeticNameLabel.TextXAlignment = Enum.TextXAlignment.Center;
          cosmeticNameLabel.TextYAlignment = Enum.TextYAlignment.Center;
          cosmeticNameLabel.ZIndex = 10 + 4;
          cosmeticNameLabel.Parent = cosmeticCard;
          cosmeticCard.MouseEnter:Connect(function()
            cosmeticCard.BackgroundColor3 = Color3.fromRGB(153 - 113, 130 - 88, 1542 - (1307 + 187));
            cosmeticCardStroke.Transparency = 0;
          end);
          cosmeticCardLoopState = 31 - 23;
        end
        if (0 == cosmeticCardLoopState) then
          cosmeticDefinition = cosmeticLibrary.Cosmetics[cosmeticName];
          cosmeticCard = Instance.new("TextButton");
          cosmeticCard.Size = UDim2.new(0 - 0, 196 - 112, 0 - 0, 779 - (232 + 451));
          cosmeticCard.BackgroundColor3 = Color3.fromRGB(28, 28 + 1, 31 + 3);
          cosmeticCard.BorderSizePixel = 564 - (510 + 54);
          cosmeticCardLoopState = 1 - 0;
        end
        if (cosmeticCardLoopState == (44 - (13 + 23))) then
          cosmeticCard.MouseLeave:Connect(function()
            local cosmeticCardLeaveLoopState = 0 - 0;
            local cosmeticCardLeaveSubState;
            while true do
              if ((0 - 0) == cosmeticCardLeaveLoopState) then
                cosmeticCardLeaveSubState = 0;
                while true do
                  if ((0 - 0) == cosmeticCardLeaveSubState) then
                    cosmeticCard.BackgroundColor3 = Color3.fromRGB(1116 - (830 + 258), 102 - 73, 64 - 30);
                    cosmeticCardStroke.Transparency = 0.4 + 0;
                    break;
                  end
                end
                break;
              end
            end
          end);
          cosmeticCard.MouseButton1Click:Connect(function()
            local cosmeticCardClickLoopState = 0 + 0;
            local cosmeticCardClickSubState;
            while true do
              if (cosmeticCardClickLoopState == (0 + 0)) then
                cosmeticCardClickSubState = 1441 - (860 + 581);
                while true do
                  if (cosmeticCardClickSubState == (0 - 0)) then
                    showNotification("Applied!");
                    applyCosmetic(selectedWeapon, selectedCosmeticType, cosmeticName, false);
                    break;
                  end
                end
                break;
              end
            end
          end);
          break;
        end
        if (cosmeticCardLoopState == (5 + 1)) then
          local cosmeticNameLoopState = 0;
          while true do
            if (cosmeticNameLoopState == (0 + 0)) then
              cosmeticNameLabel.Text = cosmeticName;
              cosmeticNameLabel.TextColor3 = Color3.fromRGB(194 + 26, 97 + 123, 471 - (237 + 4));
              cosmeticNameLoopState = 2 - 1;
            end
            if (cosmeticNameLoopState == (4 - 2)) then
              cosmeticNameLabel.TextWrapped = true;
              cosmeticCardLoopState = 12 - 5;
              break;
            end
            if (cosmeticNameLoopState == 1) then
              cosmeticNameLabel.TextSize = 9 + 1;
              cosmeticNameLabel.Font = Enum.Font.Gotham;
              cosmeticNameLoopState = 2 + 0;
            end
          end
        end
        if (cosmeticCardLoopState == (3 - 2)) then
          cosmeticCard.Text = "";
          cosmeticCard.AutoButtonColor = false;
          cosmeticCard.LayoutOrder = cosmeticCardIndex;
          cosmeticCard.ZIndex = 21 - 8;
          cosmeticCard.Parent = cosmeticScroll;
          cosmeticCardLoopState = 1343 - (391 + 950);
        end
      end
    end
  end
  local function refreshWeaponList()
    for weaponChildIndex, weaponChild in ipairs(weaponScroll:GetChildren()) do
      if (weaponChild:IsA("TextButton") or weaponChild:IsA("Frame")) then
        weaponChild:Destroy();
      end
    end
    local weaponSearchText = (weaponSearchBox.Text or ""):lower();
    local filteredWeapons = {};
    local seenWeapons = {};
    local function addWeaponToList(weaponName)
      local weaponAddLoopState = 0;
      while true do
        if (weaponAddLoopState == (0 + 0)) then
          if ((type(weaponName) ~= "string") or seenWeapons[weaponName]) then
            return;
          end
          if (weaponName == "MISSING_WEAPON") then
            return;
          end
          weaponAddLoopState = 1 + 0;
        end
        if (weaponAddLoopState == 1) then
          seenWeapons[weaponName] = true;
          if ((weaponSearchText == "") or weaponName:lower():find(weaponSearchText, 1, true)) then
            filteredWeapons[#filteredWeapons + (2 - 1)] = weaponName;
          end
          break;
        end
      end
    end
    pcall(function()
      local weaponLoadLoopState = 1426 - (85 + 1341);
      local weaponLoadSubState;
      while true do
        if (weaponLoadLoopState == 0) then
          weaponLoadSubState = 0 - 0;
          while true do
            if (weaponLoadSubState == (0 - 0)) then
              if (type(itemLibrary.ItemOrder) == "table") then
                for weaponIndex, weaponName in ipairs(itemLibrary.ItemOrder) do
                  addWeaponToList(weaponName);
                end
              end
              if ((#filteredWeapons == (0 + 0)) and (type(itemLibrary.Items) == "table")) then
                for weaponName in pairs(itemLibrary.Items) do
                  addWeaponToList(weaponName);
                end
              end
              break;
            end
          end
          break;
        end
      end
    end);
    table.sort(filteredWeapons);
    for weaponCardIndex, weaponName in ipairs(filteredWeapons) do
      local weaponCardLoopState = 0 - 0;
      local weaponImage;
      local weaponImageLookupSucceeded;
      local weaponViewModel;
      local weaponCard;
      local weaponImageLabel;
      local weaponNameLabel;
      while true do
        if (weaponCardLoopState == (377 - (45 + 327))) then
          weaponNameLabel.TextXAlignment = Enum.TextXAlignment.Center;
          weaponNameLabel.TextYAlignment = Enum.TextYAlignment.Center;
          weaponNameLabel.ZIndex = 25 - 11;
          weaponNameLabel.Parent = weaponCard;
          if (weaponName == selectedWeapon) then
            weaponCard.BackgroundColor3 = accentColor;
          end
          weaponCard.MouseEnter:Connect(function()
            if (weaponName ~= selectedWeapon) then
              weaponCard.BackgroundColor3 = Color3.fromRGB(542 - (444 + 58), 38 + 4, 21 + 27);
            end
          end);
          weaponCardLoopState = 6;
        end
        if (weaponCardLoopState == (1 + 0)) then
          weaponCard.BorderSizePixel = 0 + 0;
          weaponCard.Text = "";
          weaponCard.AutoButtonColor = false;
          weaponCard.LayoutOrder = weaponCardIndex;
          weaponCard.ZIndex = 37 - 24;
          weaponCard.Parent = weaponScroll;
          weaponCardLoopState = 2;
        end
        if (weaponCardLoopState == (1738 - (64 + 1668))) then
          weaponCard.MouseLeave:Connect(function()
            if (weaponName ~= selectedWeapon) then
              weaponCard.BackgroundColor3 = Color3.fromRGB(2001 - (1227 + 746), 88 - 59, 34);
            end
          end);
          weaponCard.MouseButton1Click:Connect(function()
            local weaponCardClickLoopState = 0 + 0;
            local weaponCardClickSubState;
            while true do
              if (weaponCardClickLoopState == (0 - 0)) then
                weaponCardClickSubState = 494 - (415 + 79);
                while true do
                  if (weaponCardClickSubState == (0 + 0)) then
                    selectedWeapon = weaponName;
                    selectedWeaponLabel.Text = weaponName;
                    weaponCardClickSubState = 1 + 0;
                  end
                  if (weaponCardClickSubState == (492 - (142 + 349))) then
                    refreshWeaponList();
                    refreshCosmeticList();
                    break;
                  end
                end
                break;
              end
            end
          end);
          break;
        end
        if ((0 + 0) == weaponCardLoopState) then
          weaponImage = "";
          weaponImageLookupSucceeded, weaponViewModel = pcall(function()
            return itemLibrary.ViewModels and itemLibrary.ViewModels[weaponName];
          end);
          if (weaponImageLookupSucceeded and weaponViewModel and (type(weaponViewModel.Image) == "string")) then
            weaponImage = weaponViewModel.Image;
          end
          weaponCard = Instance.new("TextButton");
          weaponCard.Size = UDim2.new(697 - (335 + 362), 131 - 35, 0 + 0, 156 - 52);
          weaponCard.BackgroundColor3 = Color3.fromRGB(20 + 8, 78 - 49, 126 - 92);
          weaponCardLoopState = 2 - 1;
        end
        if ((1868 - (1710 + 154)) == weaponCardLoopState) then
          weaponNameLabel.BackgroundTransparency = 319 - (200 + 118);
          weaponNameLabel.Text = weaponName;
          weaponNameLabel.TextColor3 = Color3.fromRGB(786 - (237 + 329), 88 + 132, 152 + 78);
          weaponNameLabel.TextSize = 17 - 7;
          weaponNameLabel.Font = Enum.Font.Gotham;
          weaponNameLabel.TextWrapped = true;
          weaponCardLoopState = 7 - 2;
        end
        if (weaponCardLoopState == (3 + 0)) then
          weaponImageLabel.ScaleType = Enum.ScaleType.Fit;
          weaponImageLabel.ZIndex = 14 + 0;
          weaponImageLabel.Parent = weaponCard;
          weaponNameLabel = Instance.new("TextLabel");
          weaponNameLabel.Size = UDim2.new(1 + 0, -(2 + 6), 0 - 0, 851 - (344 + 477));
          weaponNameLabel.Position = UDim2.new(1250 - (363 + 887), 6 - 2, 4 - 3, -(6 + 28));
          weaponCardLoopState = 1765 - (1188 + 573);
        end
        if ((1 + 1) == weaponCardLoopState) then
          Instance.new("UICorner", weaponCard).CornerRadius = UDim.new(0 - 0, 4 + 1);
          weaponImageLabel = Instance.new("ImageLabel");
          weaponImageLabel.Size = UDim2.new(1665 - (674 + 990), -8, 0 + 0, 27 + 37);
          weaponImageLabel.Position = UDim2.new(0 - 0, 1059 - (507 + 548), 1529 - (508 + 1021), 4 + 0);
          weaponImageLabel.BackgroundTransparency = 1;
          weaponImageLabel.Image = weaponImage;
          weaponCardLoopState = 840 - (289 + 548);
        end
      end
    end
  end
  refreshWeaponList();
  updateCosmeticTypeButtons();
  for cosmeticTypeIndex, cosmeticTypeName in ipairs({ "Skin", "Wrap", "Charm" }) do
    local cosmeticTypeLoopState = 0 + 0;
    local cosmeticTypeButton;
    while true do
      if (cosmeticTypeLoopState == (2 + 1)) then
        cosmeticTypeButton.MouseButton1Click:Connect(function()
          selectedCosmeticType = cosmeticTypeName;
          updateCosmeticTypeButtons();
          refreshCosmeticList();
        end);
        cosmeticTypeButtonEntries[#cosmeticTypeButtonEntries + (1502 - (251 + 1250))] = { ["name"] = cosmeticTypeName, ["btn"] = cosmeticTypeButton };
        break;
      end
      if ((2 - 1) == cosmeticTypeLoopState) then
        cosmeticTypeButton.Text = cosmeticTypeName;
        cosmeticTypeButton.TextColor3 = Color3.fromRGB(124 + 56, 83 + 97, 99 + 96);
        cosmeticTypeButton.TextSize = 1043 - (809 + 223);
        cosmeticTypeButton.Font = Enum.Font.GothamMedium;
        cosmeticTypeLoopState = 2 - 0;
      end
      if (cosmeticTypeLoopState == (0 - 0)) then
        cosmeticTypeButton = Instance.new("TextButton");
        cosmeticTypeButton.Size = UDim2.new(0 - 0, 1972 - (122 + 1782), 1 + 0, 0);
        cosmeticTypeButton.BackgroundColor3 = Color3.fromRGB(15 + 13, 646 - (14 + 603), 163 - (118 + 11));
        cosmeticTypeButton.BorderSizePixel = 0 + 0;
        cosmeticTypeLoopState = 2 - 1;
      end
      if (cosmeticTypeLoopState == 2) then
        cosmeticTypeButton.AutoButtonColor = false;
        cosmeticTypeButton.ZIndex = 13 + 0;
        cosmeticTypeButton.Parent = cosmeticTypeButtons;
        Instance.new("UICorner", cosmeticTypeButton).CornerRadius = UDim.new(0 + 0, 11 - 7);
        cosmeticTypeLoopState = 14 - 11;
      end
    end
  end
  updateCosmeticTypeButtons();
  weaponSearchBox:GetPropertyChangedSignal("Text"):Connect(refreshWeaponList);
  cosmeticSearchBox:GetPropertyChangedSignal("Text"):Connect(refreshCosmeticList);
end
do
  local settingsPage = tabPages["Settings"];
  local settingsRow = createRow(settingsPage, 950 - (551 + 398));
  local keybindSection, keybindContent = createSection(settingsRow, "Keybind", 1 + 0);
  local keybindButton = Instance.new("TextButton");
  keybindButton.Size = UDim2.new(1 + 0, 0 + 0, 0 - 0, 27 + 5);
  keybindButton.BackgroundColor3 = Color3.fromRGB(104 - 76, 66 - 37, 12 + 22);
  keybindButton.Text = config.ToggleKey;
  keybindButton.TextColor3 = accentColor;
  keybindButton.TextSize = 14;
  keybindButton.Font = Enum.Font.GothamBold;
  keybindButton.AutoButtonColor = false;
  keybindButton.LayoutOrder = 3 - 2;
  keybindButton.ZIndex = 297 - (242 + 42);
  keybindButton.Parent = keybindContent;
  Instance.new("UICorner", keybindButton).CornerRadius = UDim.new(0, 9 - 4);
  keybindButton.MouseButton1Click:Connect(function()
    if isMenuOpen then
      return;
    end
    isMenuOpen = true;
    keybindButton.Text = "Press key...";
    local keybindInputConnection;
    keybindInputConnection = guiService.InputBegan:Connect(function(keybindInput, keybindProcessed)
      if (keybindInput.UserInputType == Enum.UserInputType.Keyboard) then
        local keybindCaptureLoopState = 0 + 0;
        while true do
          if (keybindCaptureLoopState == (91 - (40 + 49))) then
            saveConfig();
            keybindInputConnection:Disconnect();
            break;
          end
          if (keybindCaptureLoopState == (0 - 0)) then
            config.ToggleKey = keybindInput.KeyCode.Name;
            toggleKeyCode = keybindInput.KeyCode;
            keybindCaptureLoopState = 3 - 2;
          end
          if (keybindCaptureLoopState == (491 - (99 + 391))) then
            keybindButton.Text = keybindInput.KeyCode.Name;
            isMenuOpen = false;
            keybindCaptureLoopState = 2 + 0;
          end
        end
      end
    end);
  end);
  local keybindSection, accentColorContent = createSection(settingsRow, "Accent Color", 2 + 0);
  local accentColorInput = Instance.new("TextBox");
  accentColorInput.Size = UDim2.new(1635 - (497 + 1137), 0 - 0, 0 - 0, 32 + 0);
  accentColorInput.BackgroundColor3 = Color3.fromRGB(17 + 11, 76 - 47, 1638 - (1032 + 572));
  accentColorInput.BorderSizePixel = 417 - (203 + 214);
  accentColorInput.PlaceholderText = "RGB or Hex";
  accentColorInput.Text = tostring(config.Accent[1818 - (568 + 1249)]) .. ", " .. tostring(config.Accent[2 + 0]) .. ", " .. tostring(config.Accent[3]);
  accentColorInput.TextColor3 = Color3.fromRGB(55 + 175, 552 - 322, 927 - 687);
  accentColorInput.TextSize = 1318 - (913 + 393);
  accentColorInput.Font = Enum.Font.Gotham;
  accentColorInput.ClearTextOnFocus = false;
  accentColorInput.LayoutOrder = 1404 - (1183 + 220);
  accentColorInput.ZIndex = 36 - 23;
  accentColorInput.Parent = accentColorContent;
  Instance.new("UICorner", accentColorInput).CornerRadius = UDim.new(0 - 0, 6 - 1);
  local accentInputPadding = Instance.new("UIPadding", accentColorInput);
  accentInputPadding.PaddingLeft = UDim.new(0 - 0, 418 - (269 + 141));
  createPrimaryButton(accentColorContent, "Apply", function()
    local accentApplyLoopState = 527 - (187 + 340);
    local accentInputText;
    local accentRed;
    local accentGreen;
    local accentBlue;
    while true do
      if (accentApplyLoopState == (0 - 0)) then
        accentInputText = accentColorInput.Text;
        accentRed, accentGreen, accentBlue = accentInputText:match("(%d+)%s*,%s*(%d+)%s*,%s*(%d+)");
        accentApplyLoopState = 1982 - (362 + 1619);
      end
      if (accentApplyLoopState == (1626 - (950 + 675))) then
        if (accentRed and accentGreen and accentBlue) then
          local rgbAccentLoopState = 0 + 0;
          while true do
            if (rgbAccentLoopState == (1180 - (216 + 963))) then
              saveConfig();
              return;
            end
            if (rgbAccentLoopState == 0) then
              accentColor = Color3.fromRGB(tonumber(accentRed), tonumber(accentGreen), tonumber(accentBlue));
              config.Accent = { tonumber(accentRed), tonumber(accentGreen), tonumber(accentBlue) };
              rgbAccentLoopState = 1 + 0;
            end
          end
        end
        if ((accentInputText:sub(1 + 0, 1602 - (635 + 966)) == "#") and (#accentInputText >= (6 + 1))) then
          local hexAccentLoopState = 42 - (5 + 37);
          local hexAccentParseState;
          local hexAccentText;
          local hexAccentValue;
          while true do
            if (hexAccentLoopState == (1 + 0)) then
              hexAccentValue = nil;
              while true do
                if (hexAccentParseState == (2 - 1)) then
                  if hexAccentValue then
                    local hexAccentConversionLoopState = 0 - 0;
                    local parsedAccentColor;
                    while true do
                      if (hexAccentConversionLoopState == (1 + 0)) then
                        config.Accent = { math.floor(parsedAccentColor.R * (120 + 135)), math.floor(parsedAccentColor.G * (529 - 274)), math.floor(parsedAccentColor.B * (631 - (365 + 11))) };
                        saveConfig();
                        break;
                      end
                      if ((0 + 0) == hexAccentConversionLoopState) then
                        local hexAccentConversionSubState = 0;
                        while true do
                          if (hexAccentConversionSubState == (0 - 0)) then
                            parsedAccentColor = Color3.fromRGB(bit32.rshift(bit32.band(hexAccentValue, 39956830 - 23245150), 12 + 4), bit32.rshift(bit32.band(hexAccentValue, 65809 - (318 + 211)), 8), bit32.band(hexAccentValue, 255));
                            accentColor = parsedAccentColor;
                            hexAccentConversionSubState = 4 - 3;
                          end
                          if (hexAccentConversionSubState == (1588 - (963 + 624))) then
                            hexAccentConversionLoopState = 925 - (837 + 87);
                            break;
                          end
                        end
                      end
                    end
                  end
                  break;
                end
                if (hexAccentParseState == (0 + 0)) then
                  hexAccentText = accentInputText:gsub("#", "");
                  hexAccentValue = tonumber(hexAccentText, 862 - (518 + 328));
                  hexAccentParseState = 1 + 0;
                end
              end
              break;
            end
            if (hexAccentLoopState == (0 - 0)) then
              hexAccentParseState = 0 - 0;
              hexAccentText = nil;
              hexAccentLoopState = 318 - (301 + 16);
            end
          end
        end
        break;
      end
    end
  end, 5 - 3);
  local mobileSettingsRow = createRow(settingsPage, 5 - 3);
  local keybindSection, mobileSectionContent = createSection(mobileSettingsRow, "Mobile", 2 - 1);
  local mobileMenuButtonTarget = nil;
  local mobileMenuInitialValue = config.MobileButton;
  createToggle(mobileSectionContent, "Mobile Menu Button", mobileMenuInitialValue, function(mobileMenuEnabled)
    config.MobileButton = mobileMenuEnabled;
    if mobileMenuButtonTarget then
      mobileMenuButtonTarget.Visible = mobileMenuEnabled;
    end
    saveConfig();
  end, 1 + 0);
  local keybindSection, dangerZoneContent = createSection(mobileSettingsRow, "Danger Zone", 2 + 0);
  createActionButton(dangerZoneContent, "Clear Saved Config", function()
    local clearConfigLoopState = 0 - 0;
    local clearConfigSubState;
    while true do
      if (clearConfigLoopState == 0) then
        clearConfigSubState = 0 + 0;
        while true do
          if (clearConfigSubState == (1 + 2)) then
            pcall(function()
              playerDataController.CurrentData:Replicate("CosmeticInventory");
              playerDataController.CurrentData:Replicate("WeaponInventory");
            end);
            showNotification("Config cleared!");
            break;
          end
          if (clearConfigSubState == (0 - 0)) then
            equippedCosmetics = {};
            config.Skins = false;
            clearConfigSubState = 1 + 0;
          end
          if (clearConfigSubState == (1 + 1)) then
            config.IndividualUnlocks = { ["Skin"] = {}, ["Wrap"] = {}, ["Charm"] = {} };
            pcall(function()
              if (delfile and isfile and isfile(configFileName)) then
                delfile(configFileName);
              elseif writefile then
                writefile(configFileName, "{}");
              end
            end);
            clearConfigSubState = 1022 - (829 + 190);
          end
          if ((3 - 2) == clearConfigSubState) then
            config.Wraps = false;
            config.Charms = false;
            clearConfigSubState = 2 - 0;
          end
        end
        break;
      end
    end
  end, 1);
  local function unloadScript()
    local unloadLoopState = 0 - 0;
    local unloadSubState;
    while true do
      if (0 == unloadLoopState) then
        unloadSubState = 260 - (197 + 63);
        while true do
          if (unloadSubState == 2) then
            _G.ApolloFreeUnload = nil;
            pcall(function()
              if screenGui then
                screenGui:Destroy();
              end
            end);
            unloadSubState = 7 - 4;
          end
          if (unloadSubState == (1 + 0)) then
            for cleanupIndex, cleanupCallback in ipairs(cleanupCallbacks) do
              pcall(cleanupCallback);
            end
            cleanupCallbacks = {};
            unloadSubState = 1 + 1;
          end
          if (unloadSubState == (1 + 2)) then
            pcall(function()
              if (playerDataController.CurrentData and playerDataController.CurrentData.Replicate) then
                local inventoryReplicateLoopState = 0 - 0;
                while true do
                  if (inventoryReplicateLoopState == (0 + 0)) then
                    playerDataController.CurrentData:Replicate("CosmeticInventory");
                    playerDataController.CurrentData:Replicate("WeaponInventory");
                    break;
                  end
                end
              end
            end);
            break;
          end
          if (unloadSubState == (0 + 0)) then
            if isBusy then
              return;
            end
            isBusy = true;
            unloadSubState = 1370 - (618 + 751);
          end
        end
        break;
      end
    end
  end
  _G.ApolloFreeUnload = unloadScript;
  createActionButton(dangerZoneContent, "Unload Script", unloadScript, 615 - (520 + 93));
  local mobileMenuButton = Instance.new("TextButton");
  mobileMenuButton.Size = UDim2.new(0 + 0, 346 - (259 + 17), 0 - 0, 32);
  mobileMenuButton.Position = UDim2.new(0, 1 + 15, 0, 36 + 64);
  mobileMenuButton.BackgroundColor3 = Color3.fromRGB(67 - 47, 21, 1531 - (396 + 1110));
  mobileMenuButton.Text = "MENU";
  mobileMenuButton.TextColor3 = accentColor;
  mobileMenuButton.TextSize = 603 - (396 + 195);
  mobileMenuButton.Font = Enum.Font.GothamBold;
  mobileMenuButton.AutoButtonColor = false;
  mobileMenuButton.Active = true;
  mobileMenuButton.Draggable = true;
  mobileMenuButton.Visible = config.MobileButton;
  mobileMenuButton.ZIndex = 58 - 38;
  mobileMenuButton.Parent = screenGui;
  Instance.new("UICorner", mobileMenuButton).CornerRadius = UDim.new(0 + 0, 1767 - (440 + 1321));
  mobileMenuButtonTarget = mobileMenuButton;
  mobileMenuButton.MouseButton1Click:Connect(function()
    local mobileMenuToggleLoopState = 1829 - (1059 + 770);
    while true do
      if (mobileMenuToggleLoopState == (0 - 0)) then
        mainWindow.Visible = not mainWindow.Visible;
        backgroundOverlay.Visible = mainWindow.Visible;
        break;
      end
    end
  end);
end
for tabButtonIndex, tabButtonEntry in ipairs(tabButtons) do
  if (tabButtonEntry.name == "Home") then
    local initialTabLoopState = 545 - (424 + 121);
    while true do
      if (initialTabLoopState == (1 + 1)) then
        activeTab = "Home";
        break;
      end
      if (initialTabLoopState == (976 - (230 + 746))) then
        tabButtonEntry.data.active = true;
        tabButtonEntry.btn.TextColor3 = accentColor;
        initialTabLoopState = 1348 - (641 + 706);
      end
      if (initialTabLoopState == (1 + 0)) then
        tabButtonEntry.underline.Visible = true;
        tabPages["Home"].Visible = true;
        initialTabLoopState = 442 - (249 + 191);
      end
    end
  end
end
guiService.InputBegan:Connect(function(globalInputObject, globalInputProcessed)
  local globalMenuInputLoopState = 48 - (39 + 9);
  while true do
    if (globalMenuInputLoopState == (266 - (38 + 228))) then
      if globalInputProcessed then
        return;
      end
      if isBusy then
        return;
      end
      globalMenuInputLoopState = 4 - 3;
    end
    if (globalMenuInputLoopState == (1 + 0)) then
      if isMenuOpen then
        return;
      end
      if (globalInputObject.KeyCode == toggleKeyCode) then
        local menuVisibilityLoopState = 0 - 0;
        while true do
          if (menuVisibilityLoopState == (1862 - (354 + 1508))) then
            mainWindow.Visible = not mainWindow.Visible;
            backgroundOverlay.Visible = mainWindow.Visible;
            break;
          end
        end
      end
      break;
    end
  end
end);
pcall(function()
  if (playerDataController.CurrentData and playerDataController.CurrentData.Replicate) then
    playerDataController.CurrentData:Replicate("WeaponInventory");
    playerDataController.CurrentData:Replicate("CosmeticInventory");
  end
end);

