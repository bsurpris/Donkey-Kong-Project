/*
DeathScreen class for DonkeyKong
Author: Brandon Surpris
Date: 2024.6.4
*/

class DeathScreen extends Screen
{
   //Draw death screen to sketch window
   void drawMe()
  {
    fill(255);
    background(0);
    drawLives(mario);
    textAlign(CENTER);
    textSize(50);
    text("How high will you climb?", width/2, height/2);
    textSize(20);
    text("Press c Key to Continue", width/2, height/1.5);
  }
  
  //Draw images of mario in the top left corner depending of lives left of the sketch window
  void drawLives(Mario mario)
  { 
    if(mario.myLives == 2)
    {
     image(marioImage, 50, 50);
     image(marioImage, 100, 50);
    }
    else if(mario.myLives == 1)
    {
      image(marioImage, 50, 50);
    }    
    
  }
  
  //Empty function needed from parent class
  void processMouse()
  {
  }
  
   //If key is pressed re-initialize GameScreen and change screen to game screen
   void processKey()
   {
     if(key == 'c' || key == 'C')
    {
     theGame = new GameScreen();
     currentScreen = theGame;
    }
    
   }
}
