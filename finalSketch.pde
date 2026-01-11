//save image into frames folder
void saveImage(){
  saveFrame("frames/frame-####.png");
}

//display those images
void displayImage(String link){
  int x = 0, y = 0, count = 0;
  String[] files = listPaths(link);
  PImage[] imgs = new PImage[files.length];
  for (int i = 0; i < files.length; i++) {
    imgs[i] = loadImage(files[i]);
  }
  
  for (int i = 0; i < 16; i++) {
    if (imgs[i] != null) {
      image(imgs[i], x, y, width/4, height/4);
      x += width/4;
      count+=1;
      if (count >= 4){
        y += height/4;
        x = 0;
        count = 0;
      }
    }
  }
}
