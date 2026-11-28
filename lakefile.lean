import Lake
open Lake DSL

package «cosmic-covenant-protocol» where
  version := v!"0.1.23"

lean_lib «Foundations» where
  roots := #[`Foundations]

lean_lib «CosmicCovenantProtocol» where
  roots := #[`CosmicCovenantProtocol]

@[default_target]
lean_exe «ccp_node» where
  root := `Main
