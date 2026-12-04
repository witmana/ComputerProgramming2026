//RECURSION is when a function calls itself
//make sure you have a CONDITION that prevents INFINITE LOOPS

void setup(){
  size(400,400);
  //test of function
  drawEllipses(width/2,height/2, 100);
}

//let's create the custom function that will call itself
void drawEllipses(float x, float y, float radius){
  //draw the "primary" ellipse
  fill(125+radius, 0, 255-radius);
  ellipse(x, y, radius*2, radius*2);
  //set a CONDITION to prevent the infinite loop
  if(radius > 5){
    drawEllipses(x-radius,y,radius/2);
    drawEllipses(x+radius,y,radius/2);
  }
}
