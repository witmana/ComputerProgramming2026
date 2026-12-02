//This will demo how to make a color GRADIENT
//the function lerpColor INTERPOLATES between two colors

color one, two;
int gradientSize = 40;

void setup() {
  size(400, 400);
  one = #B54EFA;
  two = #4EFAF8;

  noStroke();
  for (int x = 0; x < width; x += gradientSize) {
    float amt = map(x, 0, width, 0, 1);
    fill(lerpColor(one, two, amt));
    rect(x, 0, gradientSize, height/2);
  }
}

void draw() {
  float amt = map(mouseX, 0, width, 0, 1);
  fill(lerpColor(one, two, amt));
  rect(0, height/2, width, height);
  println(amt);
}
