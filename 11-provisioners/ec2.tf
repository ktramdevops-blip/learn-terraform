resource "aws_instance" "provisioners" {
  ami           = "ami-0055977a6e828a4f4"
  instance_type = "t3.micro"
  vpc_security_group_ids=[aws_security_group.provisioners.id]

    provisioner "local-exec" {
    command = "echo The server's IP address is ${self.private_ip} > inventory.ini "
  }
  
   provisioner "local-exec" {
    command = "echo echo instance is created !!!"
   }

      provisioner "local-exec" {
        when = destroy
    command = "'echo instance is going to  destroyed!!!!!!!!!!'"
   }
   # Remote exit we need connection block 
    connection {
      type = "ssh"
      user="ec2-user"
      password = "DevOps321"
      host = self.public_ip
    }

        provisioner "remote-exec" {
          
    inline=[ "sudo dnf install nginx -y",
    "sudo systemctl start nginx",
    "sudo systemctl enable nginx"
    
    
    ]
   }


  provisioner "file" {
    source      = "bootstrap.sh" # local file path
    destination = "/temp/bootstrap.sh" # Remote file path
  }

      
      provisioner "remote-exec" {
          
    inline = [ 
      "chmod +x /temp/bootstrap.sh",
      "sudo sh /temp/bootstrap.sh"
     ]
    
    
    
   }
   


  #   provisioner "remote-exec" {
  #   when = destroy
  #   inline=[ 
  #   "sudo systemctl stop nginx"
  #  ]
  #  }

  tags = {
    Name = "roboshop-provisioners"
  }
}


resource "aws_security_group" "provisioners" {
  name        = "provisioners"
  description = "Allow TLS inbound traffic and allow outbound  traffic"

  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }




  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }


   tags = {
    Name = "roboshop-provisioners"
  }
  
  }