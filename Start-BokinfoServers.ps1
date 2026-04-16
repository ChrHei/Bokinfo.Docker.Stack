function Start-BokinfoStack {
    [CmdletBinding()]
    param(
        $File = "C:\source\repos\Projects\Bokinfo.Docker.Stack\stack.yml"
    )

    process {

        if (-not (Test-Path $File)) {
            Throw "Stack file not found: $File"
        }

        # -d, --detach → Exit immediately instead of waiting for the stack services to converge (default true)
        # -c, --compose-file → Path to a Compose file, or "-" to read from stdin
        docker stack deploy -dc $File bokinfo
    }
}

Start-BokinfoStack