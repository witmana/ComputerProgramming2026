//1) DECLARE
Button b;

void setup(){
  size(400,400);
  //2) INSTANTIATE with CONSTRUCTOR function
  b = new Button(width/2, height/2, 20);
}

void draw(){
  background(255);
  //3)Call class FUNCTIONS
  b.update();
}

void mouseClicked(){
  b.buttonMouseClicked();
}
