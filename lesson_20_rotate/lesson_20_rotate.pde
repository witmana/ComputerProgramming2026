//This sketch will demo how to use the ROTATE function
//the rotate function rotates the COORDINATE SYSTEM around the ORIGIN
//it rotates the specified # of RADIANS, there are 2PI radians in 360 degrees

size(400,400);

//you can ISOLATE translations and rotations so they don't affect other drawing
//ISOLATE by 'wrapping' the translations in pushMatrix() and popMatrix()
//pushMatrix() 'saves' a coordinate system, and popMatrix() retrieves it

pushMatrix();
rotate(PI/8);
rect(0,0, 100, 20);


//modifications to the coordinate system are CUMULATIVE
rotate(PI/8);
rect(width/2,height/2,100,20);
popMatrix();

rect(0,0,100,20);

//the translate() function MOVES THE ORIGIN
translate(width/2,height/2);
rect(0,0,100,20);
rotate(PI/8);
rect(0,0,100,20);
rotate(PI/8);
rect(0,0,100,20);
