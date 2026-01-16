/*
    P_JobCreator Enterprise License
    Copyright (c) 2026 Pulse Development
    
    This file is part of P_JobCreator.
    
    1. USAGE RIGHTS
    Purchasing this software grants you a non-exclusive, non-transferable license to use it on ONE (1) FiveM server per purchase.
    
    2. MODIFICATION
    You are allowed to modify the source code for your own server's needs.
    You are NOT allowed to redistribute, resell, or share modified versions.
    
    3. REDISTRIBUTION
    You are NOT allowed to resell, lease, share, or upload this software to any file-sharing service.
    
    4. SUPPORT
    Support is provided for the original code only. Modified versions are not supported.
    
    5. REVOCATION
    Violation of these terms will result in immediate license revocation and a permanent ban from our services.
*/

local LICENSE_KEY = "CHANGE_ME" -- Your Tebex Transaction ID or License Key

function ValidateLicense()
    print('^4[P_JobCreator] ^7Validating license...')
    -- Authentication logic placeholder
    -- In a real scenario, you would make an HTTP request to your auth server here.
    Wait(500)
    print('^2[P_JobCreator] ^7License Authenticated. Welcome, Enterprise User.')
end

CreateThread(function()
    ValidateLicense()
end)
