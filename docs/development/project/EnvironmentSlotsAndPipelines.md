# Environment Slots and Pipelines

## Environment Slots

The following image represents a depiction of the available environment slots in this SHS project:

![Environment variable settings](../../.attachments/EnvironmentSlots.png)

As you can see from the image, we have 3 environment slots here:

- Local Dev Environment
- Dev Environment
- Test Environment

Each of them serves a specific purpose in the development and deployment process.

### Local Dev Environment

In the environment slot 'Local Dev Environment,' the developer develops and tests new
functionalities. This environment serves as a playground for creating and experimenting with new
features. Every developer must create this environment in their local [Power Apps](https://make.powerapps.com/home),
as it marks the beginning of the development
process. It allows developers to ensure that their code works as expected before it is integrated
into a shared environment.

### Dev Environment

The next environment slot is the 'Dev Environment.' In this environment, all fully developed and
tested functionalities are transferred. This environment can be considered our main environment
as it holds all the functionalities. You can think of this environment as a repository for
completed features, providing a stable base where all the integrated functionalities coexist and
interact before moving on to the next environment.

### Test Environment

The last slot is the 'Test Environment.' After the functionalities are completed, they are
transferred to the test environment where the customer can see how the newly requested
functionality looks and also test the new functionality themselves to provide feedback. This
environment is hosted at the customer's site to ensure that they can interact with
the system in a real-world setting, facilitating a better understanding of its performance and
any adjustments that might be required before the next deployment.

## Pipelines

In this project, we have a total of 3 pipelines:

- Commit changes to branch
- Publish
- Test

These pipelines are used to transfer the newly developed functionalities from one environment slot
to the next and to trigger automated tests to ensure that everything still works flawlessly.

### Commit changes to branch

The 'Commit changes to branch' pipeline takes the newly implemented functionalities and pushes them
to Azure DevOps. This pipeline is crucial for version control and keeping track of changes made to
the codebase. It ensures that every modification is documented and can be traced back.

### Publish

The 'Publish' pipeline takes the state from Azure DevOps and publishes it to another environment.
This pipeline is used to deploy from:

- Local Dev Environment -> Dev Environment
- Dev Environment -> Test Environment

It ensures that the latest changes are consistently applied across different stages of the deployment process, facilitating a smooth and orderly transition of code through various slots.

### Test

The 'Test' pipeline execute the automated Canvas UI tests. This pipeline is triggered after the
completion of the 'Publish' pipeline, meaning that the tests are executed after each deployment.
The 'Test' pipeline was outsourced here because the goal is to be able to trigger it after a pull
request. If it had been added to the Publish process, the entire Publish process would have to be
executed in order to trigger the tests.
