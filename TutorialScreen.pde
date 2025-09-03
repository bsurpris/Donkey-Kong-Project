/*
TutorialScreen class for Donkey Kong
Author: Brandon Surpris
Date: 2024.6.4
*/

class TutorialScreen extends Screen
{
  
   //Draw tutorial screen to sketch window
   void drawMe()
  {
    fill(255);
    background(0);
    textAlign(CENTER);
    textSize(20);
    text("Use Left and Right Arrow Keys To Move Left and Right", width/2, height/6);
    text("Use Space to Jump and Up Arrow to Climb When Under a Ladder", width/2, height/6*2);    
    text("When Climbing a Ladder you Cannot Move Left and Right While Overlapped With A Platform", width/2, height/6*3);
    text("Avoid Barrels and Reach Pauline to Win", width/2, height/6*4);  
    text("Press Any Key to Start", width/2, height/6*5);        
  }
  
  //Empty function needed from parent class
  void processMouse()
  {
  }
  
  //If key is pressed change current screen to the game screen
  void processKey()
  {
    mario.myLives = 2;
    currentScreen = theGame;
  }
}
