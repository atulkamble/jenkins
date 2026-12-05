# new 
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
```
amazon linux | t2.large | ssd - 40GB | SG - jenkins-8080

cd Downloads
chmod 400 jenkins.pem 
ssh -i "jenkins.pem" ec2-user@ec2-54-167-113-182.compute-1.amazonaws.com

sudo yum install git docker tree -y
sudo systemctl start docker
sudo systemctl enable docker
git config --global user.email "atul_kamble@hotmail.com"
git config --global user.name "Atul Kamble"
git config --list

sudo yum install java-21-amazon-corretto.x86_64 -y
java --version

// https://www.jenkins.io/doc/book/installing/linux/#red-hat-centos

sudo wget -O /etc/yum.repos.d/jenkins.repo \
    https://pkg.jenkins.io/redhat-stable/jenkins.repo
sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key
sudo yum upgrade
# Add required dependencies for the jenkins package
sudo yum install fontconfig java-21-openjdk
sudo yum install jenkins
sudo systemctl daemon-reload

jenkins --version 

sudo systemctl start jenkins
sudo systemctl enable jenkins

sudo usermod -aG docker jenkins 

http://54.167.113.182:8080

sudo cat /var/lib/jenkins/secrets/initialAdminPassword

// paste password to Jenkins Server 

// Install suggested Plugins 

// add username, password, Name, Email

settings >> plugins >> available plugins >> blue ocean, docker, docker pipeline etc.

settings >> Tools >> git, myMaven, myJDK, myDocker | install automatically

pipeline { 
     agent any 
  
     stages { 
         stage('Dev') { 
             steps { 
                 echo 'I am in dev' 
                 sh 'git --version' 
             } 
         } 
         stage('Test') { 
             steps { 
                 echo 'I am in test' 
                 sh 'docker --version' 
             } 
         } 
         stage('Prod') { 
             steps { 
                 echo 'Application Deployed' 
             } 
         } 
     } 
 }

```
