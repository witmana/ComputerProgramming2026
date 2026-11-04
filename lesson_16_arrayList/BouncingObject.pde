//Here is where I will define the BouncingObject Class
//We will define the Object's PROPERTIES (aka VARIABLES) and BEHAVIORS (aka FUNCTIONS)

//DECLARE with keyword "class" and CLASS NAME
class BouncingObject {
  //DECLARE object properties for POSITION and VELOCITY
  float x, y, vx, vy, r;
  color c;
  PImage image;

  //Declare a CONSTRUCTOR function that will allow me to initialize variables
  //CONSTRUCTOR functions always have the same NAME as the class
  BouncingObject(float xIn, float yIn, float vxIn, float vyIn, float rIn) {
    //Here I can write what I want to happen during INSTANTIATION
    x = xIn;
    y = yIn;
    vx = vxIn;
    vy = vyIn;
    r = rIn;
    c = #CB3535;
    c = color(random(255), random(255), random(255));
  }

  //You can create more CONSTRUCTORS with different #/type of PARAMETERS
  //Functions can have the same name, so long as they have differet Parameters
  //This is called OVERLOADING, we've seen it with rect, fill etc.
  BouncingObject() {
    x = random(r, width-r);
    y = random(r, height-r);
    vx = random(1, 10);
    vy = random(1, 10);
    r = random(5, 30);
    c = color(random(255), random(255), random(255));
    image = loadImage("balloon.png");
    image.resize(int(2*r), int(2*r));
  }

  //DECLARE ball BEHAVIORS aka FUNCTIONS
  void updatePosition() {
    x += vx;
    y += vy;
  }

  void checkEdges() {
    if (x < 0+r || x > width-r) {
      vx*=-1;
    }
    if (y < 0+r || y > height-r) {
      vy*=-1;
    }
  }

  void wrapEdges() {
    if (x > width+r) {
      x = 0 - r;
    } else if (x < 0 - r) {
      x = width + r;
    }

    if (y > height+r) {
      y = 0 - r;
    } else if (y < 0 - r) {
      y = height + r;
    }
  }

  void drawObject() {
    fill(c);
    //ellipse(x, y, r*2, r*2);
    tint(c);
    image(image,x,y);
  }
}
