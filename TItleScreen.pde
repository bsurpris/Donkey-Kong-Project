/*
TitleScreen class for Donkey Kong
Author: Brandon Surpris
Date: 2024.6.4
*/

class TitleScreen extends Screen
{
  //Draw title screen to sketch window
  void drawMe()
  {
    fill(255);
    background(0);
    textAlign(CENTER);
    textSize(100);
    textFont(donkeyKong);
    text("Donkey Kong", width/2, height/3);
    textSize(20);
    text("Press Any Key to Continue", width/2, height/1.5);
    mario.myLives = 2;
  }
  
  //Empty function needed from parent class
  void processMouse()
  {
  }
  
  //If key is pressed re-initialize GameScreen and change screen to game screen
  void processKey()
  {
    theGame = new GameScreen();
    currentScreen = theTutorial;
  }
}
