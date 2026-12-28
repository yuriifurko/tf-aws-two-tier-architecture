plugin "terraform" {
  enabled = true
  preset  = "recommended"
}

# Every module source is pinned to a tag (no branch refs such as ?ref=master)
rule "terraform_module_pinned_source" {
  enabled          = true
  style            = "flexible"
  default_branches = ["master", "main"]
}

# Every variable and output has a description
rule "terraform_documented_variables" {
  enabled = true
}

rule "terraform_documented_outputs" {
  enabled = true
}

# local, random and tls are pinned in the root for the modules
rule "terraform_unused_required_providers" {
  enabled = false
}
