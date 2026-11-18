//1) DECLARE ArrayList
ArrayList<Button> buttons;
float r = 10;

void setup() {
  size(400, 400);
  //2) INSTANTIATE arraylist using CONSTRUCTOR function
  buttons = new ArrayList<Button>();

  //3) POPULATE arrayList with a for loop
  for (int x = 0+int(r); x < width; x+=(r*2)) {
    for (int y = 0+int(r); y < height; y+=(r*2)) {
      //A) Declare and instantiate a button
      Button b = new Button(x,y,r);
      //B) ADD button to arrayList
      buttons.add(b);
    }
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
