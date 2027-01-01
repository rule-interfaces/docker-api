public import Docker_Engine_Types

extension Docker.Engine.Path.Secrets {
    public struct Item: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Secrets {
    public func callAsFunction(_ id: String) -> Docker.Engine.Path.Secrets.Item { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Secrets.Item {
    public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.Secret { try await self.contract.secrets.get(id: self.id) }

    public func delete() async throws(Docker.Engine.Failure) { try await self.contract.secrets.delete(id: self.id) }

    public func update(
        version: Int64,
        name: String? = nil,
        labels: [String: String]? = nil,
        data: String? = nil,
        driver: Docker.Engine.Driver? = nil,
        templating: Docker.Engine.Driver? = nil
    ) async throws(Docker.Engine.Failure) {
        try await self.contract.secrets.update(
            id: self.id,
            DockerEngineContracts.API.Secrets.Request.UpdateQuery(version: version),
            DockerEngineContracts.API.Secrets.Request.Update(name: name, labels: labels, data: data, driver: driver, templating: templating)
        )
    }
}
