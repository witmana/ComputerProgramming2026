//This sketch is going to demo a simple IMAGE FILTER
//PImages are made up of PIXELS
//the PImage contains COORDINATE and COLOR of each pixel
//by retrieving the COLOR of the pixel at particular COORDINATES...
//we can make some fun effects

PImage image;

void setup() {
  image = loadImage("violets.png");
  image.resize(image.width/4, image.height/4);
  println(image.width);
  println(image.height);
  size(512, 512);
  //temporarily display image
  //image(image, 0 ,0);
  
  for(int i = 0; i < 20000; i++){
    //choose a random x and y coordinate
    int x = int(random(image.width));
    int y = int(random(image.height));
    
    //retrieve the COLOR at that coordinate
    color c = image.get(x,y);
    
    noStroke();
    //set fill to the pixel color
    fill(c);
    
    //OPTIONALLY randomize size of thhe ellipse
    int size = int(random(6,18));
    //draw something at the random coordinate
    ellipse(x, y, size,size);
  }
  
}
