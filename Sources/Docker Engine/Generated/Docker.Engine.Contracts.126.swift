public import Docker_Engine_Types

extension Docker.Engine.Path.Swarm {
    public struct Update: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Swarm {
    public var update: Docker.Engine.Path.Swarm.Update { .init(contract: contract) }
}

extension Docker.Engine.Path.Swarm.Update {
    public func create(
        version: Int64,
        rotateWorkerToken: Bool? = nil,
        rotateManagerToken: Bool? = nil,
        rotateManagerUnlockKey: Bool? = nil,
        name: String? = nil,
        labels: [String: String]? = nil,
        orchestration: DockerEngineContracts.API.Swarm.Update.Request.Create.Orchestration? = nil,
        raft: DockerEngineContracts.API.Swarm.Update.Request.Create.Raft? = nil,
        dispatcher: DockerEngineContracts.API.Swarm.Update.Request.Create.Dispatcher? = nil,
        caConfig: DockerEngineContracts.API.Swarm.Update.Request.Create.CAConfig? = nil,
        encryptionConfig: DockerEngineContracts.API.Swarm.Update.Request.Create.EncryptionConfig? = nil,
        taskDefaults: DockerEngineContracts.API.Swarm.Update.Request.Create.TaskDefaults? = nil
    ) async throws(Docker.Engine.Failure) {
        try await self.contract.swarm.update.create(
            DockerEngineContracts.API.Swarm.Update.Request.CreateQuery(
                version: version,
                rotateWorkerToken: rotateWorkerToken,
                rotateManagerToken: rotateManagerToken,
                rotateManagerUnlockKey: rotateManagerUnlockKey
            ),
            DockerEngineContracts.API.Swarm.Update.Request.Create(
                name: name,
                labels: labels,
                orchestration: orchestration,
                raft: raft,
                dispatcher: dispatcher,
                caConfig: caConfig,
                encryptionConfig: encryptionConfig,
                taskDefaults: taskDefaults
            )
        )
    }
}
