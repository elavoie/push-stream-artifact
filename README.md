URL: https://github.com/elavoie/push-stream-artifact/releases/download/docker-1.0.1/push-stream.tar

Hash: sha256:f1ea6862efd2b7fca5f804487504ab4cc8ece4a65a491aaff308e5a8e60aab55

Paper: (see submission) 

# Getting Started

## Option 1: Pre-built arm64 image

The docker image downloaded from the URL above can be loaded with:
````
    docker load -i push-stream.tar
````

This should output:
````
Loaded image ID: sha256:8145f8229193bdd61539eafb8bcb23de34d7c91a94371a1df417f317459b6a59
````

The image is tagged with 'push-stream' for later reference:
````
    docker tag sha256:8145f8229193bdd61539eafb8bcb23de34d7c91a94371a1df417f317459b6a59 push-stream
````

## Option 2: Custom built image 
Alternatively the docker image can be built and run locally with the following commands:
````
    git clone https://github.com/elavoie/push-stream-artifact
    cd push-stream-artifact
    docker build . -t push-stream
````

The image identifier will be different as some dependencies may have been updated in the meantime.

## Interactive Session

An interactive session with the image can be started as follows:
````
     docker run -it push-stream
````

All specifications are in the `push-stream-specs` folder within the image:
````
     cd push-stream-specs
````

The abstract port specification can be model-checked as follows:
````
    make ports
````

It should output the following (with the complete log in mc-ports.log):
````
************************ Verifying abstract ports ******************************
java -jar tla2tools-1.7.4.jar -config PushStreamPorts.toolbox/Model_1/MC.cfg PushStreamPorts.toolbox/Model_1/MC.tla > mc-ports.log
Report summary:
Model checking completed. No error has been found.
Finished in 00s at (2026-12-07 21:36:47)
121 states generated, 42 distinct states found, 0 states left on queue.
````

All specifications, including for concrete modules, can be model-checked as follows:
````
    make
````

Upon success, after ~10-15 min., it should end with the following message:
````
    Specs and Modules OK
````

All pdfs generated from the source code of the specifications should correspond to the Appendix in the paper.

# Overview of the Claims

## Key Specifications and Refinement Relationships

An overview of all specifications and their relationship is provided in Figure 6, with the correspondance on the artifact:
* Abstract Ports: PushStreamPorts.tla 
* Input-Output Ports: PushStreamInputOutputPorts2.tla
* Cross-Port Restrictions: PushStreamCrossPortRestrictions.tla
* Abstract Modules: PushStreamAbstractModules.tla 
* Refinements:
    * Input-Output Ports => Abstract Ports: PushStreamIOP2RefinesPorts
    * Cross-Port Restrictions => Input-Output Ports: PushStreamIOP2RefinesPorts.tla
    * Cross-Port Restrictions => Abstract Modules: PushStreamCrossPortRestrictionsRefinesAbstractModules.tla 
    * Abstract Modules => Cross-Port Restrictions: PushStreamAbstractModulesRefinesCrossPortRestrictions

The following refinements are not verified separately, they are ensured together as part of the module checking (````PushStreamModuleChecker.tla````):
* Concrete Modules => Abstract Modules 
* Module Checker => Abstract Modules 

## Evaluation: Permissiveness

The modules listed in Table 1 have the corresponding definition in the ````PushStreamModules.tla```` specification, that reproduces the synchronization behaviour. It can be found by searching for `<definition name> ==`, with individual methods corresponding to disjuncts of the definition.

| Name       | Definition       |
| -------    | ---------------- |
| Empty      | Empty            |
| Values     | Count            |
| ----------------------------- |
| AsyncMap   | AsyncMap         |
| Batch      | Batch            |
| Filter     | Filter           |
| Flatten    | Flatten          |
| Map        | Inc              |
| Splitlines | Splitlines       |
| Take       | Take             |
| ----------------------------- |
| Count      | Drain            |
| Collect    | Drain            |
| Drain      | Drain            |
| Reduce     | Drain            | 

Corresponding Python modules are available in the ````push-stream-python```` sub-directory of the ````/home```` directory. Some example test scripts are provided under ````push-stream-python/pushstream/tests````. The `test_subprocess` script must be run from its own directory.

## Evaluation: Correctness

Table 2 summarizes the properties of the protocol and which specification covers which of them. The title of the specification in the Appendix corresponds to the name of the file.

The only unusual aspect is that the "Leniency" property is tested as a separate specification to ensure all possible states consistent with the "TypeOK" assertion do satisfy it. This may not be guaranteed otherwise because not all "TypeOK" states may be reachable.

### Cost of Verification

The number of distinct states and the times are reported during execution of the Makefile and can be checked for consistency with the paper.

# Step-by-Step Instructions

No much more to add, other than that the corresponding ````*.cfg```` and ````*.tla```` files under each ````*.toolbox/Model_1/```` directory for each specification list the properties verified.
