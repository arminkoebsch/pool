void game() {
  print(ballvx[0]);
  
  background(#42D340);
  
  //background 1000, 500
  noStroke();
  fill(#24FFFA);
  rect(0, 0, width, 150);
  rect(0, 650, width, 200);
  rect(0, 0, 100, height);
  rect(1100, 0, 100, height);

  int i = 0;
  while (i < n) {
    stroke(5);
    if (i == 0) {
      fill(255);
    } else{
      fill(0);
    }
    circle(ballx[i], bally[i], balld);//drawing

    ballx[i] = ballx[i] + ballvx[i];//moving
    bally[i] = bally[i] + ballvy[i];

    if (ballvx[i] > 0) ballvx[i] = ballvx[i] - f;//friction
    if (ballvx[i] < 0) ballvx[i] = ballvx[i] + f;
    if (ballvy[i] > 0) ballvy[i] = ballvy[i] - f;
    if (ballvy[i] < 0) ballvy[i] = ballvy[i] + f;

    if (ballvx[i] < .1 && ballvx[i] > -.1 && ballvy[i] < .1 && ballvy[i] > -.1) {//stopping
      ballvx[i] = 0;
      ballvy[i] = 0;
    }
    
    if (ballx[i] - balld/2 < 100 || ballx[i] + balld/2 > 1100) {//edge bouncing
      ballvx[i] = ballvx[i] * -1;
    }
    if (bally[i] - balld/2 < 150 || bally[i] + balld/2 > 650) {
      ballvy[i] = ballvy[i] * -1;
    }
    
    int b = 0;
    while (b < n){
      if (b != i && dist(ballx[i], bally[i], ballx[b], bally[b]) < balld){//balls bouncing
      
        ballvx[i] = (ballx[i] - ballx[b]) / balld - abs(ballvx[i]);
        ballvy[i] = (bally[i] - bally[b]) / balld - abs(ballvy[i]);
        
        
        
        //ballvx[b] = (ballx[b] - ballx[i]) / balld - (abs(ballvx[i])) * -1;
        //ballvy[b] = (bally[b] - bally[i]) / balld - (abs(ballvy[i])) * -1;
      }
      b++;
    }


    i++;
  }

  if (mousePressed == true) {
    if (strength < 30) {
      strength = strength + .1;
    }
  } else {
    strength = 0;
  }
}

void gameClicks() {


  ballvx[0] = ((ballx[0] - mouseX) / dist(mouseX, mouseY, ballx[0], bally[0])) * strength;
  ballvy[0] = ((bally[0] - mouseY) / dist(mouseX, mouseY, ballx[0], bally[0])) * strength;
}
