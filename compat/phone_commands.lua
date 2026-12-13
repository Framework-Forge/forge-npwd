if IsDuplicityVersion() then
    local function consoleOnly(source) return source == 0 end
    pr_lib.addCommand('forge-npwd-debug-dump', {
        help = 'Gerar diagnostico do telefone no console', access = 'admin',
        restricted = true, ace = 'command.forge-npwd-debug-dump',
        canAccess = consoleOnly, suggestionAccess = consoleOnly,
    }, function(source)
        if consoleOnly(source) then TriggerEvent('forge-npwd:internal:debugDump', source) end
    end)
else
    local registered = false
    AddEventHandler('forge-npwd:internal:registerPhoneCommands', function(name)
        if registered or type(name) ~= 'string' or name == '' then return end
        registered = true
        pr_lib.addCommand(name, { help = 'Abrir ou fechar o telefone' }, function()
            TriggerEvent('forge-npwd:internal:togglePhone')
        end)
        pr_lib.addCommand('phone:restart', { help = 'Recarregar o proprio telefone' }, function()
            TriggerEvent('forge-npwd:internal:restartPhone')
        end)
    end)
end
