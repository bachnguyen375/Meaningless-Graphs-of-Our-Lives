//count the specialized point and put them in a csv file
void tablelize(List<Point2D_F64> location, int cX, int cY, int H, int W, String link){
  int fh = 0, el = 0, er = 0, cl = 0, cr = 0, li = 0, no = 0;
  Table table;
  table = loadTable(link, "header"); 
  table.clearRows();
  //Add a new row
  TableRow newRow = table.addRow();
  for(int i = 0; i < location.size(); i++ ) {
    Point2D_F64 p = location.get(i);
    x = (float)p.x + (width/2-W/2);
    y = (float)p.y + (height/2-H/2);
    //print(x,y);
    if(x > cX & y > cY & y < (cY+H/3)){
      fh += 1;
    }
    if(x > cX & y >= (cY+H/3) & y < (cY+2*H/3)){
      if(x < cX + W/3){el+=1;}
      if(x <= cX + 2*W/3){no+=1;}
      else{er+=1;}
    }
    else{
      if(x < cX + W/3){cl+=1;}
      if(x <= cX + 2*W/3){li+=1;}
      else{cr+=1;}
    }
  }
  //Save the updated table back to CSV
  
  newRow.setInt("forehead", fh);
  newRow.setInt("nose", no);
  newRow.setInt("eyes_left", el);
  newRow.setInt("eyes_right", er);
  newRow.setInt("cheek_left", cl);
  newRow.setInt("cheek_right", cr);
  newRow.setInt("lips", li);
  saveTable(table, link);

  println("CSV updated!");
}
