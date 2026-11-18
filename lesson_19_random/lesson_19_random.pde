//This sketch will demo different applications of the random function
//random(float,float), returns a random float between those values

void setup() {
  size(400, 400);
  float randomNumber = random(10);
  println(randomNumber);

  float otherRandomNumber = random(10, 20);
  println(otherRandomNumber);

  //Sometimes you want a random INTEGER!!!
  //you can CONVERT float to int with the int() function
  int integerVersion = int(randomNumber);
  println(integerVersion);

  //When randomizing integers with a RANGE of values...
  //The result will INCLUDE the lower range, and EXCLUDE the upper range
  int diceRoll = int(random(1, 7));
  println("dice roll = " + diceRoll);

  rectMode(CENTER);
  //Random can do interesting things when combined with loops
  for (int i = 0; i < 1000; i++) {
    noStroke();
    fill(0, random(255), random(255), 125);
    rect(random(width), random(height), random(10, 40), random(20, 100));
  }

  //how about a coin flip?
  fill(255);
  for (int x = 0; x < width; x+=20) {
    for (int y = 0; y < height; y+=20) {
      int flip = int(random(2));
      if (flip == 0) {
        text("H", x, y);
      } else {
        text("T", x, y);
      }
    }
  }
}

void draw() {
  stroke(random(255),0,random(255));
  line(width/2,height/2,random(width),random(height));
}
