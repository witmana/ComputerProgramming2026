//Kaleidoscope Challenge:
//1) Add a y variable and y velocity
//2) Draw a second shape (like an ellipse) at x and y
//3) Make the conditions for the y variable DIFFERENT than the x
//4) BONUS: Make the pinwheel draw at your mouse location

float angle, x, vx, y, vy, angularVelocity;
int spokes = 5;

void setup() {
  size(400, 400);
  x = 0;
  vx = 1;
  y = 50;
  vy = 2;
  angularVelocity = 0.05;
}

void draw() {
  background(255);
  translate(mouseX, mouseY);
  rotate(angle);
  fill(x, 0, 255-x);
  for (int i = 0; i < spokes; i++) {
    //add second shape here
    fill(x, 0, 255-x);
    rect(x, 0, 100, 20);
    fill(255-y, y, 0);
    ellipse(x,y,30,30);
    rotate(TWO_PI/spokes);
  }
  
  //if rects reach the edge of screen, switch direction of velocity
  if(x > 150 || x < -150){
    vx*=-1;
    angularVelocity*=-1;
  }
  println(x);
  
  if(y > 100 || y < -150){
    vy*=-1;
  }
  
  x += vx;
  y += vy;
  angle += angularVelocity;
}
