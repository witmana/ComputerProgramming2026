//This sketch will illustrate a special kind of randomness...
//called PERLIN NOISE

//we will create a graph to visualize the randomness
float x, y, perlinY, t;

void setup(){
  size(400,400);
  strokeWeight(3);
}

void draw(){
  y = random(height);
  //Perlin noise returns a value between 0 and 1
  //you can use the MAP FUNCTION to convert it to a better range
  perlinY = map(noise(t), 0, 1, 0, height);
  x++;
  stroke(0);
  point(x,y);
  stroke(255,0,0);
  point(x, perlinY);
  line(x,height,x,perlinY);
  //The SMALLER the t increment, the SMOOTHER the resulting noise will appear
  t += 0.01;
}
