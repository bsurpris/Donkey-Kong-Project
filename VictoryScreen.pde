/*
VictoryScreen for Donkey Kong
Author: Brandon Surpris
Date: 2024.6.4
*/

class VictoryScreen extends Screen
{
  
   //Draw tutorial screen to sketch window
   void drawMe()
  {
    background(0);
    fill(255);
    textAlign(CENTER);
    textSize(50);
    text("You Win!", width/2, height/2);
    textSize(20);
    text("Press c Key to Continue to Title Screen", width/2, height/1.5);
    mario.myLives = 2;
  }
  
  //Empty function needed from parent class
  void processMouse()
  {
  }
  
  //If key is pressed change current screen to the title screen
  void processKey()
  {
    if(key == 'c' || key == 'C')
    {
    currentScreen = theTitle;
    }
  }
}
