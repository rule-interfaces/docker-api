public import Docker_Engine_Types
public import JSON

extension Docker.Engine.Path {
    public struct Commit: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var commit: Docker.Engine.Path.Commit { .init(contract: contract) }
}

extension Docker.Engine.Path.Commit {
    public func create(
        container: String? = nil,
        repo: String? = nil,
        tag: String? = nil,
        comment: String? = nil,
        author: String? = nil,
        pause: Bool? = nil,
        changes: String? = nil,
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
        shell: [String]? = nil
    ) async throws(Docker.Engine.Failure) -> Docker.Engine.IDResponse {
        try await self.contract.commit.create(
            DockerEngineContracts.API.Commit.Request.CreateQuery(container: container, repo: repo, tag: tag, comment: comment, author: author, pause: pause, changes: changes),
            DockerEngineContracts.API.Commit.Request.Create(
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
                shell: shell
            )
        )
    }
}
