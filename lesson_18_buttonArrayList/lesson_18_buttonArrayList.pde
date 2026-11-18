//1) DECLARE ArrayList
ArrayList<Button> buttons;

void setup() {
  size(400, 400);
  //2) INSTANTIATE arraylist using CONSTRUCTOR function
  buttons = new ArrayList<Button>();

  //3) POPULATE arrayList with a for loop
  for (int i = 0; i < 10; i++) {
    //A) Declare and instantiate a button
    Button b = new Button(random(width), random(height), 20);
    //B) ADD button to arrayList
    buttons.add(b);
  }
}

void draw() {
  background(255);
  //4) Use ENHANCED FOR LOOP to call functions for each object
  for (Button b : buttons) {
    b.update();
  }
}

void mouseClicked() {
  for (Button b : buttons) {
    b.buttonMouseClicked();
  }
}
