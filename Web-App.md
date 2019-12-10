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