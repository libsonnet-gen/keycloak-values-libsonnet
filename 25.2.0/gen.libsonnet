{
  auth: {
    // Keycloak administrator password for the new user
    //
    // Default: `""`
    withAdminPassword(adminPassword): { auth+: { adminPassword: adminPassword } },
    // Keycloak administrator user
    //
    // Default: `"user"`
    withAdminUser(adminUser): { auth+: { adminUser: adminUser } },
    // Additional custom annotations for Keycloak auth secret object
    withAnnotations(annotations): { auth+: { annotations: annotations } },
    // Additional custom annotations for Keycloak auth secret object
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { auth+: { annotations+: annotations } },
    // Existing secret containing Keycloak admin password
    //
    // Default: `""`
    withExistingSecret(existingSecret): { auth+: { existingSecret: existingSecret } },
    // Key where the Keycloak admin password is being stored inside the existing secret.
    //
    // Default: `""`
    withPasswordSecretKey(passwordSecretKey): { auth+: { passwordSecretKey: passwordSecretKey } },
  },
  autoscaling: {
    hpa: {
      behavior: {
        scaleDown: {
          // Transforms each element using the function f.
          mapPolicies(f): { autoscaling+: { hpa+: { behavior+: { scaleDown+: { policies: std.map(f, super.policies) } } } } },
          // Helpers to construct a single item of `policies`.
          //
          // [array] HPA scaling policies when scaling down
          policies: {
            // Default: `300`
            withPeriodSeconds(periodSeconds): { periodSeconds: periodSeconds },
            // Default: `"Pods"`
            withType(type): { type: type },
            // Default: `1`
            withValue(value): { value: value },
          },
          // [array] HPA scaling policies when scaling down
          withPolicies(policies): { autoscaling+: { hpa+: { behavior+: { scaleDown+: { policies: if std.isArray(v=policies) then policies else [policies] } } } } },
          // [array] HPA scaling policies when scaling down
          //
          // **Note:** This function appends passed data to existing values
          withPoliciesMixin(policies): { autoscaling+: { hpa+: { behavior+: { scaleDown+: { policies+: if std.isArray(v=policies) then policies else [policies] } } } } },
          // The priority of policies that the autoscaler will apply when scaling down
          //
          // Default: `"Max"`
          withSelectPolicy(selectPolicy): { autoscaling+: { hpa+: { behavior+: { scaleDown+: { selectPolicy: selectPolicy } } } } },
          // The number of seconds for which past recommendations should be considered while scaling down
          //
          // Default: `300`
          withStabilizationWindowSeconds(stabilizationWindowSeconds): { autoscaling+: { hpa+: { behavior+: { scaleDown+: { stabilizationWindowSeconds: stabilizationWindowSeconds } } } } },
        },
        scaleUp: {
          // Transforms each element using the function f.
          mapPolicies(f): { autoscaling+: { hpa+: { behavior+: { scaleUp+: { policies: std.map(f, super.policies) } } } } },
          // [array] HPA scaling policies when scaling up
          withPolicies(policies): { autoscaling+: { hpa+: { behavior+: { scaleUp+: { policies: if std.isArray(v=policies) then policies else [policies] } } } } },
          // [array] HPA scaling policies when scaling up
          //
          // **Note:** This function appends passed data to existing values
          withPoliciesMixin(policies): { autoscaling+: { hpa+: { behavior+: { scaleUp+: { policies+: if std.isArray(v=policies) then policies else [policies] } } } } },
          // The priority of policies that the autoscaler will apply when scaling up
          //
          // Default: `"Max"`
          withSelectPolicy(selectPolicy): { autoscaling+: { hpa+: { behavior+: { scaleUp+: { selectPolicy: selectPolicy } } } } },
          // The number of seconds for which past recommendations should be considered while scaling up
          //
          // Default: `120`
          withStabilizationWindowSeconds(stabilizationWindowSeconds): { autoscaling+: { hpa+: { behavior+: { scaleUp+: { stabilizationWindowSeconds: stabilizationWindowSeconds } } } } },
        },
        withScaleDown(scaleDown): { autoscaling+: { hpa+: { behavior+: { scaleDown: scaleDown } } } },
        // **Note:** This function merges passed data with existing values
        withScaleDownMixin(scaleDown): { autoscaling+: { hpa+: { behavior+: { scaleDown+: scaleDown } } } },
        withScaleUp(scaleUp): { autoscaling+: { hpa+: { behavior+: { scaleUp: scaleUp } } } },
        // **Note:** This function merges passed data with existing values
        withScaleUpMixin(scaleUp): { autoscaling+: { hpa+: { behavior+: { scaleUp+: scaleUp } } } },
      },
      withBehavior(behavior): { autoscaling+: { hpa+: { behavior: behavior } } },
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { autoscaling+: { hpa+: { behavior+: behavior } } },
      // Enable HPA for Keycloak pods
      //
      // Default: `false`
      withEnabled(enabled): { autoscaling+: { hpa+: { enabled: enabled } } },
      // Maximum number of Keycloak replicas
      //
      // Default: `11`
      withMaxReplicas(maxReplicas): { autoscaling+: { hpa+: { maxReplicas: maxReplicas } } },
      // Minimum number of Keycloak replicas
      //
      // Default: `1`
      withMinReplicas(minReplicas): { autoscaling+: { hpa+: { minReplicas: minReplicas } } },
      // Target CPU utilization percentage
      //
      // Default: `""`
      withTargetCPU(targetCPU): { autoscaling+: { hpa+: { targetCPU: targetCPU } } },
      // Target Memory utilization percentage
      //
      // Default: `""`
      withTargetMemory(targetMemory): { autoscaling+: { hpa+: { targetMemory: targetMemory } } },
    },
    vpa: {
      // Transforms each element using the function f.
      mapControlledResources(f): { autoscaling+: { vpa+: { controlledResources: std.map(f, super.controlledResources) } } },
      updatePolicy: {
        // Autoscaling update policy
        //
        // Default: `"Auto"`
        withUpdateMode(updateMode): { autoscaling+: { vpa+: { updatePolicy+: { updateMode: updateMode } } } },
      },
      // Annotations for VPA resource
      withAnnotations(annotations): { autoscaling+: { vpa+: { annotations: annotations } } },
      // Annotations for VPA resource
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { autoscaling+: { vpa+: { annotations+: annotations } } },
      // VPA List of resources that the vertical pod autoscaler can control. Defaults to cpu and memory
      withControlledResources(controlledResources): { autoscaling+: { vpa+: { controlledResources: if std.isArray(v=controlledResources) then controlledResources else [controlledResources] } } },
      // VPA List of resources that the vertical pod autoscaler can control. Defaults to cpu and memory
      //
      // **Note:** This function appends passed data to existing values
      withControlledResourcesMixin(controlledResources): { autoscaling+: { vpa+: { controlledResources+: if std.isArray(v=controlledResources) then controlledResources else [controlledResources] } } },
      // Enable VPA for Keycloak pods
      //
      // Default: `false`
      withEnabled(enabled): { autoscaling+: { vpa+: { enabled: enabled } } },
      // VPA Max allowed resources for the pod
      withMaxAllowed(maxAllowed): { autoscaling+: { vpa+: { maxAllowed: maxAllowed } } },
      // VPA Max allowed resources for the pod
      //
      // **Note:** This function merges passed data with existing values
      withMaxAllowedMixin(maxAllowed): { autoscaling+: { vpa+: { maxAllowed+: maxAllowed } } },
      // VPA Min allowed resources for the pod
      withMinAllowed(minAllowed): { autoscaling+: { vpa+: { minAllowed: minAllowed } } },
      // VPA Min allowed resources for the pod
      //
      // **Note:** This function merges passed data with existing values
      withMinAllowedMixin(minAllowed): { autoscaling+: { vpa+: { minAllowed+: minAllowed } } },
      withUpdatePolicy(updatePolicy): { autoscaling+: { vpa+: { updatePolicy: updatePolicy } } },
      // **Note:** This function merges passed data with existing values
      withUpdatePolicyMixin(updatePolicy): { autoscaling+: { vpa+: { updatePolicy+: updatePolicy } } },
    },
    withHpa(hpa): { autoscaling+: { hpa: hpa } },
    // **Note:** This function merges passed data with existing values
    withHpaMixin(hpa): { autoscaling+: { hpa+: hpa } },
    withVpa(vpa): { autoscaling+: { vpa: vpa } },
    // **Note:** This function merges passed data with existing values
    withVpaMixin(vpa): { autoscaling+: { vpa+: vpa } },
  },
  cache: {
    // Path to the file from which cache configuration should be loaded from
    //
    // Default: `"cache-ispn.xml"`
    withConfigFile(configFile): { cache+: { configFile: configFile } },
    // Switch to enable or disable the Keycloak distributed cache for kubernetes.
    //
    // Default: `true`
    withEnabled(enabled): { cache+: { enabled: enabled } },
    // Cache stack to use
    //
    // Default: `"jdbc-ping"`
    withStack(stack): { cache+: { stack: stack } },
    // Create a headless service used for ispn containing the app version
    //
    // Default: `false`
    withUseHeadlessServiceWithAppVersion(useHeadlessServiceWithAppVersion): { cache+: { useHeadlessServiceWithAppVersion: useHeadlessServiceWithAppVersion } },
  },
  // Values of the `common` subchart.
  common: {
    // Default: `"common-chart"`
    withExampleValue(exampleValue): { common+: { exampleValue: exampleValue } },
  },
  containerPorts: {
    // Keycloak HTTP container port
    //
    // Default: `8080`
    withHttp(http): { containerPorts+: { http: http } },
    // Keycloak HTTPS container port
    //
    // Default: `8443`
    withHttps(https): { containerPorts+: { https: https } },
    // Keycloak management container port
    //
    // Default: `9000`
    withManagement(management): { containerPorts+: { management: management } },
  },
  containerSecurityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapDrop(f): { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
      // List of capabilities to be dropped
      withDrop(drop): { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
      // List of capabilities to be dropped
      //
      // **Note:** This function appends passed data to existing values
      withDropMixin(drop): { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
    },
    seccompProfile: {
      // Set container's Security Context seccomp profile
      //
      // Default: `"RuntimeDefault"`
      withType(type): { containerSecurityContext+: { seccompProfile+: { type: type } } },
    },
    // Set container's Security Context allowPrivilegeEscalation
    //
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    withCapabilities(capabilities): { containerSecurityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { containerSecurityContext+: { capabilities+: capabilities } },
    // Enabled containers' Security Context
    //
    // Default: `true`
    withEnabled(enabled): { containerSecurityContext+: { enabled: enabled } },
    // Set container's Security Context privileged
    //
    // Default: `false`
    withPrivileged(privileged): { containerSecurityContext+: { privileged: privileged } },
    // Set container's Security Context readOnlyRootFilesystem
    //
    // Default: `true`
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
    // Set containers' Security Context runAsGroup
    //
    // Default: `1001`
    withRunAsGroup(runAsGroup): { containerSecurityContext+: { runAsGroup: runAsGroup } },
    // Set container's Security Context runAsNonRoot
    //
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } },
    // Set containers' Security Context runAsUser
    //
    // Default: `1001`
    withRunAsUser(runAsUser): { containerSecurityContext+: { runAsUser: runAsUser } },
    // [object,nullable] Set SELinux options in container
    withSeLinuxOptions(seLinuxOptions): { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } },
    // [object,nullable] Set SELinux options in container
    //
    // **Note:** This function merges passed data with existing values
    withSeLinuxOptionsMixin(seLinuxOptions): { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } },
    withSeccompProfile(seccompProfile): { containerSecurityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { containerSecurityContext+: { seccompProfile+: seccompProfile } },
  },
  defaultInitContainers: {
    prepareWriteDirs: {
      containerSecurityContext: {
        capabilities: {
          // Transforms each element using the function f.
          mapDrop(f): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          // List of capabilities to be dropped in "prepare-write-dirs" init-containers
          withDrop(drop): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // List of capabilities to be dropped in "prepare-write-dirs" init-containers
          //
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        seccompProfile: {
          // Set seccomp profile in "prepare-write-dirs" init-containers
          //
          // Default: `"RuntimeDefault"`
          withType(type): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext+: { seccompProfile+: { type: type } } } } },
        },
        // Set allowPrivilegeEscalation in "prepare-write-dirs" init-containers' Security Context
        //
        // Default: `false`
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        withCapabilities(capabilities): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext+: { capabilities: capabilities } } } },
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext+: { capabilities+: capabilities } } } },
        // Enabled "prepare-write-dirs" init-containers' Security Context
        //
        // Default: `true`
        withEnabled(enabled): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext+: { enabled: enabled } } } },
        // Set privileged in "prepare-write-dirs" init-containers' Security Context
        //
        // Default: `false`
        withPrivileged(privileged): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext+: { privileged: privileged } } } },
        // Set readOnlyRootFilesystem in "prepare-write-dirs" init-containers' Security Context
        //
        // Default: `true`
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        // Set runAsGroup in "prepare-write-dirs" init-containers' Security Context
        //
        // Default: `1001`
        withRunAsGroup(runAsGroup): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext+: { runAsGroup: runAsGroup } } } },
        // Set runAsNonRoot in "prepare-write-dirs" init-containers' Security Context
        //
        // Default: `true`
        withRunAsNonRoot(runAsNonRoot): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // Set runAsUser in "prepare-write-dirs" init-containers' Security Context
        //
        // Default: `1001`
        withRunAsUser(runAsUser): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext+: { runAsUser: runAsUser } } } },
        // [object,nullable] Set SELinux options in "prepare-write-dirs" init-containers
        withSeLinuxOptions(seLinuxOptions): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } } },
        // [object,nullable] Set SELinux options in "prepare-write-dirs" init-containers
        //
        // **Note:** This function merges passed data with existing values
        withSeLinuxOptionsMixin(seLinuxOptions): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } } },
        withSeccompProfile(seccompProfile): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } } },
      },
      withContainerSecurityContext(containerSecurityContext): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext: containerSecurityContext } } },
      // **Note:** This function merges passed data with existing values
      withContainerSecurityContextMixin(containerSecurityContext): { defaultInitContainers+: { prepareWriteDirs+: { containerSecurityContext+: containerSecurityContext } } },
      // Enable init container that copies writable directories to an empty dir
      //
      // Default: `true`
      withEnabled(enabled): { defaultInitContainers+: { prepareWriteDirs+: { enabled: enabled } } },
      // Set Keycloak "prepare-write-dirs" init container requests and limits for different resources like CPU or memory (essential for production workloads)
      withResources(resources): { defaultInitContainers+: { prepareWriteDirs+: { resources: resources } } },
      // Set Keycloak "prepare-write-dirs" init container requests and limits for different resources like CPU or memory (essential for production workloads)
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { defaultInitContainers+: { prepareWriteDirs+: { resources+: resources } } },
      // Set Keycloak "prepare-write-dirs" init container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if defaultInitContainers.prepareWriteDirs.resources is set (defaultInitContainers.prepareWriteDirs.resources is recommended for production).
      //
      // Default: `"nano"`
      withResourcesPreset(resourcesPreset): { defaultInitContainers+: { prepareWriteDirs+: { resourcesPreset: resourcesPreset } } },
    },
    withPrepareWriteDirs(prepareWriteDirs): { defaultInitContainers+: { prepareWriteDirs: prepareWriteDirs } },
    // **Note:** This function merges passed data with existing values
    withPrepareWriteDirsMixin(prepareWriteDirs): { defaultInitContainers+: { prepareWriteDirs+: prepareWriteDirs } },
  },
  diagnosticMode: {
    // Transforms each element using the function f.
    mapArgs(f): { diagnosticMode+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { diagnosticMode+: { command: std.map(f, super.command) } },
    // Args to override all containers in the chart release
    withArgs(args): { diagnosticMode+: { args: if std.isArray(v=args) then args else [args] } },
    // Args to override all containers in the chart release
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { diagnosticMode+: { args+: if std.isArray(v=args) then args else [args] } },
    // Command to override all containers in the chart release
    withCommand(command): { diagnosticMode+: { command: if std.isArray(v=command) then command else [command] } },
    // Command to override all containers in the chart release
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { diagnosticMode+: { command+: if std.isArray(v=command) then command else [command] } },
    // Enable diagnostic mode (all probes will be disabled and the command will be overridden)
    //
    // Default: `false`
    withEnabled(enabled): { diagnosticMode+: { enabled: enabled } },
  },
  externalDatabase: {
    // Additional custom annotations for external database secret object
    withAnnotations(annotations): { externalDatabase+: { annotations: annotations } },
    // Additional custom annotations for external database secret object
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { externalDatabase+: { annotations+: annotations } },
    // Keycloak database name
    //
    // Default: `"bitnami_keycloak"`
    withDatabase(database): { externalDatabase+: { database: database } },
    // Name of an existing secret resource containing the database credentials
    //
    // Default: `""`
    withExistingSecret(existingSecret): { externalDatabase+: { existingSecret: existingSecret } },
    // Name of an existing secret key containing the database credentials
    //
    // Default: `""`
    withExistingSecretPasswordKey(existingSecretPasswordKey): { externalDatabase+: { existingSecretPasswordKey: existingSecretPasswordKey } },
    // Name of an existing secret key containing the database user
    //
    // Default: `""`
    withExistingSecretUserKey(existingSecretUserKey): { externalDatabase+: { existingSecretUserKey: existingSecretUserKey } },
    // Additional JDBC connection parameters appended to the JDBC URL (KC_DB_URL).
    //
    // Default: `""`
    withExtraParams(extraParams): { externalDatabase+: { extraParams: extraParams } },
    // Database host
    //
    // Default: `""`
    withHost(host): { externalDatabase+: { host: host } },
    // Password for the non-root username for Keycloak
    //
    // Default: `""`
    withPassword(password): { externalDatabase+: { password: password } },
    // Database port number
    //
    // Default: `5432`
    withPort(port): { externalDatabase+: { port: port } },
    // Keycloak database schema
    //
    // Default: `"public"`
    withSchema(schema): { externalDatabase+: { schema: schema } },
    // Non-root username for Keycloak
    //
    // Default: `"bn_keycloak"`
    withUser(user): { externalDatabase+: { user: user } },
  },
  global: {
    compatibility: {
      openshift: {
        // Adapt the securityContext sections of the deployment to make them compatible with Openshift restricted-v2 SCC: remove runAsUser, runAsGroup and fsGroup and let the platform use their allowed default IDs. Possible values: auto (apply if the detected running cluster is Openshift), force (perform the adaptation always), disabled (do not perform adaptation)
        //
        // Default: `"auto"`
        withAdaptSecurityContext(adaptSecurityContext): { global+: { compatibility+: { openshift+: { adaptSecurityContext: adaptSecurityContext } } } },
      },
      // If set to true, removes the seLinuxOptions from the securityContexts when it is set to an empty object
      //
      // Default: `false`
      withOmitEmptySeLinuxOptions(omitEmptySeLinuxOptions): { global+: { compatibility+: { omitEmptySeLinuxOptions: omitEmptySeLinuxOptions } } },
      withOpenshift(openshift): { global+: { compatibility+: { openshift: openshift } } },
      // **Note:** This function merges passed data with existing values
      withOpenshiftMixin(openshift): { global+: { compatibility+: { openshift+: openshift } } },
    },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    security: {
      // Allows skipping image verification
      //
      // Default: `false`
      withAllowInsecureImages(allowInsecureImages): { global+: { security+: { allowInsecureImages: allowInsecureImages } } },
    },
    withCompatibility(compatibility): { global+: { compatibility: compatibility } },
    // **Note:** This function merges passed data with existing values
    withCompatibilityMixin(compatibility): { global+: { compatibility+: compatibility } },
    // Global default StorageClass for Persistent Volume(s)
    //
    // Default: `""`
    withDefaultStorageClass(defaultStorageClass): { global+: { defaultStorageClass: defaultStorageClass } },
    // Global Docker registry secret names as an array
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker registry secret names as an array
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker Image registry
    //
    // Default: `""`
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
    withSecurity(security): { global+: { security: security } },
    // **Note:** This function merges passed data with existing values
    withSecurityMixin(security): { global+: { security+: security } },
  },
  image: {
    // Transforms each element using the function f.
    mapPullSecrets(f): { image+: { pullSecrets: std.map(f, super.pullSecrets) } },
    // Enable Keycloak image debug mode
    //
    // Default: `false`
    withDebug(debug): { image+: { debug: debug } },
    // Keycloak image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
    //
    // Default: `""`
    withDigest(digest): { image+: { digest: digest } },
    // Keycloak image pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Keycloak image pull secrets
    withPullSecrets(pullSecrets): { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // Keycloak image pull secrets
    //
    // **Note:** This function appends passed data to existing values
    withPullSecretsMixin(pullSecrets): { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // [default: REGISTRY_NAME] Keycloak image registry
    //
    // Default: `"docker.io"`
    withRegistry(registry): { image+: { registry: registry } },
    // [default: REPOSITORY_NAME/keycloak] Keycloak image repository
    //
    // Default: `"bitnami/keycloak"`
    withRepository(repository): { image+: { repository: repository } },
    // Default: `"26.3.3-debian-12-r0"`
    withTag(tag): { image+: { tag: tag } },
  },
  ingress: {
    // Transforms each element using the function f.
    mapExtraHosts(f): { ingress+: { extraHosts: std.map(f, super.extraHosts) } },
    // Transforms each element using the function f.
    mapExtraPaths(f): { ingress+: { extraPaths: std.map(f, super.extraPaths) } },
    // Transforms each element using the function f.
    mapExtraRules(f): { ingress+: { extraRules: std.map(f, super.extraRules) } },
    // Transforms each element using the function f.
    mapExtraTls(f): { ingress+: { extraTls: std.map(f, super.extraTls) } },
    // Transforms each element using the function f.
    mapSecrets(f): { ingress+: { secrets: std.map(f, super.secrets) } },
    // [object] Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // [object] Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    // Force Ingress API version (automatically detected if not set)
    //
    // Default: `""`
    withApiVersion(apiVersion): { ingress+: { apiVersion: apiVersion } },
    // The ingress controller type. Currently supports `default` and `gce`
    //
    // Default: `"default"`
    withController(controller): { ingress+: { controller: controller } },
    // Enable ingress record generation for Keycloak
    //
    // Default: `false`
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    // An array with additional hostname(s) to be covered with the ingress record
    withExtraHosts(extraHosts): { ingress+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } },
    // An array with additional hostname(s) to be covered with the ingress record
    //
    // **Note:** This function appends passed data to existing values
    withExtraHostsMixin(extraHosts): { ingress+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } },
    // Any additional arbitrary paths that may need to be added to the ingress under the main host.
    withExtraPaths(extraPaths): { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } },
    // Any additional arbitrary paths that may need to be added to the ingress under the main host.
    //
    // **Note:** This function appends passed data to existing values
    withExtraPathsMixin(extraPaths): { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } },
    // Additional rules to be covered with this ingress record
    withExtraRules(extraRules): { ingress+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // Additional rules to be covered with this ingress record
    //
    // **Note:** This function appends passed data to existing values
    withExtraRulesMixin(extraRules): { ingress+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // The tls configuration for additional hostnames to be covered with this ingress record.
    withExtraTls(extraTls): { ingress+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } },
    // The tls configuration for additional hostnames to be covered with this ingress record.
    //
    // **Note:** This function appends passed data to existing values
    withExtraTlsMixin(extraTls): { ingress+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } },
    // Default host for the ingress record (evaluated as template)
    //
    // Default: `"keycloak.local"`
    withHostname(hostname): { ingress+: { hostname: hostname } },
    // IngressClass that will be be used to implement the Ingress (evaluated as template)
    //
    // Default: `""`
    withIngressClassName(ingressClassName): { ingress+: { ingressClassName: ingressClassName } },
    // Additional labels for the Ingress resource.
    withLabels(labels): { ingress+: { labels: labels } },
    // Additional labels for the Ingress resource.
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { ingress+: { labels+: labels } },
    // Default path for the ingress record
    //
    // Default: `"{{ .Values.httpRelativePath }}"`
    withPath(path): { ingress+: { path: path } },
    // Ingress path type
    //
    // Default: `"ImplementationSpecific"`
    withPathType(pathType): { ingress+: { pathType: pathType } },
    // If you're providing your own certificates, please use this to add the certificates as secrets
    withSecrets(secrets): { ingress+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } },
    // If you're providing your own certificates, please use this to add the certificates as secrets
    //
    // **Note:** This function appends passed data to existing values
    withSecretsMixin(secrets): { ingress+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } },
    // Create a TLS secret for this ingress record using self-signed certificates generated by Helm
    //
    // Default: `false`
    withSelfSigned(selfSigned): { ingress+: { selfSigned: selfSigned } },
    // Backend service port to use
    //
    // Default: `"http"`
    withServicePort(servicePort): { ingress+: { servicePort: servicePort } },
    // Enable TLS configuration for the host defined at `ingress.hostname` parameter
    //
    // Default: `false`
    withTls(tls): { ingress+: { tls: tls } },
  },
  keycloakConfigCli: {
    availabilityCheck: {
      // Whether to wait until Keycloak is available
      //
      // Default: `true`
      withEnabled(enabled): { keycloakConfigCli+: { availabilityCheck+: { enabled: enabled } } },
      // Timeout for the availability check (Default is 120s)
      //
      // Default: `""`
      withTimeout(timeout): { keycloakConfigCli+: { availabilityCheck+: { timeout: timeout } } },
    },
    cleanupAfterFinished: {
      // Enables Cleanup for Finished Jobs
      //
      // Default: `false`
      withEnabled(enabled): { keycloakConfigCli+: { cleanupAfterFinished+: { enabled: enabled } } },
      // Sets the value of ttlSecondsAfterFinished
      //
      // Default: `600`
      withSeconds(seconds): { keycloakConfigCli+: { cleanupAfterFinished+: { seconds: seconds } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { keycloakConfigCli+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { keycloakConfigCli+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { keycloakConfigCli+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set keycloak-config-cli Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { keycloakConfigCli+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set keycloak-config-cli Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { keycloakConfigCli+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { keycloakConfigCli+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { keycloakConfigCli+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled keycloak-config-cli Security Context
      //
      // Default: `true`
      withEnabled(enabled): { keycloakConfigCli+: { containerSecurityContext+: { enabled: enabled } } },
      // Set keycloak-config-cli Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { keycloakConfigCli+: { containerSecurityContext+: { privileged: privileged } } },
      // Set keycloak-config-cli Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { keycloakConfigCli+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set keycloak-config-cli Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { keycloakConfigCli+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set keycloak-config-cli Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { keycloakConfigCli+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set keycloak-config-cli Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { keycloakConfigCli+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { keycloakConfigCli+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { keycloakConfigCli+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { keycloakConfigCli+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { keycloakConfigCli+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { keycloakConfigCli+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // keycloak-config-cli container image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
      //
      // Default: `""`
      withDigest(digest): { keycloakConfigCli+: { image+: { digest: digest } } },
      // keycloak-config-cli container image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { keycloakConfigCli+: { image+: { pullPolicy: pullPolicy } } },
      // keycloak-config-cli container image pull secrets
      withPullSecrets(pullSecrets): { keycloakConfigCli+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // keycloak-config-cli container image pull secrets
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { keycloakConfigCli+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // [default: REGISTRY_NAME] keycloak-config-cli container image registry
      //
      // Default: `"docker.io"`
      withRegistry(registry): { keycloakConfigCli+: { image+: { registry: registry } } },
      // [default: REPOSITORY_NAME/keycloak-config-cli] keycloak-config-cli container image repository
      //
      // Default: `"bitnami/keycloak-config-cli"`
      withRepository(repository): { keycloakConfigCli+: { image+: { repository: repository } } },
      // Default: `"6.4.0-debian-12-r11"`
      withTag(tag): { keycloakConfigCli+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { keycloakConfigCli+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { keycloakConfigCli+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { keycloakConfigCli+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { keycloakConfigCli+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { keycloakConfigCli+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { keycloakConfigCli+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { keycloakConfigCli+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapSidecars(f): { keycloakConfigCli+: { sidecars: std.map(f, super.sidecars) } },
    // Transforms each element using the function f.
    mapTolerations(f): { keycloakConfigCli+: { tolerations: std.map(f, super.tolerations) } },
    podSecurityContext: {
      // Transforms each element using the function f.
      mapSupplementalGroups(f): { keycloakConfigCli+: { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } } },
      // Transforms each element using the function f.
      mapSysctls(f): { keycloakConfigCli+: { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } } },
      // Enabled keycloak-config-cli pods' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { keycloakConfigCli+: { podSecurityContext+: { enabled: enabled } } },
      // Set keycloak-config-cli pod's Security Context fsGroup
      //
      // Default: `1001`
      withFsGroup(fsGroup): { keycloakConfigCli+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Set filesystem group change policy
      //
      // Default: `"Always"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { keycloakConfigCli+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Set filesystem extra groups
      withSupplementalGroups(supplementalGroups): { keycloakConfigCli+: { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set filesystem extra groups
      //
      // **Note:** This function appends passed data to existing values
      withSupplementalGroupsMixin(supplementalGroups): { keycloakConfigCli+: { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set kernel settings using the sysctl interface
      withSysctls(sysctls): { keycloakConfigCli+: { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
      // Set kernel settings using the sysctl interface
      //
      // **Note:** This function appends passed data to existing values
      withSysctlsMixin(sysctls): { keycloakConfigCli+: { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
    },
    // [object] Annotations for keycloak-config-cli job
    withAnnotations(annotations): { keycloakConfigCli+: { annotations: annotations } },
    // [object] Annotations for keycloak-config-cli job
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { keycloakConfigCli+: { annotations+: annotations } },
    // Args for running the container (set to default if not set). Use array form
    withArgs(args): { keycloakConfigCli+: { args: if std.isArray(v=args) then args else [args] } },
    // Args for running the container (set to default if not set). Use array form
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { keycloakConfigCli+: { args+: if std.isArray(v=args) then args else [args] } },
    // Mount Service Account token in pod
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { keycloakConfigCli+: { automountServiceAccountToken: automountServiceAccountToken } },
    withAvailabilityCheck(availabilityCheck): { keycloakConfigCli+: { availabilityCheck: availabilityCheck } },
    // **Note:** This function merges passed data with existing values
    withAvailabilityCheckMixin(availabilityCheck): { keycloakConfigCli+: { availabilityCheck+: availabilityCheck } },
    // Number of retries before considering a Job as failed
    //
    // Default: `1`
    withBackoffLimit(backoffLimit): { keycloakConfigCli+: { backoffLimit: backoffLimit } },
    withCleanupAfterFinished(cleanupAfterFinished): { keycloakConfigCli+: { cleanupAfterFinished: cleanupAfterFinished } },
    // **Note:** This function merges passed data with existing values
    withCleanupAfterFinishedMixin(cleanupAfterFinished): { keycloakConfigCli+: { cleanupAfterFinished+: cleanupAfterFinished } },
    // Command for running the container (set to default if not set). Use array form
    withCommand(command): { keycloakConfigCli+: { command: if std.isArray(v=command) then command else [command] } },
    // Command for running the container (set to default if not set). Use array form
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { keycloakConfigCli+: { command+: if std.isArray(v=command) then command else [command] } },
    // keycloak-config-cli realms configuration
    withConfiguration(configuration): { keycloakConfigCli+: { configuration: configuration } },
    // keycloak-config-cli realms configuration
    //
    // **Note:** This function merges passed data with existing values
    withConfigurationMixin(configuration): { keycloakConfigCli+: { configuration+: configuration } },
    withContainerSecurityContext(containerSecurityContext): { keycloakConfigCli+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { keycloakConfigCli+: { containerSecurityContext+: containerSecurityContext } },
    // Whether to enable keycloak-config-cli job
    //
    // Default: `false`
    withEnabled(enabled): { keycloakConfigCli+: { enabled: enabled } },
    // ConfigMap with keycloak-config-cli configuration
    //
    // Default: `""`
    withExistingConfigmap(existingConfigmap): { keycloakConfigCli+: { existingConfigmap: existingConfigmap } },
    // Additional environment variables to set
    withExtraEnvVars(extraEnvVars): { keycloakConfigCli+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // ConfigMap with extra environment variables
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { keycloakConfigCli+: { extraEnvVarsCM: extraEnvVarsCM } },
    // Additional environment variables to set
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { keycloakConfigCli+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Secret with extra environment variables
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { keycloakConfigCli+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Extra volume mounts to add to the container
    withExtraVolumeMounts(extraVolumeMounts): { keycloakConfigCli+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volume mounts to add to the container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { keycloakConfigCli+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volumes to add to the job
    withExtraVolumes(extraVolumes): { keycloakConfigCli+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Extra volumes to add to the job
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { keycloakConfigCli+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Job pod host aliases
    withHostAliases(hostAliases): { keycloakConfigCli+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Job pod host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { keycloakConfigCli+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    withImage(image): { keycloakConfigCli+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { keycloakConfigCli+: { image+: image } },
    // Add additional init containers to the Keycloak config cli pod
    withInitContainers(initContainers): { keycloakConfigCli+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Add additional init containers to the Keycloak config cli pod
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { keycloakConfigCli+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Node labels for pod assignment
    withNodeSelector(nodeSelector): { keycloakConfigCli+: { nodeSelector: nodeSelector } },
    // Node labels for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { keycloakConfigCli+: { nodeSelector+: nodeSelector } },
    // Annotations for job pod
    withPodAnnotations(podAnnotations): { keycloakConfigCli+: { podAnnotations: podAnnotations } },
    // Annotations for job pod
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { keycloakConfigCli+: { podAnnotations+: podAnnotations } },
    // Pod extra labels
    withPodLabels(podLabels): { keycloakConfigCli+: { podLabels: podLabels } },
    // Pod extra labels
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { keycloakConfigCli+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { keycloakConfigCli+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { keycloakConfigCli+: { podSecurityContext+: podSecurityContext } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { keycloakConfigCli+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { keycloakConfigCli+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if keycloakConfigCli.resources is set (keycloakConfigCli.resources is recommended for production).
    //
    // Default: `"small"`
    withResourcesPreset(resourcesPreset): { keycloakConfigCli+: { resourcesPreset: resourcesPreset } },
    // Add additional sidecar containers to the Keycloak config cli pod
    withSidecars(sidecars): { keycloakConfigCli+: { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    // Add additional sidecar containers to the Keycloak config cli pod
    //
    // **Note:** This function appends passed data to existing values
    withSidecarsMixin(sidecars): { keycloakConfigCli+: { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    // Tolerations for job pod assignment
    withTolerations(tolerations): { keycloakConfigCli+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Tolerations for job pod assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { keycloakConfigCli+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
  },
  livenessProbe: {
    // Enable livenessProbe on Keycloak containers
    //
    // Default: `true`
    withEnabled(enabled): { livenessProbe+: { enabled: enabled } },
    // Failure threshold for livenessProbe
    //
    // Default: `3`
    withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
    // Initial delay seconds for livenessProbe
    //
    // Default: `120`
    withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Period seconds for livenessProbe
    //
    // Default: `1`
    withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
    // Success threshold for livenessProbe
    //
    // Default: `1`
    withSuccessThreshold(successThreshold): { livenessProbe+: { successThreshold: successThreshold } },
    // Timeout seconds for livenessProbe
    //
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  logging: {
    // Allowed values as documented: FATAL, ERROR, WARN, INFO, DEBUG, TRACE, ALL, OFF
    //
    // Default: `"INFO"`
    withLevel(level): { logging+: { level: level } },
    // Alternates between the default log output format or json format
    //
    // Default: `"default"`
    withOutput(output): { logging+: { output: output } },
  },
  // Transforms each element using the function f.
  mapApiVersions(f): { apiVersions: std.map(f, super.apiVersions) },
  // Transforms each element using the function f.
  mapArgs(f): { args: std.map(f, super.args) },
  // Transforms each element using the function f.
  mapCommand(f): { command: std.map(f, super.command) },
  // Transforms each element using the function f.
  mapExtraContainerPorts(f): { extraContainerPorts: std.map(f, super.extraContainerPorts) },
  // Transforms each element using the function f.
  mapExtraDeploy(f): { extraDeploy: std.map(f, super.extraDeploy) },
  // Transforms each element using the function f.
  mapExtraEnvVars(f): { extraEnvVars: std.map(f, super.extraEnvVars) },
  // Transforms each element using the function f.
  mapExtraVolumeMounts(f): { extraVolumeMounts: std.map(f, super.extraVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapHostAliases(f): { hostAliases: std.map(f, super.hostAliases) },
  // Transforms each element using the function f.
  mapInitContainers(f): { initContainers: std.map(f, super.initContainers) },
  // Transforms each element using the function f.
  mapSidecars(f): { sidecars: std.map(f, super.sidecars) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  metrics: {
    prometheusRule: {
      // Transforms each element using the function f.
      mapGroups(f): { metrics+: { prometheusRule+: { groups: std.map(f, super.groups) } } },
      // Create PrometheusRule Resource for scraping metrics using PrometheusOperator
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { prometheusRule+: { enabled: enabled } } },
      // Groups, containing the alert rules.
      withGroups(groups): { metrics+: { prometheusRule+: { groups: if std.isArray(v=groups) then groups else [groups] } } },
      // Groups, containing the alert rules.
      //
      // **Note:** This function appends passed data to existing values
      withGroupsMixin(groups): { metrics+: { prometheusRule+: { groups+: if std.isArray(v=groups) then groups else [groups] } } },
      // Additional labels that can be used so PrometheusRule will be discovered by Prometheus
      withLabels(labels): { metrics+: { prometheusRule+: { labels: labels } } },
      // Additional labels that can be used so PrometheusRule will be discovered by Prometheus
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { metrics+: { prometheusRule+: { labels+: labels } } },
      // Namespace which Prometheus is running in
      //
      // Default: `""`
      withNamespace(namespace): { metrics+: { prometheusRule+: { namespace: namespace } } },
    },
    service: {
      // [object] Annotations for enabling prometheus to access the metrics endpoints
      annotations: {
        // Default: `"{{ .Values.metrics.service.ports.metrics }}"`
        withPrometheusIoPort(prometheusIoPort): { metrics+: { service+: { annotations+: { 'prometheus.io/port': prometheusIoPort } } } },
        // Default: `"true"`
        withPrometheusIoScrape(prometheusIoScrape): { metrics+: { service+: { annotations+: { 'prometheus.io/scrape': prometheusIoScrape } } } },
      },
      // Transforms each element using the function f.
      mapExtraPorts(f): { metrics+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      ports: {
        // Metrics service Metrics port
        //
        // Default: `9000`
        withMetrics(metrics): { metrics+: { service+: { ports+: { metrics: metrics } } } },
      },
      // [object] Annotations for enabling prometheus to access the metrics endpoints
      withAnnotations(annotations): { metrics+: { service+: { annotations: annotations } } },
      // [object] Annotations for enabling prometheus to access the metrics endpoints
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { metrics+: { service+: { annotations+: annotations } } },
      // [array] Add additional ports to the keycloak metrics service
      withExtraPorts(extraPorts): { metrics+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // [array] Add additional ports to the keycloak metrics service
      //
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { metrics+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      withPorts(ports): { metrics+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { metrics+: { service+: { ports+: ports } } },
    },
    serviceMonitor: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      // Additional custom annotations for the ServiceMonitor
      withAnnotations(annotations): { metrics+: { serviceMonitor+: { annotations: annotations } } },
      // Additional custom annotations for the ServiceMonitor
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { metrics+: { serviceMonitor+: { annotations+: annotations } } },
      // if `true`, creates a Prometheus Operator ServiceMonitor (also requires `metrics.enabled` to be `true`)
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { serviceMonitor+: { enabled: enabled } } },
      // honorLabels chooses the metric's labels on collisions with target labels
      //
      // Default: `false`
      withHonorLabels(honorLabels): { metrics+: { serviceMonitor+: { honorLabels: honorLabels } } },
      // Interval at which metrics should be scraped.
      //
      // Default: `""`
      withInterval(interval): { metrics+: { serviceMonitor+: { interval: interval } } },
      // The name of the label on the target service to use as the job name in Prometheus
      //
      // Default: `""`
      withJobLabel(jobLabel): { metrics+: { serviceMonitor+: { jobLabel: jobLabel } } },
      // Extra labels for the ServiceMonitor
      withLabels(labels): { metrics+: { serviceMonitor+: { labels: labels } } },
      // Extra labels for the ServiceMonitor
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { metrics+: { serviceMonitor+: { labels+: labels } } },
      // Specify additional relabeling of metrics
      withMetricRelabelings(metricRelabelings): { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // Specify additional relabeling of metrics
      //
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // Namespace in which Prometheus is running
      //
      // Default: `""`
      withNamespace(namespace): { metrics+: { serviceMonitor+: { namespace: namespace } } },
      // Specify general relabeling
      withRelabelings(relabelings): { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // Specify general relabeling
      //
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // Timeout after which the scrape is ended
      //
      // Default: `""`
      withScrapeTimeout(scrapeTimeout): { metrics+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } },
      // Prometheus instance selector labels
      withSelector(selector): { metrics+: { serviceMonitor+: { selector: selector } } },
      // Prometheus instance selector labels
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { metrics+: { serviceMonitor+: { selector+: selector } } },
      // [object] TLS configuration used for scrape endpoints used by Prometheus
      withTlsConfig(tlsConfig): { metrics+: { serviceMonitor+: { tlsConfig: tlsConfig } } },
      // [object] TLS configuration used for scrape endpoints used by Prometheus
      //
      // **Note:** This function merges passed data with existing values
      withTlsConfigMixin(tlsConfig): { metrics+: { serviceMonitor+: { tlsConfig+: tlsConfig } } },
    },
    // Enable exposing Keycloak metrics
    //
    // Default: `false`
    withEnabled(enabled): { metrics+: { enabled: enabled } },
    withPrometheusRule(prometheusRule): { metrics+: { prometheusRule: prometheusRule } },
    // **Note:** This function merges passed data with existing values
    withPrometheusRuleMixin(prometheusRule): { metrics+: { prometheusRule+: prometheusRule } },
    withService(service): { metrics+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { metrics+: { service+: service } },
    withServiceMonitor(serviceMonitor): { metrics+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { metrics+: { serviceMonitor+: serviceMonitor } },
  },
  networkPolicy: {
    // Transforms each element using the function f.
    mapExtraEgress(f): { networkPolicy+: { extraEgress: std.map(f, super.extraEgress) } },
    // Transforms each element using the function f.
    mapExtraIngress(f): { networkPolicy+: { extraIngress: std.map(f, super.extraIngress) } },
    // Transforms each element using the function f.
    mapKubeAPIServerPorts(f): { networkPolicy+: { kubeAPIServerPorts: std.map(f, super.kubeAPIServerPorts) } },
    // Allow access from pods with client label set to "true". Ignored if `networkPolicy.allowExternal` is true.
    //
    // Default: `true`
    withAddExternalClientAccess(addExternalClientAccess): { networkPolicy+: { addExternalClientAccess: addExternalClientAccess } },
    // Don't require server label for connections
    //
    // Default: `true`
    withAllowExternal(allowExternal): { networkPolicy+: { allowExternal: allowExternal } },
    // Allow the pod to access any range of port and all destinations.
    //
    // Default: `true`
    withAllowExternalEgress(allowExternalEgress): { networkPolicy+: { allowExternalEgress: allowExternalEgress } },
    // Specifies whether a NetworkPolicy should be created
    //
    // Default: `true`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
    // [array] Add extra ingress rules to the NetworkPolicy
    withExtraEgress(extraEgress): { networkPolicy+: { extraEgress: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } },
    // [array] Add extra ingress rules to the NetworkPolicy
    //
    // **Note:** This function appends passed data to existing values
    withExtraEgressMixin(extraEgress): { networkPolicy+: { extraEgress+: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } },
    // [array] Add extra ingress rules to the NetworkPolicy
    withExtraIngress(extraIngress): { networkPolicy+: { extraIngress: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } },
    // [array] Add extra ingress rules to the NetworkPolicy
    //
    // **Note:** This function appends passed data to existing values
    withExtraIngressMixin(extraIngress): { networkPolicy+: { extraIngress+: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } },
    // [object] Labels to match to allow traffic from other namespaces
    withIngressNSMatchLabels(ingressNSMatchLabels): { networkPolicy+: { ingressNSMatchLabels: ingressNSMatchLabels } },
    // [object] Labels to match to allow traffic from other namespaces
    //
    // **Note:** This function merges passed data with existing values
    withIngressNSMatchLabelsMixin(ingressNSMatchLabels): { networkPolicy+: { ingressNSMatchLabels+: ingressNSMatchLabels } },
    // [object] Pod labels to match to allow traffic from other namespaces
    withIngressNSPodMatchLabels(ingressNSPodMatchLabels): { networkPolicy+: { ingressNSPodMatchLabels: ingressNSPodMatchLabels } },
    // [object] Pod labels to match to allow traffic from other namespaces
    //
    // **Note:** This function merges passed data with existing values
    withIngressNSPodMatchLabelsMixin(ingressNSPodMatchLabels): { networkPolicy+: { ingressNSPodMatchLabels+: ingressNSPodMatchLabels } },
    // [object] Labels to match to allow traffic from other pods. Ignored if `networkPolicy.allowExternal` is true.
    withIngressPodMatchLabels(ingressPodMatchLabels): { networkPolicy+: { ingressPodMatchLabels: ingressPodMatchLabels } },
    // [object] Labels to match to allow traffic from other pods. Ignored if `networkPolicy.allowExternal` is true.
    //
    // **Note:** This function merges passed data with existing values
    withIngressPodMatchLabelsMixin(ingressPodMatchLabels): { networkPolicy+: { ingressPodMatchLabels+: ingressPodMatchLabels } },
    // [array] List of possible endpoints to kube-apiserver (limit to your cluster settings to increase security)
    withKubeAPIServerPorts(kubeAPIServerPorts): { networkPolicy+: { kubeAPIServerPorts: if std.isArray(v=kubeAPIServerPorts) then kubeAPIServerPorts else [kubeAPIServerPorts] } },
    // [array] List of possible endpoints to kube-apiserver (limit to your cluster settings to increase security)
    //
    // **Note:** This function appends passed data to existing values
    withKubeAPIServerPortsMixin(kubeAPIServerPorts): { networkPolicy+: { kubeAPIServerPorts+: if std.isArray(v=kubeAPIServerPorts) then kubeAPIServerPorts else [kubeAPIServerPorts] } },
  },
  nodeAffinityPreset: {
    // Transforms each element using the function f.
    mapValues(f): { nodeAffinityPreset+: { values: std.map(f, super.values) } },
    // Node label key to match. Ignored if `affinity` is set.
    //
    // Default: `""`
    withKey(key): { nodeAffinityPreset+: { key: key } },
    // Node affinity preset type. Ignored if `affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `""`
    withType(type): { nodeAffinityPreset+: { type: type } },
    // Node label values to match. Ignored if `affinity` is set.
    withValues(values): { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } },
    // Node label values to match. Ignored if `affinity` is set.
    //
    // **Note:** This function appends passed data to existing values
    withValuesMixin(values): { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } },
  },
  pdb: {
    // Enable/disable a Pod Disruption Budget creation
    //
    // Default: `true`
    withCreate(create): { pdb+: { create: create } },
    // Maximum number/percentage of pods that may be made unavailable. Defaults to `1` if both `pdb.minAvailable` and `pdb.maxUnavailable` are empty.
    //
    // Default: `""`
    withMaxUnavailable(maxUnavailable): { pdb+: { maxUnavailable: maxUnavailable } },
    // Minimum number/percentage of pods that should remain scheduled
    //
    // Default: `""`
    withMinAvailable(minAvailable): { pdb+: { minAvailable: minAvailable } },
  },
  podSecurityContext: {
    // Transforms each element using the function f.
    mapSupplementalGroups(f): { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } },
    // Transforms each element using the function f.
    mapSysctls(f): { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } },
    // Enabled Keycloak pods' Security Context
    //
    // Default: `true`
    withEnabled(enabled): { podSecurityContext+: { enabled: enabled } },
    // Set Keycloak pod's Security Context fsGroup
    //
    // Default: `1001`
    withFsGroup(fsGroup): { podSecurityContext+: { fsGroup: fsGroup } },
    // Set filesystem group change policy
    //
    // Default: `"Always"`
    withFsGroupChangePolicy(fsGroupChangePolicy): { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } },
    // Set filesystem extra groups
    withSupplementalGroups(supplementalGroups): { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } },
    // Set filesystem extra groups
    //
    // **Note:** This function appends passed data to existing values
    withSupplementalGroupsMixin(supplementalGroups): { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } },
    // Set kernel settings using the sysctl interface
    withSysctls(sysctls): { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } },
    // Set kernel settings using the sysctl interface
    //
    // **Note:** This function appends passed data to existing values
    withSysctlsMixin(sysctls): { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } },
  },
  postgresql: {
    auth: {
      secretKeys: {
        // Name of key in existing secret to use for PostgreSQL credentials. Only used when `auth.existingSecret` is set.
        //
        // Default: `"password"`
        withUserPasswordKey(userPasswordKey): { postgresql+: { auth+: { secretKeys+: { userPasswordKey: userPasswordKey } } } },
      },
      // Name for a custom database to create
      //
      // Default: `"bitnami_keycloak"`
      withDatabase(database): { postgresql+: { auth+: { database: database } } },
      // Name of existing secret to use for PostgreSQL credentials
      //
      // Default: `""`
      withExistingSecret(existingSecret): { postgresql+: { auth+: { existingSecret: existingSecret } } },
      // Password for the custom user to create
      //
      // Default: `""`
      withPassword(password): { postgresql+: { auth+: { password: password } } },
      // Password for the "postgres" admin user. Ignored if `auth.existingSecret` with key `postgres-password` is provided
      //
      // Default: `""`
      withPostgresPassword(postgresPassword): { postgresql+: { auth+: { postgresPassword: postgresPassword } } },
      withSecretKeys(secretKeys): { postgresql+: { auth+: { secretKeys: secretKeys } } },
      // **Note:** This function merges passed data with existing values
      withSecretKeysMixin(secretKeys): { postgresql+: { auth+: { secretKeys+: secretKeys } } },
      // Name for a custom user to create
      //
      // Default: `"bn_keycloak"`
      withUsername(username): { postgresql+: { auth+: { username: username } } },
    },
    // PostgreSQL architecture (`standalone` or `replication`)
    //
    // Default: `"standalone"`
    withArchitecture(architecture): { postgresql+: { architecture: architecture } },
    withAuth(auth): { postgresql+: { auth: auth } },
    // **Note:** This function merges passed data with existing values
    withAuthMixin(auth): { postgresql+: { auth+: auth } },
    // Switch to enable or disable the PostgreSQL helm chart
    //
    // Default: `true`
    withEnabled(enabled): { postgresql+: { enabled: enabled } },
  },
  readinessProbe: {
    // Enable readinessProbe on Keycloak containers
    //
    // Default: `true`
    withEnabled(enabled): { readinessProbe+: { enabled: enabled } },
    // Failure threshold for readinessProbe
    //
    // Default: `3`
    withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
    // Initial delay seconds for readinessProbe
    //
    // Default: `30`
    withInitialDelaySeconds(initialDelaySeconds): { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Period seconds for readinessProbe
    //
    // Default: `10`
    withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
    // Success threshold for readinessProbe
    //
    // Default: `1`
    withSuccessThreshold(successThreshold): { readinessProbe+: { successThreshold: successThreshold } },
    // Timeout seconds for readinessProbe
    //
    // Default: `1`
    withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  service: {
    headless: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { service+: { headless+: { extraPorts: std.map(f, super.extraPorts) } } },
      // Annotations for the headless service.
      withAnnotations(annotations): { service+: { headless+: { annotations: annotations } } },
      // Annotations for the headless service.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { service+: { headless+: { annotations+: annotations } } },
      // Extra ports to expose on Keycloak headless service
      withExtraPorts(extraPorts): { service+: { headless+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Extra ports to expose on Keycloak headless service
      //
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { service+: { headless+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
    },
    http: {
      // Enable http port on service
      //
      // Default: `true`
      withEnabled(enabled): { service+: { http+: { enabled: enabled } } },
    },
    // Transforms each element using the function f.
    mapExtraPorts(f): { service+: { extraPorts: std.map(f, super.extraPorts) } },
    // Transforms each element using the function f.
    mapLoadBalancerSourceRanges(f): { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } },
    nodePorts: {
      // Node port for HTTP
      //
      // Default: `""`
      withHttp(http): { service+: { nodePorts+: { http: http } } },
      // Node port for HTTPS
      //
      // Default: `""`
      withHttps(https): { service+: { nodePorts+: { https: https } } },
    },
    ports: {
      // Keycloak service HTTP port
      //
      // Default: `80`
      withHttp(http): { service+: { ports+: { http: http } } },
      // Keycloak service HTTPS port
      //
      // Default: `443`
      withHttps(https): { service+: { ports+: { https: https } } },
    },
    // Additional custom annotations for Keycloak service
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // Additional custom annotations for Keycloak service
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    // Keycloak service clusterIP IP
    //
    // Default: `""`
    withClusterIP(clusterIP): { service+: { clusterIP: clusterIP } },
    // Enable client source IP preservation
    //
    // Default: `"Cluster"`
    withExternalTrafficPolicy(externalTrafficPolicy): { service+: { externalTrafficPolicy: externalTrafficPolicy } },
    // Extra port to expose on Keycloak service
    withExtraPorts(extraPorts): { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    // Extra port to expose on Keycloak service
    //
    // **Note:** This function appends passed data to existing values
    withExtraPortsMixin(extraPorts): { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    withHeadless(headless): { service+: { headless: headless } },
    // **Note:** This function merges passed data with existing values
    withHeadlessMixin(headless): { service+: { headless+: headless } },
    withHttp(http): { service+: { http: http } },
    // **Note:** This function merges passed data with existing values
    withHttpMixin(http): { service+: { http+: http } },
    // loadBalancerIP for the SuiteCRM Service (optional, cloud specific)
    //
    // Default: `""`
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    // Address that are allowed when service is LoadBalancer
    withLoadBalancerSourceRanges(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // Address that are allowed when service is LoadBalancer
    //
    // **Note:** This function appends passed data to existing values
    withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    withNodePorts(nodePorts): { service+: { nodePorts: nodePorts } },
    // **Note:** This function merges passed data with existing values
    withNodePortsMixin(nodePorts): { service+: { nodePorts+: nodePorts } },
    withPorts(ports): { service+: { ports: ports } },
    // **Note:** This function merges passed data with existing values
    withPortsMixin(ports): { service+: { ports+: ports } },
    // Control where client requests go, to the same pod or round-robin
    //
    // Default: `"None"`
    withSessionAffinity(sessionAffinity): { service+: { sessionAffinity: sessionAffinity } },
    // Additional settings for the sessionAffinity
    withSessionAffinityConfig(sessionAffinityConfig): { service+: { sessionAffinityConfig: sessionAffinityConfig } },
    // Additional settings for the sessionAffinity
    //
    // **Note:** This function merges passed data with existing values
    withSessionAffinityConfigMixin(sessionAffinityConfig): { service+: { sessionAffinityConfig+: sessionAffinityConfig } },
    // Kubernetes service type
    //
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    // Additional Service Account annotations (evaluated as a template)
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Additional Service Account annotations (evaluated as a template)
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Automount service account token for the server service account
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Specifies whether a ServiceAccount should be created
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // Additional Service Account labels (evaluated as a template)
    withExtraLabels(extraLabels): { serviceAccount+: { extraLabels: extraLabels } },
    // Additional Service Account labels (evaluated as a template)
    //
    // **Note:** This function merges passed data with existing values
    withExtraLabelsMixin(extraLabels): { serviceAccount+: { extraLabels+: extraLabels } },
    // The name of the ServiceAccount to use.
    //
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  startupProbe: {
    // Enable startupProbe on Keycloak containers
    //
    // Default: `false`
    withEnabled(enabled): { startupProbe+: { enabled: enabled } },
    // Failure threshold for startupProbe
    //
    // Default: `10`
    withFailureThreshold(failureThreshold): { startupProbe+: { failureThreshold: failureThreshold } },
    // Initial delay seconds for startupProbe
    //
    // Default: `30`
    withInitialDelaySeconds(initialDelaySeconds): { startupProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Period seconds for startupProbe
    //
    // Default: `5`
    withPeriodSeconds(periodSeconds): { startupProbe+: { periodSeconds: periodSeconds } },
    // Success threshold for startupProbe
    //
    // Default: `1`
    withSuccessThreshold(successThreshold): { startupProbe+: { successThreshold: successThreshold } },
    // Timeout seconds for startupProbe
    //
    // Default: `1`
    withTimeoutSeconds(timeoutSeconds): { startupProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  tls: {
    autoGenerated: {
      certManager: {
        // Duration for the certificates (only for `cert-manager` engine)
        //
        // Default: `"2160h"`
        withDuration(duration): { tls+: { autoGenerated+: { certManager+: { duration: duration } } } },
        // The name of an existing Issuer to use for generating the certificates (only for `cert-manager` engine)
        //
        // Default: `""`
        withExistingIssuer(existingIssuer): { tls+: { autoGenerated+: { certManager+: { existingIssuer: existingIssuer } } } },
        // Existing Issuer kind, defaults to Issuer (only for `cert-manager` engine)
        //
        // Default: `""`
        withExistingIssuerKind(existingIssuerKind): { tls+: { autoGenerated+: { certManager+: { existingIssuerKind: existingIssuerKind } } } },
        // Key algorithm for the certificates (only for `cert-manager` engine)
        //
        // Default: `"RSA"`
        withKeyAlgorithm(keyAlgorithm): { tls+: { autoGenerated+: { certManager+: { keyAlgorithm: keyAlgorithm } } } },
        // Key size for the certificates (only for `cert-manager` engine)
        //
        // Default: `2048`
        withKeySize(keySize): { tls+: { autoGenerated+: { certManager+: { keySize: keySize } } } },
        // Renewal period for the certificates (only for `cert-manager` engine)
        //
        // Default: `"360h"`
        withRenewBefore(renewBefore): { tls+: { autoGenerated+: { certManager+: { renewBefore: renewBefore } } } },
      },
      withCertManager(certManager): { tls+: { autoGenerated+: { certManager: certManager } } },
      // **Note:** This function merges passed data with existing values
      withCertManagerMixin(certManager): { tls+: { autoGenerated+: { certManager+: certManager } } },
      // Enable automatic generation of TLS certificates
      //
      // Default: `true`
      withEnabled(enabled): { tls+: { autoGenerated+: { enabled: enabled } } },
      // Mechanism to generate the certificates (allowed values: helm, cert-manager)
      //
      // Default: `"helm"`
      withEngine(engine): { tls+: { autoGenerated+: { engine: engine } } },
    },
    withAutoGenerated(autoGenerated): { tls+: { autoGenerated: autoGenerated } },
    // **Note:** This function merges passed data with existing values
    withAutoGeneratedMixin(autoGenerated): { tls+: { autoGenerated+: autoGenerated } },
    // Certificate filename inside the existing secret (when tls.usePemCerts=true and tls.autoGenerated.enabled=false)
    //
    // Default: `"tls.crt"`
    withCertFilename(certFilename): { tls+: { certFilename: certFilename } },
    // Certificate key filename inside the existing secret (when tls.usePemCerts=true and tls.autoGenerated.enabled=false)
    //
    // Default: `"tls.key"`
    withCertKeyFilename(certKeyFilename): { tls+: { certKeyFilename: certKeyFilename } },
    // Enable TLS in Keycloak
    //
    // Default: `false`
    withEnabled(enabled): { tls+: { enabled: enabled } },
    // The name of an existing Secret containing the TLS certificates for Keycloak replicas
    //
    // Default: `""`
    withExistingSecret(existingSecret): { tls+: { existingSecret: existingSecret } },
    // Keystore filename inside the existing secret
    //
    // Default: `"keycloak.keystore.jks"`
    withKeystoreFilename(keystoreFilename): { tls+: { keystoreFilename: keystoreFilename } },
    // Password to access the keystore when it's password-protected
    //
    // Default: `""`
    withKeystorePassword(keystorePassword): { tls+: { keystorePassword: keystorePassword } },
    // The name of an existing Secret containing the keystore/truststore passwords (expected keys: `tls-keystore-password` and `tls-truststore-password`)
    //
    // Default: `""`
    withPasswordsSecret(passwordsSecret): { tls+: { passwordsSecret: passwordsSecret } },
    // Truststore filename inside the existing secret
    //
    // Default: `"keycloak.truststore.jks"`
    withTruststoreFilename(truststoreFilename): { tls+: { truststoreFilename: truststoreFilename } },
    // Password to access the truststore when it's password-protected
    //
    // Default: `""`
    withTruststorePassword(truststorePassword): { tls+: { truststorePassword: truststorePassword } },
    // Use PEM certificates as input instead of PKS12/JKS stores
    //
    // Default: `false`
    withUsePemCerts(usePemCerts): { tls+: { usePemCerts: usePemCerts } },
  },
  updateStrategy: {
    // Keycloak StatefulSet type
    //
    // Default: `"RollingUpdate"`
    withType(type): { updateStrategy+: { type: type } },
  },
  // Name of the admin realm
  //
  // Default: `"master"`
  withAdminRealm(adminRealm): { adminRealm: adminRealm },
  // Affinity for pod assignment
  withAffinity(affinity): { affinity: affinity },
  // Affinity for pod assignment
  //
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // Override Kubernetes API versions reported by .Capabilities
  withApiVersions(apiVersions): { apiVersions: if std.isArray(v=apiVersions) then apiVersions else [apiVersions] },
  // Override Kubernetes API versions reported by .Capabilities
  //
  // **Note:** This function appends passed data to existing values
  withApiVersionsMixin(apiVersions): { apiVersions+: if std.isArray(v=apiVersions) then apiVersions else [apiVersions] },
  // Override default container args (useful when using custom images)
  withArgs(args): { args: if std.isArray(v=args) then args else [args] },
  // Override default container args (useful when using custom images)
  //
  // **Note:** This function appends passed data to existing values
  withArgsMixin(args): { args+: if std.isArray(v=args) then args else [args] },
  withAuth(auth): { auth: auth },
  // **Note:** This function merges passed data with existing values
  withAuthMixin(auth): { auth+: auth },
  // Mount Service Account token in Keycloak pods
  //
  // Default: `true`
  withAutomountServiceAccountToken(automountServiceAccountToken): { automountServiceAccountToken: automountServiceAccountToken },
  withAutoscaling(autoscaling): { autoscaling: autoscaling },
  // **Note:** This function merges passed data with existing values
  withAutoscalingMixin(autoscaling): { autoscaling+: autoscaling },
  withCache(cache): { cache: cache },
  // **Note:** This function merges passed data with existing values
  withCacheMixin(cache): { cache+: cache },
  // Default Kubernetes cluster domain
  //
  // Default: `"cluster.local"`
  withClusterDomain(clusterDomain): { clusterDomain: clusterDomain },
  // Override default container command (useful when using custom images)
  withCommand(command): { command: if std.isArray(v=command) then command else [command] },
  // Override default container command (useful when using custom images)
  //
  // **Note:** This function appends passed data to existing values
  withCommandMixin(command): { command+: if std.isArray(v=command) then command else [command] },
  // Values of the `common` subchart.
  withCommon(common): { common: common },
  // Annotations to add to all deployed objects
  withCommonAnnotations(commonAnnotations): { commonAnnotations: commonAnnotations },
  // Annotations to add to all deployed objects
  //
  // **Note:** This function merges passed data with existing values
  withCommonAnnotationsMixin(commonAnnotations): { commonAnnotations+: commonAnnotations },
  // Labels to add to all deployed objects
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // Labels to add to all deployed objects
  //
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  // Values of the `common` subchart.
  //
  // **Note:** This function merges passed data with existing values
  withCommonMixin(common): { common+: common },
  // Keycloak Configuration. Auto-generated based on other parameters when not specified
  //
  // Default: `""`
  withConfiguration(configuration): { configuration: configuration },
  withContainerPorts(containerPorts): { containerPorts: containerPorts },
  // **Note:** This function merges passed data with existing values
  withContainerPortsMixin(containerPorts): { containerPorts+: containerPorts },
  withContainerSecurityContext(containerSecurityContext): { containerSecurityContext: containerSecurityContext },
  // **Note:** This function merges passed data with existing values
  withContainerSecurityContextMixin(containerSecurityContext): { containerSecurityContext+: containerSecurityContext },
  // Custom Liveness probes for Keycloak
  withCustomLivenessProbe(customLivenessProbe): { customLivenessProbe: customLivenessProbe },
  // Custom Liveness probes for Keycloak
  //
  // **Note:** This function merges passed data with existing values
  withCustomLivenessProbeMixin(customLivenessProbe): { customLivenessProbe+: customLivenessProbe },
  // Custom Readiness probes Keycloak
  withCustomReadinessProbe(customReadinessProbe): { customReadinessProbe: customReadinessProbe },
  // Custom Readiness probes Keycloak
  //
  // **Note:** This function merges passed data with existing values
  withCustomReadinessProbeMixin(customReadinessProbe): { customReadinessProbe+: customReadinessProbe },
  // Custom Startup probes for Keycloak
  withCustomStartupProbe(customStartupProbe): { customStartupProbe: customStartupProbe },
  // Custom Startup probes for Keycloak
  //
  // **Note:** This function merges passed data with existing values
  withCustomStartupProbeMixin(customStartupProbe): { customStartupProbe+: customStartupProbe },
  withDefaultInitContainers(defaultInitContainers): { defaultInitContainers: defaultInitContainers },
  // **Note:** This function merges passed data with existing values
  withDefaultInitContainersMixin(defaultInitContainers): { defaultInitContainers+: defaultInitContainers },
  withDiagnosticMode(diagnosticMode): { diagnosticMode: diagnosticMode },
  // **Note:** This function merges passed data with existing values
  withDiagnosticModeMixin(diagnosticMode): { diagnosticMode+: diagnosticMode },
  // DNS Configuration pod
  withDnsConfig(dnsConfig): { dnsConfig: dnsConfig },
  // DNS Configuration pod
  //
  // **Note:** This function merges passed data with existing values
  withDnsConfigMixin(dnsConfig): { dnsConfig+: dnsConfig },
  // DNS Policy for pod
  //
  // Default: `""`
  withDnsPolicy(dnsPolicy): { dnsPolicy: dnsPolicy },
  // If set to false, disable Kubernetes service links in the pod spec
  //
  // Default: `true`
  withEnableServiceLinks(enableServiceLinks): { enableServiceLinks: enableServiceLinks },
  // Name of existing ConfigMap with Keycloak configuration
  //
  // Default: `""`
  withExistingConfigmap(existingConfigmap): { existingConfigmap: existingConfigmap },
  withExternalDatabase(externalDatabase): { externalDatabase: externalDatabase },
  // **Note:** This function merges passed data with existing values
  withExternalDatabaseMixin(externalDatabase): { externalDatabase+: externalDatabase },
  // Optionally specify extra list of additional ports for Keycloak container
  withExtraContainerPorts(extraContainerPorts): { extraContainerPorts: if std.isArray(v=extraContainerPorts) then extraContainerPorts else [extraContainerPorts] },
  // Optionally specify extra list of additional ports for Keycloak container
  //
  // **Note:** This function appends passed data to existing values
  withExtraContainerPortsMixin(extraContainerPorts): { extraContainerPorts+: if std.isArray(v=extraContainerPorts) then extraContainerPorts else [extraContainerPorts] },
  // Array of extra objects to deploy with the release
  withExtraDeploy(extraDeploy): { extraDeploy: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Array of extra objects to deploy with the release
  //
  // **Note:** This function appends passed data to existing values
  withExtraDeployMixin(extraDeploy): { extraDeploy+: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Extra environment variables to be set on Keycloak container
  withExtraEnvVars(extraEnvVars): { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] },
  // Name of existing ConfigMap containing extra env vars
  //
  // Default: `""`
  withExtraEnvVarsCM(extraEnvVarsCM): { extraEnvVarsCM: extraEnvVarsCM },
  // Extra environment variables to be set on Keycloak container
  //
  // **Note:** This function appends passed data to existing values
  withExtraEnvVarsMixin(extraEnvVars): { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] },
  // Name of existing Secret containing extra env vars
  //
  // Default: `""`
  withExtraEnvVarsSecret(extraEnvVarsSecret): { extraEnvVarsSecret: extraEnvVarsSecret },
  // Extra default startup args
  //
  // Default: `""`
  withExtraStartupArgs(extraStartupArgs): { extraStartupArgs: extraStartupArgs },
  // Optionally specify extra list of additional volumeMounts for Keycloak container(s)
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Optionally specify extra list of additional volumeMounts for Keycloak container(s)
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Optionally specify extra list of additional volumes for Keycloak pods
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Optionally specify extra list of additional volumes for Keycloak pods
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // String to fully override common.names.fullname
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // Deployment pod host aliases
  withHostAliases(hostAliases): { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // Deployment pod host aliases
  //
  // **Note:** This function appends passed data to existing values
  withHostAliasesMixin(hostAliases): { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // Disables dynamically resolving the hostname from request headers (ignored if ingress.enabled is false).
  //
  // Default: `false`
  withHostnameStrict(hostnameStrict): { hostnameStrict: hostnameStrict },
  // Force enabling HTTP endpoint (by default is only enabled if TLS is disabled)
  //
  // Default: `false`
  withHttpEnabled(httpEnabled): { httpEnabled: httpEnabled },
  // Set the path relative to '/' for serving resources
  //
  // Default: `"/"`
  withHttpRelativePath(httpRelativePath): { httpRelativePath: httpRelativePath },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withIngress(ingress): { ingress: ingress },
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  // Add additional init containers to the Keycloak pods
  withInitContainers(initContainers): { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // Add additional init containers to the Keycloak pods
  //
  // **Note:** This function appends passed data to existing values
  withInitContainersMixin(initContainers): { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // Dictionary of initdb scripts
  withInitdbScripts(initdbScripts): { initdbScripts: initdbScripts },
  // ConfigMap with the initdb scripts (Note: Overrides `initdbScripts`)
  //
  // Default: `""`
  withInitdbScriptsConfigMap(initdbScriptsConfigMap): { initdbScriptsConfigMap: initdbScriptsConfigMap },
  // Dictionary of initdb scripts
  //
  // **Note:** This function merges passed data with existing values
  withInitdbScriptsMixin(initdbScripts): { initdbScripts+: initdbScripts },
  withKeycloakConfigCli(keycloakConfigCli): { keycloakConfigCli: keycloakConfigCli },
  // **Note:** This function merges passed data with existing values
  withKeycloakConfigCliMixin(keycloakConfigCli): { keycloakConfigCli+: keycloakConfigCli },
  // Override Kubernetes version reported by .Capabilities
  //
  // Default: `""`
  withKubeVersion(kubeVersion): { kubeVersion: kubeVersion },
  // LifecycleHooks to set additional configuration at startup
  withLifecycleHooks(lifecycleHooks): { lifecycleHooks: lifecycleHooks },
  // LifecycleHooks to set additional configuration at startup
  //
  // **Note:** This function merges passed data with existing values
  withLifecycleHooksMixin(lifecycleHooks): { lifecycleHooks+: lifecycleHooks },
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  withLogging(logging): { logging: logging },
  // **Note:** This function merges passed data with existing values
  withLoggingMixin(logging): { logging+: logging },
  withMetrics(metrics): { metrics: metrics },
  // **Note:** This function merges passed data with existing values
  withMetricsMixin(metrics): { metrics+: metrics },
  // How many seconds a pod needs to be ready before killing the next, during update
  //
  // Default: `0`
  withMinReadySeconds(minReadySeconds): { minReadySeconds: minReadySeconds },
  // String to partially override common.names.name
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // String to fully override common.names.namespace
  //
  // Default: `""`
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  withNodeAffinityPreset(nodeAffinityPreset): { nodeAffinityPreset: nodeAffinityPreset },
  // **Note:** This function merges passed data with existing values
  withNodeAffinityPresetMixin(nodeAffinityPreset): { nodeAffinityPreset+: nodeAffinityPreset },
  // Node labels for pod assignment
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // Node labels for pod assignment
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withPdb(pdb): { pdb: pdb },
  // **Note:** This function merges passed data with existing values
  withPdbMixin(pdb): { pdb+: pdb },
  // Pod affinity preset. Ignored if `affinity` is set. Allowed values: `soft` or `hard`
  //
  // Default: `""`
  withPodAffinityPreset(podAffinityPreset): { podAffinityPreset: podAffinityPreset },
  // Annotations for Keycloak pods
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // Annotations for Keycloak pods
  //
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  // Pod anti-affinity preset. Ignored if `affinity` is set. Allowed values: `soft` or `hard`
  //
  // Default: `"soft"`
  withPodAntiAffinityPreset(podAntiAffinityPreset): { podAntiAffinityPreset: podAntiAffinityPreset },
  // Extra labels for Keycloak pods
  withPodLabels(podLabels): { podLabels: podLabels },
  // Extra labels for Keycloak pods
  //
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  // Pod management policy for the Keycloak StatefulSet
  //
  // Default: `"Parallel"`
  withPodManagementPolicy(podManagementPolicy): { podManagementPolicy: podManagementPolicy },
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  withPostgresql(postgresql): { postgresql: postgresql },
  // **Note:** This function merges passed data with existing values
  withPostgresqlMixin(postgresql): { postgresql+: postgresql },
  // Keycloak pods' Priority Class Name
  //
  // Default: `""`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  // Run Keycloak in production mode. TLS configuration is required except when using proxy headers
  //
  // Default: `false`
  withProduction(production): { production: production },
  // Set Keycloak proxy headers
  //
  // Default: `""`
  withProxyHeaders(proxyHeaders): { proxyHeaders: proxyHeaders },
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  // Number of Keycloak replicas to deploy
  //
  // Default: `1`
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
  withResources(resources): { resources: resources },
  // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
  //
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if resources is set (resources is recommended for production).
  //
  // Default: `"small"`
  withResourcesPreset(resourcesPreset): { resourcesPreset: resourcesPreset },
  // Number of controller revisions to keep
  //
  // Default: `10`
  withRevisionHistoryLimitCount(revisionHistoryLimitCount): { revisionHistoryLimitCount: revisionHistoryLimitCount },
  // Use an alternate scheduler, e.g. "stork".
  //
  // Default: `""`
  withSchedulerName(schedulerName): { schedulerName: schedulerName },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  // Add additional sidecar containers to the Keycloak pods
  withSidecars(sidecars): { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] },
  // Add additional sidecar containers to the Keycloak pods
  //
  // **Note:** This function appends passed data to existing values
  withSidecarsMixin(sidecars): { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] },
  withStartupProbe(startupProbe): { startupProbe: startupProbe },
  // **Note:** This function merges passed data with existing values
  withStartupProbeMixin(startupProbe): { startupProbe+: startupProbe },
  // Optionally add extra annotations on the StatefulSet resource
  withStatefulsetAnnotations(statefulsetAnnotations): { statefulsetAnnotations: statefulsetAnnotations },
  // Optionally add extra annotations on the StatefulSet resource
  //
  // **Note:** This function merges passed data with existing values
  withStatefulsetAnnotationsMixin(statefulsetAnnotations): { statefulsetAnnotations+: statefulsetAnnotations },
  // Seconds Keycloak pod needs to terminate gracefully
  //
  // Default: `""`
  withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { terminationGracePeriodSeconds: terminationGracePeriodSeconds },
  withTls(tls): { tls: tls },
  // **Note:** This function merges passed data with existing values
  withTlsMixin(tls): { tls+: tls },
  // Tolerations for pod assignment
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Tolerations for pod assignment
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Topology Spread Constraints for pod assignment spread across your cluster among failure-domains. Evaluated as a template
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // Topology Spread Constraints for pod assignment spread across your cluster among failure-domains. Evaluated as a template
  //
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // Name of the existing Secret containing the trusted certificates to validate communications with external services
  //
  // Default: `""`
  withTrustedCertsExistingSecret(trustedCertsExistingSecret): { trustedCertsExistingSecret: trustedCertsExistingSecret },
  withUpdateStrategy(updateStrategy): { updateStrategy: updateStrategy },
  // **Note:** This function merges passed data with existing values
  withUpdateStrategyMixin(updateStrategy): { updateStrategy+: updateStrategy },
  // Enable use of Helm hooks if needed, e.g. on post-install jobs
  //
  // Default: `true`
  withUseHelmHooks(useHelmHooks): { useHelmHooks: useHelmHooks },
  // Mount credentials as files instead of using environment variables
  //
  // Default: `true`
  withUsePasswordFiles(usePasswordFiles): { usePasswordFiles: usePasswordFiles },
}
