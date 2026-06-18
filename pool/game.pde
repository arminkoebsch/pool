void game() {


  int i = 0;
  int c = 0;
  while (i < n) {//prevents play while balls are moving
    if (ballvx[i] == 0 && ballvy[i] == 0) {
      c++;
    }

    i++;
  }

  if (c == n) {
    moving = false;
  } else {
    moving = true;
  }

  print(strength);
  print("___");

  
  background(#42D340);

  //background 1000, 500
  
  
  noStroke();
  if (turn == true){
    fill(#24FFFA);
  } else{
    fill(#F72F2F);
  }
  rect(0, 0, width, 150);
  rect(0, 650, width, 200);
  rect(0, 0, 100, height);
  rect(1100, 0, 100, height);
  
  stroke(0);
  strokeWeight(5);
  fill(#76520D);
  rect(50, 100, 1100, 600);
  
  fill(#42D340);
  rect(100, 150, 1000, 500);

  i = 0;
  while (i < h) {
    fill(0);
    circle(holex[i], holey[i], holed);
    i++;
  }

  i = 0;
  while (i < n) {
    if (ballalive[i] == true) {
      stroke(5);
      if (i == 0) {
        fill(255);
      } else {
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
      while (b < n) {
        if (b != i && dist(ballx[i], bally[i], ballx[b], bally[b]) < balld && ballalive[i] == true && ballalive[b] == true) {//balls bouncing

          tempvx = ballvx[i]/2;
          tempvy = ballvy[i]/2;

          ballvx[i] = ((ballx[i] - ballx[b]) / (31 - strength));
          ballvy[i] = ((bally[i] - bally[b]) / (31 - strength));

          //ballvx[i] = ballvx[i] + tempvx;//momentum
          //ballvy[i] = ballvy[i] + tempvy;


          //ballvx[b] = (ballx[b] - ballx[i]) / ballvx[i] = ballvx[i] + tempvx;;
          //ballvy[b] = (bally[b] - bally[i]) / balld - (abs(ballvy[i])) * -1;
        }
        b++;
      }

      b = 0;
      while (b < h) {
        if (dist(ballx[i], bally[i], holex[b], holey[b])*2 < balld+holed) {
          if (ball[i] > 0) {
            ballalive[i] = false;
            ballvx[i] = 0;
            ballvy[i] = 0;
            if (turn == true){
              p1score++;
            }else{
              p2score++;
            }
            
          }
        }
        b++;
      }
    }


    i++;
  }

  if (mousePressed == true) {
    if (strength < 30) {
      strength = strength + .2;
    }
  } else if (moving == false) {
    strength = 0;
  } else if (strength > 0) {
    strength = strength - .2;
  } else {
    strength = 0;
  }
  
  
  if (Pmoving == true && moving == false){
    turn = !turn;
  }
  Pmoving = moving;
  
  textSize(50);
  textAlign(CENTER, CENTER);
  text(p1score, 100, 50);
  text(p2score, 1100, 50);
  
  if (p1score > n/2){
    winner = "B";
    mode = gameover;
  }
  if (p2score > n/2){
    winner = "R";
    mode = gameover;
  }
  if (p1score == n/2 && p2score == n/2){
    winner = "D";
    mode = gameover;
  }
  
  fill(#F57E2F);
  rect(50, 725, strength*36.66666, 50);
  
  noFill();
  rect(50, 725, 1100, 50);
}

void gameClicks() {

  if (moving == false) {
    ballvx[0] = ((ballx[0] - mouseX) / dist(mouseX, mouseY, ballx[0], bally[0])) * strength;
    ballvy[0] = ((bally[0] - mouseY) / dist(mouseX, mouseY, ballx[0], bally[0])) * strength;
  }
}
