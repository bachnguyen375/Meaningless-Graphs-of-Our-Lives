import gab.opencv.*;
import processing.video.*;
import java.awt.Rectangle;
import java.util.*;
import boofcv.processing.*;
import boofcv.struct.image.*;
import georegression.struct.point.*;
import boofcv.abst.feature.detect.interest.*;

Capture video;
OpenCV opencv;

//from boofcv
SimpleDetectDescribePoint ddp = Boof.detectSurf(true,ImageDataType.F32);
PImage capturedFace = null;   // store cropped face
boolean faceCaptured = false; // stop drawing when true
float x, y;
float a = random(-0.1,0.1);
boolean displayed = false;
int cX, cY, W, H;

void setup() {
  size(800, 600);
  textAlign(CENTER, CENTER);
  video = new Capture(this, 800, 600);
  opencv = new OpenCV(this, 800, 600);
  opencv.loadCascade(OpenCV.CASCADE_FRONTALFACE);  
  video.start();
}

void draw() {
  fill(0); 
  textSize(36);
  //text("Your Lucky Shape Chart!", width/2, height*3/4 + 50);
  if (faceCaptured && capturedFace != null) {
    // one-time drawn with boolean flag
    if(!displayed){
      background(0);
      displayed = true;
    
      ddp.process(capturedFace);
      //surface.setSize(capturedFace.width, capturedFace.height);
      List<Point2D_F64> location = ddp.getLocations();
      tablelize(location, cX, cY, H, W, "data/recorded_data.csv");
      for(int i = 0; i < location.size(); i++) {
    
        float radius = (float)ddp.getDetectDescribe().getRadius(i);
    // Get the feature's location
        Point2D_F64 p = location.get(i);
        pushMatrix();
        noFill(); 
        strokeWeight(0.5);
        translate(width/2-capturedFace.width/2, height/2-capturedFace.height/2);
        ellipse((float)p.x, (float)p.y, radius, radius);
        popMatrix();
        strokeWeight(1);
        x = (float)p.x/100;
        y = (float)p.y/100;
        func1(x, y, 1+x-y + a);
        }
      }
      a+= random(-0.05, 0.05);
      func1(x, y, 1+y-x + a);
      delay(1);
    //return;
  }

  else{recognition();}
}

void captureEvent(Capture c) {
  c.read();
}

void keyPressed(){
  if(key == ' '){
    opencv.loadImage(video);
    Rectangle[] faces = opencv.detect();

    if (faces.length > 0) {
      Rectangle f = faces[0];

    // crop the face from the video frame
      capturedFace = video.get(f.x, f.y, f.width, f.height);
      cX = f.x;
      cY = f.y;
      W = f.width;
      H = f.height;
      print(cX, cY, W, H);
    // stop camera capture
      video.stop();

      faceCaptured = true; // stop recognition loop
    }
  }
  if(key == '0'){noLoop();}
  if(key == '2'){loop();}
  
  if(key == 'n'){
    int[] arr = getTable("data/recorded_data.csv");
    func4(arr);
    func2(arr);
    func3(arr);
    func5(arr);
    legend();
    stroke(255,200);
    line(width/2, 0, width/2, height);
    line(0, height/2, width, height/2);
    noLoop();
  }
  
  if(key == 's'){saveImage();}
  if(key == 'd'){video.stop(); faceCaptured = true; displayImage("frames"); noLoop();}
}

//draw green square at recognized face
void recognition(){
opencv.loadImage(video);

  pushMatrix();
  translate(width, 0);
  scale(-1, 1);
  image(video, 0, 0);
  popMatrix();

  noFill();
  stroke(0, 255, 0);
  strokeWeight(3);
  Rectangle[] faces = opencv.detect();
  
  for (int i = 0; i < faces.length; i++) {
    int flippedX = width - (faces[i].x + faces[i].width);
    rect(flippedX, faces[i].y, faces[i].width, faces[i].height);
  }
}

// Mouse interaction to set new initial points
void mousePressed() {
  // Map mouse position to mathematical coordinates
  x = (mouseX - width/2) / 100.0;
  y = (mouseY - height/2) / 100.0;
  print(x,y);
  func1(x,y,a);
}
