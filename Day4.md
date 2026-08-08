# Day 4 — System Thinking and Planning

## Goal

Build a shared conceptual picture of Project Osprey before committing to detailed implementation choices.

## Topics

* Development environment and IDE orientation.
* System boundaries, inputs, outputs, and safety considerations.
* PlantUML or another lightweight diagramming approach.

## Tasks

* Identify the main parts of the system and how information may flow between them.

    At this stage, the main system components are the **user**, **input devices**, **controller application**, **communication link**, and **drone**. The user provides commands through the controllers and head movement; the application reads and combines these inputs, processes them, and sends control information over the wireless link to the drone. The drone receives the commands and turns them into movement. Feedback or telemetry may later flow back, but this should be verified rather than treated as a final design decision.

* Create initial system diagrams.

    System diagrams are simple visual representations of system parts and the relationships or information flows between them. At this stage they should remain high-level and easy to change; their purpose is to help the team discuss the system rather than define every implementation detail.

    ### Diagrams Needed Now

    1. [System Context Diagram](diagrams/01-system-context.puml) — Shows Project Osprey and the external actors or systems around it.
    2. [Main Information Flow Diagram](diagrams/02-main-information-flow.puml) — Shows how control information moves through the system.
    3. [Control Input Diagram](diagrams/03-control-inputs.puml) — Shows the main user inputs and how they enter the controller.
    4. [Development and Test Environment Diagram](diagrams/04-development-and-test-environment.puml) — Shows the main development, simulation, and hardware elements at a high level.

    ### Visual Diagram Tools

    Tools such as **draw.io (diagrams.net)** allow people to create diagrams visually by placing and connecting shapes. This is easy for beginners and useful during brainstorming, but graphical files can be harder to review and change through Git. So there is another altennative, **Diagram as Code** which means describing a diagram using text files that can be stored, reviewed, and version-controlled like source code. Examples include **PlantUML**, Mermaid, Graphviz, and D2. PlantUML is a useful starting point for Project Osprey because it can describe system relationships and flows using short text files.

    ### How to use PlantUML

    A PlatntUML diagrams in plain-text syntax which is stored as .puml files so they can be version-controlled and diffed like code. Each diagram starts with @startuml and ends with @enduml markers. To view them in VS Code, install the PlantUML extension (which is already installed in the devcontainer); then preview or export the current diagram with Ctrl+Shift+P and selecting different PlantUML operations.

    *NOTE* All the project diagrams are to be saved in the the *diagrams* folder.

* Review discoveries from Days 1–3.
    Based on the project information available so far:

    * The development environment is based on Docker Dev Containers.
    * VS Code is used as the main development environment.
    * Java, Git, and Python are available inside the Dev Container.
    * Android development setup is being explored, but the first mobile platform is not yet fixed.
    * The project is intended to remain flexible while the team learns and experiments.
    * AI development tools, including local AI tools, are being explored as part of the development environment. 
        - But since running AI locally is too heavy for normal home computers, the current local AI setup will be disabled from this lesson and on. Great lessons learned anyway. 
    * The project structure and build environment are still being refined.

    ## Refine the Next Few Days

    We use the next days to move from the initial system picture toward small, testable experiments. First, identify the most uncertain assumptions and test them individually. Then explore controller inputs, mobile platform options, communication, and drone integration in isolation before combining everything. Avoid committing to detailed architecture until experiments provide enough evidence.

    ### Assumptions That Need Experiments

    * Can the selected controllers connect reliably to the intended mobile device?
    * Can the mobile application read all required controller inputs?
    * Can the required orientation or yaw information be obtained reliably?
    * Can the mobile device communicate with the drone with acceptable latency?
    * Can the drone receive and respond to the intended control commands?
    * What control and safety behavior is required if communication is lost?
    * Which mobile platform should be developed first?

    ### What Should Be Tested in Simulation First?

    Before using real hardware, test the control logic with simulated inputs (as much as possible). This can include joystick values, yaw values, deadzones, smoothing, sensitivity, command limits, and communication loss. A simple simulated drone or virtual control target can verify that inputs are combined correctly and unsafe or unexpected values are handled before real flight testing.

* Refine the next few days and hold a short retrospective.
    ## Team Retrospective

    At this point of the project, before digging more into technical work, it is suggested to run a team retrospective to check on our progress, and adjust our path or scope if needed. 

    ### What is retrospective?
    A retrospective is a short meeting where the team looks back at what happened, what worked, what caused problems, and what should change next. Beginners can keep it simple: each person writes **what went well**, **what was difficult**, and **one thing to try differently next time**, then the team discusses the answers and chooses a few practical actions.

    ### Further Reading

    * [Atlassian — Retrospectives](https://www.atlassian.com/team-playbook/plays/retrospective)
    * [Agile Alliance — Retrospectives](https://www.agilealliance.org/glossary/retrospective/)
    * [PlantUML Documentation](https://plantuml.com/)
    * [diagrams.net](https://www.diagrams.net/)


## Expected outcome

The team shares an initial system model and a revised near-term plan.
