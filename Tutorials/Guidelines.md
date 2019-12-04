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

<WHAT>_<WHERE>_<DESCRIPTION>

| Component | Class Names | Layout Name |
| ------ | ------ | ------ |
| Activity | UserProfileActivity | activity_user_profile |
| Fragment | SignUpFragment | fragment_sign_up |
| Dialog | ChangePasswordDialog | dialog_change_password | 
| Adapter View Item | --- | item_personal |
| Partial Layout | --- | partial_stats_bar |