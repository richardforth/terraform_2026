resource "random_pet" "doris" {
  prefix      = "Mrs"
  separator   = "."
  length      = 2
}

resource "random_pet" "sally" {
  prefix      = "Mrs"
  separator   = "."
  length      = 2
}

# remove random_pet.debbie from state but dont delete the infrastructure
# Note: Default lifecycle is destroy = true so we must set this
#       to false so that terraform does NOT delete real world
#       Infrastructure.
# Note: this doesnt really work for random_pet resources, just
#      pretend its an EC2 instance or something.
removed {
  from = random_pet.debbie

  lifecycle {
    destroy = false
  }
}