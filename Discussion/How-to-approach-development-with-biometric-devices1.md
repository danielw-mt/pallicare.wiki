## List of ideas:
* requesting access and using Omrons API with HTTP Request on webserver
* buying final (potentially expensive) blood pressure and scale and reverse engineer bluetooth connectivity
* build device from open source projects ourselves and program own simple blood pressure device
   * https://github.com/sparkfun/OpenScale
* buying device which we have open source code to work with and get started with development


## Advantage / Disadvantages: 
**Omron API**
* -reliance on 3rd party (time for api access, control over data, security etc.)
* -cost intransparent
* -data first gets collected by Omron and can then be accessed: bad privacy for patients
* +scale and blood pressure from same manufacturer
* +documentation and help for coding

**Buying final device and reverse engineering**
* -potential waste of time
* -might not get us closer to our immideate goal which is proofing that the system works
* +great data and device quality (warranty etc.)

**Building device from open source**
* +customizable device functionality
* -wasting time and effort

**Buying scale with code available**
* +getting started quickly
* +device can still be used for its purpose
* -might switch device later


## Implementation/Decision:
Our goal is to proof our system is working. We need to get some data and make sure all the components of the system can work together. Later on we can buy a medical device that fits our exact needs and integrate it into our system.
The most important factor is time right now.

Therefore we will start with a body analysis scale and tinker with it's bluetooth connectivity.