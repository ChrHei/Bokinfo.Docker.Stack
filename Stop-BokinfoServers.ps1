function Stop-BokinfoStack()
{
    [CmdletBinding()]
    param()

    docker stack rm bokinfo
}

Stop-BokinfoStack