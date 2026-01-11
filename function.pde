void func1(float x, float y, float a){ //Henon Map
  stroke(255,200);
  line(width/2, 0, width/2, height);
  line(0, height/2, width, height/2);
  stroke(255);
  
  for (int i = 0; i < 1000; i++) {
    float cosA = cos(a);
    float sinA = sin(a);
    
    // Henon Mapping
    float newX = x * cosA - (y - x*x) * sinA;
    float newY = x * sinA + (y - x*x) * cosA;
    
    // Update variables
    x = newX;
    y = newY;
    
    // Plot the point (scaled by 100)
    pushMatrix();
    translate(width/2, height/2);
    point(x * 100, y * 100);
    popMatrix();
  }
  
  // Slowly increase angle for animation
  a += 0.001;
}

void func2(int[] arr){  //tan(a)
  stroke(255,115,107);
  float a = 0.0;
  float inc = TWO_PI/arr[1];
  pushMatrix();
  translate(0, height/2);
  for (int i = 0; i <= width; i = i+4) {
    float heightMap = tan(a)*10;
    line(i, 0, i, heightMap);
    a = a + inc;
  }
  popMatrix();
}

void func3(int[] arr){  // y = a^x
  stroke(255, 111, 0, 150);
  pushMatrix();
  translate(width/2 + random(-arr[0], arr[0]), height/2);  // origin at center
  // flip Y axis so up is positive
  scale(1, -1);

  for (float x = -10; x <= 10; x += 0.001) {
    float y = pow(arr[3], x);

    // only draw if visible
    if (abs(y) < height) {
      point(x * 40, y * 20);  // scale x and y for better clarity
      point(- x * 40, - y * 20);
    }
  }
  popMatrix();
}

void func4(int[] arr){  //tree recursion
  stroke(125, 206, 19, 150);
  pushMatrix();
  translate(4*width/5, height);  
  branch(arr[4], PI/(arr[4]/10), arr);      
  popMatrix();
}

void func5(int[] arr){  //noise rising graph
  stroke(244, 208, 63);
  pushMatrix();
  translate(0, height);

  float pre = 0;
  float next = 0;

  for (int i = 0; i < width; i += 10) {
    line(i, -pre, i+10, -next);

    pre = next;

  // Add noise
    next += random(-arr[5], arr[5]); 
    if(next < 0){next = abs(next);}
  }
  popMatrix();
}

void legend(){
  stroke(255);
  fill(0);
  resetMatrix();
  rect(width/5 - 100, 3*height/5, 2*width/5 - 100, 4*height/5 - 330);
  fill(255);
  //stroke(0);
  textSize(18);
  
  //Legend at downleft corner
  text("LEGEND", width/5 + 10, 3*height/5+20);
  textSize(10);
  text("RED: Your Heartbeat when watching horror movies", width/5+10, 3*height/5+40);
  text("ORG: At x o'clock you wake up and think about life", width/5+10, 3*height/5+60);
  text("WHT: Your spiritual shape", width/5+10, 3*height/5+80);
  text("GRE: Your backyard tree height", width/5+10, 3*height/5+100);
  text("YEL: Money spent on toys vs ages", width/5+10, 3*height/5+120);
}

//for function4 to recursively drawtree
void branch(float len, float angle, int[] arr) {
  strokeWeight(map(len, 2, arr[4], 1, 4));
  line(0, 0, 0, -len);
  translate(0, -len);

  if (len > 10) {
    pushMatrix();
    rotate(angle);
    branch(len * 0.67, angle, arr);
    popMatrix();

    pushMatrix();
    rotate(-angle);
    branch(len * 0.67, angle, arr);
    popMatrix();
  }
}
