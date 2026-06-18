
int n = 10;

float [] ball;
float [] ballx;
float [] bally;
float [] ballvx;
float [] ballvy;
boolean [] ballalive;

float [] holex;
float [] holey;
float holed = 90;

int h = 6;

float tempvx;
float tempvy;

float balld = 50;

float strength = 0;
float f = .05;

boolean moving = false;
boolean Pmoving = false;

boolean turn = false;
int p1score = 0;
int p2score = 0;
String winner = "Draw";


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
  ballalive = new boolean[n];
  
  holex = new float[h];
  holey = new float[h];
  
  int i = 0;
  while (i < n){
    ball[i] = i;
    ballx[i] = i * 100 + 150;
    bally[i] = height/2;
    ballvx[i] = 0;
    ballvy[i] = 0;
    ballalive[i] = true;
    i++;
  }
  
  holex[0] = 100;
  holey[0] = 150;
  
  holex[1] = width/2;
  holey[1] = 150;
  
  holex[2] = 1100;
  holey[2] = 150;
  
  holex[3] = 100;
  holey[3] = 650;
  
  holex[4] = width/2;
  holey[4] = 650;
  
  holex[5] = 1100;
  holey[5] = 650;
  
  
  
  
  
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
