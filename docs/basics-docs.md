# For variables :

1) description :
It's self-documenting. Also shows up in terraform plan output and generated docs. 

2) type :
Terraform is a configuration language, not a strongly typed programming language — so without type, it'll accept anything and you'll only find out something is wrong at runtime when AWS rejects a bad value.

Bad values are catched immediately at plan time before anything is created 

For example without type:



variable "instance_count" {}

Someone could accidentally pass:

instance_count = "two"

And Terraform won't catch it until it tries to use it somewhere that expects a number and fails.

With type:

hclvariable "instance_count" {
  type = number
}

3) default
Makes the variable optional — if no value is provided in terraform.tfvars, it falls back to the default.

If you forget to set this in terraform.tfvars, Terraform will stop and ask you to type it in manually every single time you run apply — annoying and error prone.


# Flow :

1. Terraform runs (terraform apply) from envs/dev

2. envs/dev/variables.tf provides values like:
   cidr_block_for_network
   cidr_block_for_public_subnet
   instance_type

   to envs/dev/main.tf

3. envs/dev/main.tf passes VPC values into modules/aws-vpc

  which values?

  cidr_block_for_network = var.cidr_block_for_network
  cidr_block_for_public_subnet = var.cidr_block_for_public_subnet

4. the passed VPC values is received by modules/aws-vpc/variables.tf
   
   variables.tf values is referenced by modules/aws-vpc/main.tf creates - Terraform resource attributes: 

   VPC
   subnet
   internet gateway
   route table

   AWS returns information about that VPC including its generated ID. Terraform stores that value in its state as:

   aws_vpc.main_vpc.id
   aws_subnet.public.id

   then these values are exposed by modules/aws-vpc/outputs.tf

5. modules/aws-vpc/outputs.tf exposes:
   vpc_id
   public_subnet_id

   to: envs/dev/main.tf (becomes available here main.tf file, as VPC module is called in the main.tf file)

6. envs/dev/main.tf passes those VPC outputs into modules/aws-ec2

7. modules/aws-ec2/variables.tf receives:
   vpc_id
   public_subnet_id
   instance_type

8. modules/aws-ec2/main.tf uses those values to create:
   security group inside that VPC
   EC2 instance inside that public subnet

9. modules/aws-ec2/outputs.tf exposes:
   ec2_public_ip

10. envs/dev/outputs.tf exposes that again at root level
