//get Data and return and array of int
int[] getTable(String link){
  Table table = loadTable(link, "header");
  TableRow row = table.getRow(0);
  int[] arr = new int[table.getColumnCount()];
  
  for(int i = 0; i < table.getColumnCount(); i++){
    arr[i] = row.getInt(i);
  }
  return arr;
}
