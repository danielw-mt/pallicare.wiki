# Overview

basic overview of content each screens in the app  
shows also the transitions between screens (e.g. what happens if buttons are clicked)  
(maybe not up to date)

![app_screens_2019-11-19](uploads/1987a3023c52d60b97c1d564c7f49f1f/app_screens_2019-11-19.jpg)

and same thing as pdf, in case someone needs it: [app_screens_2019-11-19.pdf](uploads/7035b7a014466ba4dadf38cfa911e5d1/app_screens_2019-11-19.pdf)


# Activities 

### ManageDeviceActivity

| Description | This Activity is used for discovering Bluetooth Devices and saving the selected device to be used in the App. |
| ------ | ------ |
| Primary author | Daniel Wagner |
| External libraries used | [BLESSED](https://github.com/weliem/blessed-android) |
| Development history | [Issue 87](https://mad-srv.informatik.uni-erlangen.de/InnoLab/ws19-20/palliative-care/issues/87) <br> A button to start the bluetooth scan was added. When starting a new BLE scan the Hashmap containing all the found devices is cleared. A new central (Welie Blessed library) object is created and a scan is started. During the creation of the central object the callback method bluetoothCentralCallback is passed as an argument. This callback calls the onDeviceFound method that populates the HashMap and ensure no device is added twice. This is done by comparing the address of the found device and the adresses of the already contained devices in the hashmap. If a device is not already in the hashmap the BluetoothFactory converts the scanned device into the class used for later interaction. If the scanned device name is not recognized by the BluetoothFactory null is saved as a value in the hash map. <br> At the same time as the callback is happening a progress bar is set to visible. To animate the progress bar a seperate thread is started. This thread runs for 2 seconds. The progress bar fills up steadily during that time. To stop it gets interrupted and a InterruptedException is caught on purpose. When the thread is stopping the progress bar is removed from the screen and the stopBluetoothDiscovery method is called that stops the scan function of the central and lists all the recognized items that were populated in the HashMap.<br> [Issue 90](https://mad-srv.informatik.uni-erlangen.de/InnoLab/ws19-20/palliative-care/issues/90) The hashmap was removed and a custom adapter was created in which address and name are saved in a seperate class.| 

### TemplateActivity

| Description | (use this as a template) |
| ------ | ------ |
| Primary author | your name |
| External libraries used | ... |
| Development history | ... |


# Other classes

### ContactCardViewHolder
Used library for round imageViews: https://github.com/hdodenhof/CircleImageView


# Web App

### Backend Framework
 Description | Django is a python Web Framework that allows for quick development. Objects can be created from database entries and consumed by an API that serves a Frontend. The advantages of the framework include high performance, high security, scalability and versatility as well as a big community. |
| ------ | ------ |
| Primary author | Daniel Wagner |
| External libraries used | https://www.digitalocean.com/community/tutorials/how-to-build-a-modern-web-application-to-manage-customer-information-with-django-and-react-on-ubuntu-18-04<br> **Django Restframework** is used to allow the react frontend to access the database. A REST API is used to manipulate Frontend elements<br> **Corsheaders** is used to allow the frontend application (browser) to make http requests to the Django Backend|
| Development history | [Issue 151](https://mad-srv.informatik.uni-erlangen.de/InnoLab/ws19-20/palliative-care/issues/151) created local test setup to check for conflicts between react and django before pushing the code onto the server.<br> **File structure for VS Code project:**<br>![Bildschirmfoto_vom_2019-12-07_10-20-33](uploads/c1888bc3adc714e84d58709dd5722f2e/Bildschirmfoto_vom_2019-12-07_10-20-33.png)|

### Frontend React App

| Description | The Frontend uses a Javascript library called React. It abstracts and simplifies building userinterfaces. It is one of the most commonly used libraries / frameworks out there for Javascript Web Development. <br> The purpose of the app is to provide the doctor with an easy way of seeing the status of his patients. |
| ------ | ------ |
| Primary author | Daniel Wagner |
| External libraries used | **Material Dashboard:** https://github.com/creativetimofficial/material-dashboard-react |
| Development history | [Issue 116](https://mad-srv.informatik.uni-erlangen.de/InnoLab/ws19-20/palliative-care/issues/116) ![Bildschirmfoto_vom_2019-12-05_20-11-47](uploads/b1a5ca46db1cc6ecfa981fc806b2ebff/Bildschirmfoto_vom_2019-12-05_20-11-47.png) <br>Removed all components from dashboard template that aren't necessary. Copy pasted cards with headers and footer. |