# Shell Scripting DevOps Project:

---

#### Project Introduction:

In this project, I built  **SecureOps**, a modular shell-based CLI tool designed to simulate how DevOps engineers manage application environments on Linux systems. The goal of this project was to understand how operational tasks like application setup, deployment, secrets management, validation checks, and log monitoring can be automated using shell scripting.

While working on this project, I focused on structuring the tool like a real internal DevOps platform. I implemented commands to create and manage application environments, rotate passwords securely, deploy application versions, validate application health, and inspect logs. The CLI follows a modular architecture where each functionality is separated into reusable modules, making the tool easier to maintain and extend.

This project helped me strengthen my understanding of Linux, shell scripting, and DevOps workflows by simulating real operational scenarios. It reflects how automation can simplify repetitive infrastructure tasks and provides a hands-on example of building a structured command-line tool for application lifecycle management.

#### Final Goal Structure of the Project:

![1773294539869](image/README/1773294539869.png)

![1773295607045](image/README/1773295607045.png)

#### Creating the CLI and Application Folder Structure:

![1773281907084](image/README/1773281907084.png)

Creating the secureops file to make the CLI engine logic.

![1773282009893](image/README/1773282009893.png)

Creating folder structure for the project and testing the CLI logic.

![1773283043624](image/README/1773283043624.png)

Creating a script (/modules/app_manager.sh) that automatically creates a application folder structure to work upon.

![1773283453704](image/README/1773283453704.png)

The main CLI file will refer the module "app_manager.sh" and helps in creating the application folder structure.

![1773283693625](image/README/1773283693625.png)

The application structure is created in a single command.

Why modular structure?

- It helps us to reuse the specific functions in an easier way.
- It also helps in separation of concerns where modules can be created in a separate modules folder and can be later referenced in the main CLI file.
- When systems grow, modular structure saves us.

---

#### Validating the CLI input:

![1773284506668](image/README/1773284506668.png)

Creating a validation module to validate the use of CLI.

![1773284716168](image/README/1773284716168.png)

Referencing the modules inside the main script so that the CLI is validated before creating the application.

![1773284809074](image/README/1773284809074.png)

The validation is working perfectly fine.

---

#### Centralised Logging:

![1773285215483](image/README/1773285215483.png)

Creating the logger module so that all the logs of the application (either successful or error) will get stored in a centralised logs path.

![1773285396021](image/README/1773285396021.png)

The logger.sh module is getting referenced inside the main CLI file.

![1773285599146](image/README/1773285599146.png)

Implementing logging for the creation and validation of the application.

![1773285750123](image/README/1773285750123.png)

Testing the logging functionality. The logging is working propely and getting stored in the desired location.

---

#### Password Creation and Rotation:

![1773286041777](image/README/1773286041777.png)

Creating the password generation and rotation module. Notice that I've also added logging

![1773286402121](image/README/1773286402121.png)

Referencing the module in the main CLI file and adding a new case for generating the password.

![1773287336744](image/README/1773287336744.png)

Generating the password, verifying it and also verifying it in the logs.

![1773287976695](image/README/1773287976695.png)

Creating rotate_password logic under **modules/password_manager.sh** file.

![1773288087464](image/README/1773288087464.png)

Using the module inside the main CLI file.

![1773288182736](image/README/1773288182736.png)

Testing the password rotation functionality and it is working fine.

---

#### Deployment Engine:

![1773288452414](image/README/1773288452414.png)

Creating the deployment logic that has the following functionalities:

- All the deployment versions are stored under an artifact file (build.txt)
- All the releases are mentioned in a separate folder where there will be a soft link for the current version of the application.

![1773289161451](image/README/1773289161451.png)

Referencing the deployment module in the main file.

![1773289956552](image/README/1773289956552.png)

Testing the deployment logic and it is working successfully.

---

#### App Structure and Health Validation:

![1773289533874](image/README/1773289533874.png)

Creating a basic if else blocks to see if the necessary files exists.

![1773289732669](image/README/1773289732669.png)

Referencing and importing the validate module in the main CLI file.

![1773289938000](image/README/1773289938000.png)

The validation of the application directory and file structure was successfull.

---

#### Drift Detection using config Files:

![1773291304375](image/README/1773291304375.png)

Registering the new application inside the apps.conf. Referring this under app_manager.sh module.

![1773291416883](image/README/1773291416883.png)

Creating a registry module to list all the applications in the system.

![1773291677739](image/README/1773291677739.png)

The listing of registered applicartion is now working fine.

---

#### Log Monitoring:

![1773291870404](image/README/1773291870404.png)

Creating a log monitoring so that we can explicitly see errrors or tail logs from the application.

Same like previous steps, I am importing the module in the main CLI file.

![1773292016933](image/README/1773292016933.png)

Mode is the argument given by the user.

![1773292270692](image/README/1773292270692.png)

Since I dont have an application generating the logs, I will simulate dummy logs to test the log_monitoring.sh module.

![1773292410841](image/README/1773292410841.png)

![1773292463216](image/README/1773292463216.png)

Testing the erros and tail and it is working successfully.

---

#### Safe Application Deletion:

![1773292620387](image/README/1773292620387.png)

Creating delete app functionality under create_app in the app_manager.sh module. It will ask for confirmation before deleting the files completely.

Also the entry of the application in the conf file is deleted.

![1773292740492](image/README/1773292740492.png)

![1773292794118](image/README/1773292794118.png)

The application is deleted successfully and also from the app.conf file.

---

#### CLI Help:

![1773292939044](image/README/1773292939044.png)

Adding the CLI help function above the case statement in the main CLI file.

![1773293037761](image/README/1773293037761.png)

Referencing the function in the case statement for usage.

---
