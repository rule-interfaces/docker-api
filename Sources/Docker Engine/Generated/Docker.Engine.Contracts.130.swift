public import Docker_Engine_Types

extension Docker.Engine.Path.Services {
    public struct Create: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Services {
    public var create: Docker.Engine.Path.Services.Create { .init(contract: contract) }
}

extension Docker.Engine.Path.Services.Create {
    public func create(
        name: String? = nil,
        labels: [String: String]? = nil,
        taskTemplate: Docker.Engine.TaskSpec? = nil,
        mode: DockerEngineContracts.API.Services.Create.Request.Create.Mode? = nil,
        updateConfig: DockerEngineContracts.API.Services.Create.Request.Create.UpdateConfig? = nil,
        rollbackConfig: DockerEngineContracts.API.Services.Create.Request.Create.RollbackConfig? = nil,
        networks: [Docker.Engine.NetworkAttachmentConfig]? = nil,
        endpointSpec: Docker.Engine.EndpointSpec? = nil,
        xRegistryAuth: String? = nil
    ) async throws(Docker.Engine.Failure) -> Docker.Engine.ServiceCreateResponse {
        try await self.contract.services.create.create(
            DockerEngineContracts.API.Services.Create.Request.CreateHeaders(xRegistryAuth: xRegistryAuth),
            DockerEngineContracts.API.Services.Create.Request.Create(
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
