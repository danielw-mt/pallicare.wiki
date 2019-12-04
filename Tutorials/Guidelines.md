# File Naming
https://github.com/ribot/android-guidelines/blob/master/project_and_code_guidelines.md (Stand 04.12.19)
### Class files
* Class names are written in UpperCamelCase
* Classes that extend an Android component, the name of the class should end with name of component (e.g. SignInActivity, SignInFragment, ImageUploaderService, ChangePasswordDialog)
### Drawable files
####Naming conventions for drawables

| Type | Prefix |
| ------ | ------ |
| Button | btn_ |
| Text View | tv_ |
| Card View | cv_ |
| List View | lv_ |
| Image View | img_ |
| Edit Text | et_ |
| Check Box | chk_ |
| Action Bar | ab_ |
| Progress Bar | pb_ |
| Dialog | dialog_ |
| Menu | menu_ |
| Notification | notification_ |
| Radio Button | rb_ |
| Toggle Button | tb_ |
| Icon | ic_ |
| Launcher Icon | ic_launcher_ |
| Menu & Action Bar Icon | ic_menu_ |
| Status Bar Icon | ic_stat_notify_ |
| Tab Icon | ic_tab_ |
| Dialog Icon | ic_dialog_ |

####Naming conventions for selector state

| State | Suffix |
| ------ | ------ |
| Normal | _normal |
| Pressed | _pressed |
| Focused | _focused |
| Disabled | _disabled |
| Selected | _selected |

####Values files
* Resources file names: *lowercase_underscore*
* Ressource files in value folders should be *plural* 
strings.xml, styles.xml, dimens.xml, attrs.xml

####Layout Files

| Component | Class Names | Layout Name |
| ------ | ------ | ------ |
| Activity | UserProfileActivity | activity_user_profile |
| Fragment | SignUpFragment | fragment_sign_up |
| Dialog | ChangePasswordDialog | dialog_change_password | 
| Adapter View Item | --- | item_personal |
| Partial Layout | --- | partial_stats_bar |

# Code Guidelines
### XML Style Rules
#### ID naming
https://jeroenmols.com/blog/2016/03/07/resourcenaming/ (Stand 04.12.19)
IDs should be prefixed with the name of the element in lowercase underscore

**<WHAT>_<WHERE>_<DESCRIPTION>**

| WHAT | WHERE | DESCRIPTION |
| ------ | ------ | ------ |
| name of Android/Custom view class (e.g. Button --> btn_) | activity separated without activity_ (e.g. activity_select_measurement_input --> _ select_measurement_input_) | differentiate multiple elements in one screen (e.g. is a Button for saving --> _save) |

--> ** btn_select_measurement_input_save**

#### Attribute ordering
https://github.com/ribot/android-guidelines/blob/master/project_and_code_guidelines.md (Stand 04.12.19)
Try to group similar attributes together
1. View Id
2. Style
3. Layout width and height
4. Other layout attributes, sorted alphabetically 
5. Remaining attributes, sorted alphabetically 

### Java Style Rules
#### Naming and fields definition
Fields should be defined at the **top** of the file
* Private, non-static field names start with **m**
* Private, static field names start with **s**
* Other fields start with a lower case letter
* Static final fields (constants) are ALL_CAPS_WITH_UNDERSCORES
* Struct/union field names use lowerCamelCase
* Interface names must start with an I followed by an **UpperCamleCase / PascalCase** name
* Function names, arguments, return variables use **lowerCamelCase**

#### Treat acronyms as words 

| Good | Bad |
| ------ | ------ | 
| XMLHttpRequest | XMLHTTPRequest | 
| getCustomerId | getCustomerID | 
| String url | String URL | 
| long id | long ID | 
 
#### Use TODO comments
https://source.android.com/setup/contribute/code-style#treat-acronyms-as-words (Stand 04.12.19)
* For code that is temporary, a short-term solution, or good-enough but not perfect
* Should include the tring TODO in all caps, followed by a colon: 
![image](uploads/7f11115622f34a86cd9404511e4399c5/image.png)
and 
![image](uploads/5dbe155b01886084f45b620b0782fd81/image.png)
