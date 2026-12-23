BeforeAll {
    $script = "$PSScriptRoot/../src/tasks/RetentionLease/run.ps1"

    $env:SYSTEM_ACCESSTOKEN = 'test-token'
    $env:SYSTEM_DEFINITIONID = '7'
    $env:BUILD_REQUESTEDFORID = 'user-id'
    $env:BUILD_BUILDID = '123'
    $env:SYSTEM_COLLECTIONURI = 'https://dev.azure.test/org/'
    $env:SYSTEM_TEAMPROJECT = 'project'
}

Describe 'run.ps1' {
    BeforeEach {
        Mock Invoke-RestMethod { [pscustomobject]@{ value = @([pscustomobject]@{ leaseId = 42 }) } }
    }

    It 'posts to the retention leases endpoint with the access token' {
        & $script -DaysValid 30

        Should -Invoke Invoke-RestMethod -Times 1 -Exactly -ParameterFilter {
            $Method -eq 'POST' -and
            $Uri -eq 'https://dev.azure.test/org/project/_apis/build/retention/leases?api-version=6.0-preview.1' -and
            $Headers.Authorization -eq 'Bearer test-token'
        }
    }

    It 'requests a lease for the current run' {
        & $script -DaysValid 30

        Should -Invoke Invoke-RestMethod -ParameterFilter {
            $lease = ($Body | ConvertFrom-Json)[0]
            $lease.daysValid -eq 30 -and
            $lease.definitionId -eq '7' -and
            $lease.ownerId -eq 'User:user-id' -and
            $lease.runId -eq '123' -and
            $lease.protectPipeline -eq $false
        }
    }

    It 'sets the lease id as an output variable' {
        $output = & $script -DaysValid 30

        $output | Should -Be '##vso[task.setvariable variable=newLeaseId;isOutput=true]42'
    }
}
