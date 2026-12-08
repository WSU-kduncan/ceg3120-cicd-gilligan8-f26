## AWS Script

### AWS Config

AMI ID- ami-0389f259f4c545f2e

OS- Ubuntu server

Type - t2.medium
- 2 CPU
- 4 GiB memory
- 30 GiB of gp3 storage

### Security group

Inbound Rules
1. HTTP from anywhere (0.0.0.0/0) Port 80.

2. SSH From my home (65.189.49.30/32) Port 22 

3. SSH From Wright State (130.108.0.0/16) Port 22

4. Webhook from my home (65.189.49.30/32) Port 9000 

5. Webhook from Wright State (130.108.0.0/16) Port 9000

6. Github Web Hooks (9.234.106.48/28) Port 9000

7. Github Web Hooks (9.234.98.160/28) Port 9000

8. Github Web Hooks (9.234.98.176/28) Port 9000

9. Github Web Hooks (192.30.252.0/22) Port 9000

10. Github Web Hooks (185.199.108.0/22) Port 9000

11. Github Web Hooks (140.82.112.0/20) Port 9000

12. Github Web Hooks (143.55.64.0/20) Port 9000

13. Github Web Hooks (2a0a:a440::/29) Port 9000

14. Github Web Hooks (2606:50c0::/32) Port 9000

Outbound rules

All Trafic (0.0.0.0/0) All ports 


### Install dokcer on ubuntu

```
sudo apt update && sudo apt install -y docker.io
sudo systemctl enable --now docker
sudo usermod -aG docker $USER 
```

to test if docker is runner you can run this command
```
sudo systemctl status docker
```
This should print information about docker and their should be active in green.


To pull and image from dockerhub you can use this command. I will pull my image as an example.
```
sudo docker pull blockofcheese/cicd-apache:latest
```

And to run this you can use this command. But before we do that you can run this in 2 diffent ways at the start. `-it` will run the container in interactive meaning you will be put into the command line of your container. If run in `-d` it will run detached so you will still be in your terminal. I recomend -d after you are dont with testing. the `-p 80:80` attached the continer port 80 to your servers port 80.
```
sudo docker run -d -p 80:80 blockofcheese/cicd-apache:latest
```

In order to verfy if this is serving the web application you can find your public ip of the instance and connect to that ip from your home at port 80. 

### Bash script

Here is a link to my refresh script [Bash Script](refresh.sh)

what this script does
1. First it will stop a running container
2. Next it will remove that container
3. Then it will pull a docker hub image
4. Next it will run a docker container from the image pulled. It will name the container `web` to simplify the previous commands. It will run in a detached state. It will keep running unless stoped. And it is attached the container port 80 to the servers port 80

You can verify if this container has run by running the script and comparing the container IDs by using `docker ps ` before and after running the script

## Listener

In orde to install Adnanh's Webhook you can run this.
```
sudo apt-get install webhook
```

And to see if it installed you can run.
```
webhook -version
```
You should get the version of webhook you have installed

