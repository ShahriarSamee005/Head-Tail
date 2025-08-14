class Countrun {
  int total =0;
  int target =0;

  void add(int number){
    total += number;
  }

  int getTotal() {
    return total;
  }
  int getTarget() {
    return target;
  }
  void reset(){
    target = total + 1;
    total=0;
  }
}