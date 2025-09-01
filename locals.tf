locals {
  bastion_names = [
    "ezy-bastion-1",
    "ezy-bastion-2",
    "ezy-bastion-3"
  ]

  # Collect all subnet IDs from the counted module
  subnet_ids = [for s in module.public_subnet : s.subnet_id]
}
