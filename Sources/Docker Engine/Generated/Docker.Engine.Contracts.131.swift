public import Docker_Engine_Types

extension Docker.Engine.Path.Services {
    public struct Item: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Services {
    public func callAsFunction(_ id: String) -> Docker.Engine.Path.Services.Item { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Services.Item {
    public func get(insertDefaults: Bool? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.Service {
        try await self.contract.services.get(id: self.id, DockerEngineContracts.API.Services.Request.GetQuery(insertDefaults: insertDefaults))
    }

    public func delete() async throws(Docker.Engine.Failure) { try await self.contract.services.delete(id: self.id) }

    public func update(
        version: Int64,
        registryAuthFrom: DockerEngineContracts.API.Services.Request.UpdateQuery.RegistryAuthFrom? = nil,
        rollback: String? = nil,
        name: String? = nil,
        labels: [String: String]? = nil,
        taskTemplate: Docker.Engine.TaskSpec? = nil,
        mode: DockerEngineContracts.API.Services.Request.Update.Mode? = nil,
        updateConfig: DockerEngineContracts.API.Services.Request.Update.UpdateConfig? = nil,
        rollbackConfig: DockerEngineContracts.API.Services.Request.Update.RollbackConfig? = nil,
        networks: [Docker.Engine.NetworkAttachmentConfig]? = nil,
        endpointSpec: Docker.Engine.EndpointSpec? = nil,
        xRegistryAuth: String? = nil
    ) async throws(Docker.Engine.Failure) -> Docker.Engine.ServiceUpdateResponse {
        try await self.contract.services.update(
            id: self.id,
            DockerEngineContracts.API.Services.Request.UpdateQuery(version: version, registryAuthFrom: registryAuthFrom, rollback: rollback),
            DockerEngineContracts.API.Services.Request.UpdateHeaders(xRegistryAuth: xRegistryAuth),
            DockerEngineContracts.API.Services.Request.Update(
                name: name,
                labels: labels,
                taskTemplate: taskTemplate,
                mode: mode,
                updateConfig: updateConfig,
                rollbackConfig: rollbackConfig,
                networks: networks,
                endpointSpec: endpointSpec
            )
        )
    }
}
