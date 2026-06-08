
int n = 5;

int [n]ball;
int [n]ballx;
int [n]bally;
int [n]ballvx;
int [n]ballvy;


int mode;

final int intro = 0;
final int game = 1;
final int pause = 2;
final int gameover = 3;
final int options = 4;

void setup(){
  int i = 0;
  while (i < n){
    ball[i] = i;
    ballx[i] = i * 5 + 100;
    bally[i] = height/2;
  }
  

  
  
  mode = game;
  
  size(1200, 800);
  
}

void draw(){
  
  
  if (mode == intro){
    intro();
  }else if (mode == game){
    game();
  }else if (mode == pause){
    pause();
  }else if (mode == gameover){
    gameover();
  }else if (mode == options){
    options();
  }else{
  println("error");
  }
  
}
