void game() {
  background(#42D340);

  int i = 0;
  while (i < n) {
    stroke(5);
    fill(255);
    circle(ballx[i], bally[i], balld);//drawing

    ballx[i] = ballx[i] + ballvx[i];//moving
    bally[i] = bally[i] + ballvy[i];

    if (ballvx[i] > 0) ballvx[i] = ballvx[i] - f;//friction
    if (ballvx[i] < 0) ballvx[i] = ballvx[i] + f;
    if (ballvy[i] > 0) ballvy[i] = ballvy[i] - f;
    if (ballvy[i] < 0) ballvy[i] = ballvy[i] + f;

    if (ballvx[i] < .1 && ballvx[i] > -.1 && ballvy[i] < .1 && ballvy[i] > -.1) {
      ballvx[i] = 0;
      ballvy[i] = 0;
    }

    i++;
  }

  if (mousePressed == true) {
    if (strength < 10) {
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
