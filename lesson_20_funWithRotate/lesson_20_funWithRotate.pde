
float angle, x;

void setup(){
  size(400,400);
  x = 0;
}

void draw(){
  translate(width/2,height/2);
  rotate(angle);
  rect(x,0,100,20);
  x += 0.2;
  angle += 0.1;
}
