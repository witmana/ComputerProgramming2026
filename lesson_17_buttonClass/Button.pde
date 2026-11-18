//Here is where we will define a button
class Button {
  //DECLARE properties
  //text that appears on hover
  String text;
  //colors for hover,and press, and default
  color start, hover, press;
  //boolean variable to track if it is pressed
  boolean pressed, hovering;
  //variables for position and size
  float x, y, r;

  //Define CONSTRUCTOR with parameters for x, y, and r
  Button(float xIn, float yIn, float rIn) {
    x = xIn;
    y = yIn;
    r = rIn;
    text = "click me";
    start = #FAC7FA;
    hover = #F748F7;
    press = #BC48F7;
    pressed = false;
    hovering = false;
  }

  //Define BEHAVIORS aka functions
  //in loop aka update function
  void update() {
    //if mouse is colliding with button
    if (dist(x, y, mouseX, mouseY) < r) {
      //hovering is true
      hovering = true;
    } else {
      hovering = false;
    }

    //Control COLOR of Button
    //if button is pressed
    if (pressed) {
      //change color to pressed color
      fill(press);
    }
    //else if hovering
    else if (hovering) {
      //change to the hover color
      fill(hover);
      //display text
      textAlign(CENTER);
      text(text, x, y - r);
    } else {
      //change to default color
      fill(start);
    }
    //display the button
    ellipse(x, y, r*2, r*2);
  }

  //buttonMouseClicked function
  void buttonMouseClicked() {
    //if hovering
    if (hovering) {
      //set pressed to !pressed
      pressed = !pressed;
    }
  }
}
