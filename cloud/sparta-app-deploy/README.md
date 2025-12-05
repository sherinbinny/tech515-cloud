# Sparta test app runbook



- [Sparta test app runbook](#sparta-test-app-runbook)
  - [Manually setting dependencies to run the app](#manually-setting-dependencies-to-run-the-app)
  - [Manually running the app](#manually-running-the-app)
  - [Setup the reverse proxy](#setup-the-reverse-proxy)
    - [About reverse proxies](#about-reverse-proxies)
    - [Manual configuration of reverse proxy](#manual-configuration-of-reverse-proxy)
  - [Automate deploy with Bash script](#automate-deploy-with-bash-script)


<br>

## Manually setting dependencies to run the app


## Manually running the app

## Setup the reverse proxy

### About reverse proxies

What is a reverse proxy?
* A server which sits in front of one or more backend servers
* It intercepts client requests and redirects as needed (forwarding the request to the appropriate backend server)
* Return the response to the client as if the proxy server itself had fulfilled request

What is acting as the reverse proxy in our case?
* Nginx

Main reason we are using it?
* User experience - URL rewriting so removes the need to put port 3000 in the URL
* Simplify autoscaling later

Some typical benefits?
* security
  * protects backend servers from direct attack
* can provide load balancing
* caching
  * improve response time to clients
  * reduce load on backend servers
* SSL encryption
  * offload this onto rev proxy
  * frees up backend servers from this resource-intensive task
* centralised authentication

### Manual configuration of reverse proxy


## Automate deploy with Bash script

[Link to prov-app Bash script](scripts/prov-app.sh)
