/*
LossScreen class for Donkey Kong
Author: Brandon Surpris
Date: 2024.6.4
*/
 
class LossScreen extends Screen
{
  
  //Draw loss screen to sketch window
  void drawMe()
  {
    fill(255);
    background(0);
    textAlign(CENTER);
    textSize(50);
    text("Game Over", width/2, height/2);
    textSize(20);
    text("Press c Key to Continue to Title Screen", width/2, height/1.5);
    
  }

  //Empty function needed from parent class
  void processMouse()
  {
  }

  //If mouse pressed change screen to title screen 
  void processKey()
  {
    if(key == 'c' || key == 'C')
    {
    currentScreen = theTitle;
    }
  }
  
}
