variable "region" {
    default="us-east-1" #choose your region 
}
variable "instance_type"{
     default="t2.micro"    #choose your instance type
}
variable "ami_id" {
    default="ami-0f5ee92e2d63afc18" #choose your ami-id 
}
variable "email"{
    description="your-email" #choose your email for receiving notifications
}