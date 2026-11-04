//This sketch will demo how to use an ARRAYLIST to organize OBJECTS
//The ARRAYLIST stores a LIST of OBJECTS...it makes managing them easy

//CHALLENGE CHECK-IN - Add a SECOND object to your ARRAYLIST

//1) DECLARE the ARRAYLIST
//ArrayList names are typically plural
ArrayList<BouncingObject> bouncingObjects;

void setup() {
  //size(400, 400);
  fullScreen();

  //2) Instantiate ARRAYLIST with CONSTRUCTOR FUNCTION
  bouncingObjects = new ArrayList<BouncingObject>();

  //Populate the ARRAYLIST with OBJECTS
  //a) DECLARE object
  BouncingObject b;
  //b) Call CONSTRUCTOR function
  b = new BouncingObject();
  //c) ADD the OBJECT to the ARRAYLIST
  bouncingObjects.add(b);

  BouncingObject c;
  //b) Call CONSTRUCTOR function
  c = new BouncingObject();
  //c) ADD the OBJECT to the ARRAYLIST
  bouncingObjects.add(c);

  //use a FOR loop
  for (int i = 0; i < 100; i++) {
    //a) DECLARE object
    BouncingObject d;
    //b) Call CONSTRUCTOR function
    d = new BouncingObject();
    //c) ADD the OBJECT to the ARRAYLIST
    bouncingObjects.add(d);
  }
}


void draw() {
  //You can access individual objects in the ARRAYLIST with their INDEX
  bouncingObjects.get(0).updatePosition();
  bouncingObjects.get(0).checkEdges();
  bouncingObjects.get(0).drawObject();

  bouncingObjects.get(1).updatePosition();
  bouncingObjects.get(1).checkEdges();
  bouncingObjects.get(1).drawObject();
  
  //Use ENHANCED FOR LOOP aka "FOR EACH LOOP" to cycle through OBJECTS in an ARRAYLIST
  //"FOR EACH object in my ARRAYLIST...do whatever is in the code block
  //for(ClassName objectName: arrayListName){}
  for(BouncingObject object: bouncingObjects){
    object.updatePosition();
    object.drawObject();
  } 
  
}
