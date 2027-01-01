public import Docker_Engine_Types
public import JSON

extension Docker.Engine.Path.Containers {
    public struct Create: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Containers {
    public var create: Docker.Engine.Path.Containers.Create { .init(contract: contract) }
}

extension Docker.Engine.Path.Containers.Create {
    public func create(
        name: String? = nil,
        platform: String? = nil,
        hostname: String? = nil,
        domainname: String? = nil,
        user: String? = nil,
        attachStdin: Bool? = nil,
        attachStdout: Bool? = nil,
        attachStderr: Bool? = nil,
        exposedPorts: [String: JSON]? = nil,
        tty: Bool? = nil,
        openStdin: Bool? = nil,
        stdinOnce: Bool? = nil,
        env: [String]? = nil,
        cmd: [String]? = nil,
        healthcheck: Docker.Engine.HealthConfig? = nil,
        argsEscaped: Bool? = nil,
        image: String? = nil,
        volumes: [String: JSON]? = nil,
        workingDir: String? = nil,
        entrypoint: [String]? = nil,
        networkDisabled: Bool? = nil,
        onBuild: [String]? = nil,
        labels: [String: String]? = nil,
        stopSignal: String? = nil,
        stopTimeout: Int64? = nil,
        shell: [String]? = nil,
        hostConfig: Docker.Engine.HostConfig? = nil,
        networkingConfig: Docker.Engine.NetworkingConfig? = nil
    ) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerCreateResponse {
        try await self.contract.containers.create.create(
            DockerEngineContracts.API.Containers.Create.Request.CreateQuery(name: name, platform: platform),
            DockerEngineContracts.API.Containers.Create.Request.Create(
                hostname: hostname,
                domainname: domainname,
                user: user,
                attachStdin: attachStdin,
                attachStdout: attachStdout,
                attachStderr: attachStderr,
                exposedPorts: exposedPorts,
                tty: tty,
                openStdin: openStdin,
                stdinOnce: stdinOnce,
                env: env,
                cmd: cmd,
                healthcheck: healthcheck,
                argsEscaped: argsEscaped,
                image: image,
                volumes: volumes,
                workingDir: workingDir,
                entrypoint: entrypoint,
                networkDisabled: networkDisabled,
                onBuild: onBuild,
                labels: labels,
                stopSignal: stopSignal,
                stopTimeout: stopTimeout,
                shell: shell,
                hostConfig: hostConfig,
                networkingConfig: networkingConfig
            )
        )
    }
}
