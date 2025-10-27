ui            = "true"
disable_mlock = "true"
cluster_name  = "jc_vault_cluster"
api_addr      = "http://172.20.0.15:8200"
cluster_addr  = "http://172.20.0.15:8201"
log_level     = "debug"
log_format    = "json"

storage "raft" {
  path    = "/vault/data"
  node_id = "vault-node-05"

   retry_join {
    leader_api_addr  = "http://172.20.0.11:8200"
  }
}

listener "tcp" {
  address = "[::]:8200"
  cluster_address = "[::]:8201"
  tls_disable = "true"
}

