public import Docker_Engine_Types

extension Docker.Engine.Path.Images {
    public struct Item: Sendable {
        package let contract: DockerEngineContracts.API
        package let name: String
    }
}

extension Docker.Engine.Path.Images {
    public func callAsFunction(_ name: String) -> Docker.Engine.Path.Images.Item { .init(contract: contract, name: name) }
}

extension Docker.Engine.Path.Images.Item {
    public func push(xRegistryAuth: String, tag: String? = nil, platform: String? = nil) async throws(Docker.Engine.Failure) {
        try await self.contract.images.push(
            name: self.name,
            DockerEngineContracts.API.Images.Request.PushQuery(tag: tag, platform: platform),
            DockerEngineContracts.API.Images.Request.PushHeaders(xRegistryAuth: xRegistryAuth)
        )
    }

    public func tag(repo: String? = nil, tag: String? = nil) async throws(Docker.Engine.Failure) {
        try await self.contract.images.tag(name: self.name, DockerEngineContracts.API.Images.Request.TagQuery(repo: repo, tag: tag))
    }

    public func delete(force: Bool? = nil, noprune: Bool? = nil, platforms: [String]? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.ImageDeleteResponseItem] {
        try await self.contract.images.delete(name: self.name, DockerEngineContracts.API.Images.Request.DeleteQuery(force: force, noprune: noprune, platforms: platforms))
    }
}
