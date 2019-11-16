# Overview of the components used from the open scale project
We pretty much used the same folder hierarchy as open scale. In the following an overview of the components will be given.
* ## Libraries used
    All the libraries used are added to the build.gradle (Module:app) file. In the build.gradle(Project:android_app) file maven (a repository search engine) and jitpack (an Android package repository) are added so external dependencies can be imported.
    * ['com.github.weliem:blessed-android:0.10'](https://github.com/weliem/blessed-android)
        This is a library that makes working with BLE easy. The standard implementation of Androids BLE is tedious when it comes to threading. Blessed also provides higher abstraction so BLE connections can be handled with less code.
* ## Core 
    This is a folder containing most of the logic of the open scale app. This allows a separation of logic and gui components. We implemented this folder as the core folder in our project.
   * ### Bluetooth <br>
     This folder contains all classes responsible for communicating using the GATT protocoll and all the scale classes. 
   * ### Database
   * ### Datatypes
   * ### Utils