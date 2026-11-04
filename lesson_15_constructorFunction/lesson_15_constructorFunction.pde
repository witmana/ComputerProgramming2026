//CHALLENGE: ADD a RADIUS VARIABLE to your BouncingObject Class
//Add the variable to your two CONSTRUCTORS

//CHALLENGE II: ADD a COLOR VARIABLE to your BouncingObject Class
//Add the variable to your two CONSTRUCTORS\
//Hint: color is a type

//This sketch will demo how to create a simple CLASS
//CLASSES should be created in SEPARATE TABS in PROCESSING
//CLASS NAMES should be CAPITALIZED

//Once we define a class, we can create an INSTANCE of the CLASS
//Each INSTANCE of the CLASS is called an OBJECT

//CHALLENGE: Create a second instance of a bouncing object

//1) DECLARE an object with TYPE (Class Name) and NAME
BouncingObject b;
BouncingObject c;
BouncingObject random;

void setup(){
  size(400,400);
  //2) INSTANTIATE the object by using keyword 'new'
  // and calling the class CONSTRUCTOR FUNCTION
  //CONSTRUCTOR functions have the same name as the class
  b = new BouncingObject(width/2, height/2, 4, 5, 15);
  c = new BouncingObject(100,100,3,4, 25);
  random = new BouncingObject();
}

void draw(){
  //4) call class functions with DOT SYNTAX
  b.updatePosition();
  b.checkEdges();
  b.drawObject();
  
  c.updatePosition();
  c.checkEdges();
  c.drawObject();
  
  random.updatePosition();
  random.checkEdges();
  random.drawObject();
  
  
}
