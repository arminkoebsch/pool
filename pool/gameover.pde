void gameover(){
  
  textSize(100);
  if (winner == "B"){
    fill(0, 0, 255);
    text("Blue Wins!", width/2, height/2);
  }
  if (winner == "R"){
    fill(255, 0, 0);
    text("Red Wins!", width/2, height/2);
  }
  if (winner == "D"){
    fill(#868282);
    text("Draw", width/2, height/2);
  }
  
}

void gameoverClicks(){
  
}
