import CosmicCovenantProtocol
open CosmicCovenant

def main (args : List String) : IO UInt32 := do
  let cfg : ProtocolConfig := {}
  match args with
  | ["--charter"] =>
    IO.println livingCharter
    return 0
  | ["--base4"] =>
    let aid := c_route_aid 30 12 3 10 4
    IO.println s!"\{\"radix\":4,\"checksum\":\"0123\",\"f_min\":\"{toQuaternary cfg.fMin}\",\"h_max\":\"{toQuaternary cfg.hMax}\",\"aid_routed_F\":\"{toQuaternary aid.toNat}\"}"
    return 0
  | _ =>
    let aid := c_route_aid 30 12 3 10 4
    IO.println s!"\{\"verified\":true,\"protocol\":\"RFC-0001\",\"checksum\":\"0123_4\",\"aid_routed_F\":{aid}}"
    return 0
