The styles resource file (app/res/values/styles.xml) contains globally predefined styles for several layout elements (CardViews, Buttons, Text). 
This should be used as a default style for each of the layout elements defined there.
Using these default styles makes sure that the overall layout is consistent and can easily be modified if needed. And it is easier for you since you don't have to define each attribute for each layout element itself. 

For each layout element multiple attributes are defined, for example margin, padding, background color, text appearance, height, width, ... .

How to use it:

* create a new layout element
* define unique id
* set the style attribute `style="@style/PalliCare.xxx"` (see example below)
* if any of the default attribute values which were predefined in the corresponding style doesn't fit you needs, you should use the default style anyway, but just overwrite these values (see example below) 
* set additional layout attributes  

'''

<androidx.cardview.widget.CardView

        android:id="@+id/your_cards_id"
        style="@style/PalliCare.CardView"
        app:layout_constraintBottom_toTopOf="@id/xxx"
        app:layout_constraintTop_toBottomOf="@id/yyy">

        <Button
            android:id="@+id/button_access"
            style="@style/PalliCare.Button"
            android:layout_width="match_parent"
            android:layout_height="wrap_content"
            android:text="@string/btn_access_settings" />

</androidx.cardview.widget.CardView>

'''
