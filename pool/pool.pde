
int n = 8;

float [] ball;
float [] ballx;
float [] bally;
float [] ballvx;
float [] ballvy;

float tempvx;
float tempvy;

float balld = 50;

float strength = 0;
float f = .05;

boolean moving = false;


int mode;

final int intro = 0;
final int game = 1;
final int pause = 2;
final int gameover = 3;
final int options = 4;

void setup(){
  
  mode = game;
  
  ball = new float[n];
  ballx = new float[n];
  bally = new float[n];
  ballvx = new float[n];
  ballvy = new float[n];
  
  int i = 0;
  while (i < n){
    ball[i] = i;
    ballx[i] = i * 100 + 300;
    bally[i] = height/2;
    ballvx[i] = 0;
    ballvy[i] = 0;
    i++;
  }
  

  
  
  
  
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
