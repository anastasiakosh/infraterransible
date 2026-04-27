module "vm" {
  source = "../../modules/vm"

  instance_name = "stage-vm"
  instance_type = "e2-medium"
}
