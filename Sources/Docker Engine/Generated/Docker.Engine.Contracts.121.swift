public import Docker_Engine_Types

extension Docker.Engine.Path.Nodes {
    public struct Item: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Nodes {
    public func callAsFunction(_ id: String) -> Docker.Engine.Path.Nodes.Item { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Nodes.Item {
    public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.Node { try await self.contract.nodes.get(id: self.id) }

    public func delete(force: Bool? = nil) async throws(Docker.Engine.Failure) { try await self.contract.nodes.delete(id: self.id, DockerEngineContracts.API.Nodes.Request.DeleteQuery(force: force)) }

    public func update(
        version: Int64,
        name: String? = nil,
        labels: [String: String]? = nil,
        role: DockerEngineContracts.API.Nodes.Request.Update.Role? = nil,
        availability: DockerEngineContracts.API.Nodes.Request.Update.Availability? = nil
    ) async throws(Docker.Engine.Failure) {
        try await self.contract.nodes.update(
            id: self.id,
            DockerEngineContracts.API.Nodes.Request.UpdateQuery(version: version),
            DockerEngineContracts.API.Nodes.Request.Update(name: name, labels: labels, role: role, availability: availability)
        )
    }
}
