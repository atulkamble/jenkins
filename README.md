# Jenkins CI/CD Labs
```
jenkins 
t3.large/c7i.flex.large 
jenkins.pem
SSD - 70GB +
SG: Inbound - 8080-jenkins

>> ssh 

// git 
sudo yum update -y
sudo yum install git -y 
git --version
git config --global user.name "Atul Kamble"
git config --global user.email "atul_kamble@hotmail.com"
git config --list

// docker
sudo yum install docker -y 
docker --version
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker $USER
newgrp docker
docker images

// java 
sudo yum search java-21
sudo yum install java-21-amazon-corretto-devel.x86_64 -y
jeva --version

//maven 
sudo yum install maven -y 
mvn -v 

sudo alternatives --config java
sudo alternatives --config javac

export JAVA_HOME="$(dirname "$(dirname "$(readlink -f "$(command -v javac)")")")"

mvn -v

// jenkins >> https://www.jenkins.io/doc/book/installing/linux/#red-hat-centos

sudo wget -O /etc/yum.repos.d/jenkins.repo \
    https://pkg.jenkins.io/rpm-stable/jenkins.repo
sudo yum upgrade -y
# Add required dependencies for the jenkins package
sudo yum install jenkins -y
sudo systemctl daemon-reload

jenkins --version
sudo systemctl enable jenkins
sudo systemctl start jenkins
sudo systemctl status jenkins
sudo usermod -aG docker jenkins
sudo usermod -aG jenkins $USER
sudo systemctl restart jenkins

http://54.89.94.238:8080/

sudo cat /var/lib/jenkins/secrets/initialAdminPassword

>> admin, admin, Full Name & Email

Settings >> Plugins 
- Docker
- Docker Pipeline
- Maven Integration
- BlueOcean

Settings >> Tools
git >> Install automatically
JDK >> JDK installations >> myJDK >> Install automatically
docker >> Docker installations >> myDocker >> Install automatically
maven >> Maven installations >> myMaven >> Install automatically

Save >> Apply 

sudo systemctl restart jenkins
```

Follow the modules in order on an Amazon Linux 2023 EC2 instance. Each module includes topic explanations and the commands or console steps for its exercises.

1. [Introduction to Jenkins, Installing Jenkins and Lab Setup & Jenkins Dashboard Overview](module-01-fundamentals/README.md)
2. [Creating Your First Jenkins Job](module-02-jobs-builds/README.md)
3. [Jenkins Pipeline Basics](module-03-pipelines/README.md)
