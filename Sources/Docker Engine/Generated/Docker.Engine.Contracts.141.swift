public import Docker_Engine_Types

extension Docker.Engine.Path.Configs {
    public struct Item: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Configs {
    public func callAsFunction(_ id: String) -> Docker.Engine.Path.Configs.Item { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Configs.Item {
    public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.Config { try await self.contract.configs.get(id: self.id) }

    public func delete() async throws(Docker.Engine.Failure) { try await self.contract.configs.delete(id: self.id) }

    public func update(version: Int64, name: String? = nil, labels: [String: String]? = nil, data: String? = nil, templating: Docker.Engine.Driver? = nil) async throws(Docker.Engine.Failure) {
        try await self.contract.configs.update(
            id: self.id,
            DockerEngineContracts.API.Configs.Request.UpdateQuery(version: version),
            DockerEngineContracts.API.Configs.Request.Update(name: name, labels: labels, data: data, templating: templating)
        )
    }
}
