RegisterCommand('rpcoords', function()
    local giocatore = PlayerPedId()
    local posizione = GetEntityCoords(giocatore)
    local orientamento = GetEntityHeading(giocatore)

    print(('[RP Coords] vector4(%.2f, %.2f, %.2f, %.2f)'):format(
        posizione.x, posizione.y, posizione.z, orientamento
    ))
end, false)

RegisterCommand('rpwaypoint', function()
    local segnaposto = GetFirstBlipInfoId(8)

    if not DoesBlipExist(segnaposto) then
        print('[RP Coords] Nessun segnaposto impostato.')
        return
    end

    local posizione = GetBlipInfoIdCoord(segnaposto)
    print(('[RP Coords] Segnaposto: vector3(%.2f, %.2f, %.2f)'):format(
        posizione.x, posizione.y, posizione.z
    ))
end, false)
