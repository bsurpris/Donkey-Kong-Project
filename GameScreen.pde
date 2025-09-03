/*
GameScreen class for Donkey Kong
Author: Brandon Surpris
Date: 2024.6.4
*/

class GameScreen extends Screen
{
  //Image used for Donkey Kong
  PImage donkeyKong;
  
  //Image used for the Barrel Stack
  PImage barrelStack;
  
  //Image used for Pauline
  PImage pauline;

  GameScreen()
  {
    donkeyKong = loadImage("DonkeyKongImage.png");
    barrelStack = loadImage("BarrelStack.png");
    pauline = loadImage("Pauline.png");

    theBarrels = new Barrel[7];

    theBarrels[0] = new Barrel(50, 265);
    theBarrels[1] = new Barrel();
    theBarrels[2] = new Barrel();
    theBarrels[3] = new Barrel();
    theBarrels[4] = new Barrel();
    theBarrels[5] = new Barrel();
    theBarrels[6] = new Barrel();
  }

  //Draw game screen to sketch window
  void drawMe()
  {
    setUpScreen();
  }

  //Run movement functions based on key pressed
  void processKey()
  {
    if (keyCode == LEFT)
    {
      mario.moveLeft();
    }

    if (keyCode == RIGHT)
    {
      mario.moveRight();
    }

    if (mario.isOnLadder(theLadders) == false)
    {
      if (key == ' ')

      {
        mario.jump();
      }
    }


    if (mario.isOnLadder(theLadders) == true)
    {
      if (keyCode == UP)
      {
        mario.ascendLadder();
      }
    }
  }

  //Empty function needed from parent class
  void processMouse()
  {
  }

  //Draw game elements to sketch window and run functions neccessary for game to run
  void setUpScreen()
  {
    background(0);
    for (int x = 0; x < theBarrels.length; x++)
    {
      if (theBarrels[x].yPos == 280)
      {
        if (x < theBarrels.length - 1)
        {
          theBarrels[x+1].xPos = 50;
          theBarrels[x+1].yPos = 265;
        } 
        else
        {
          theBarrels[0].xPos = 50;
          theBarrels[0].yPos = 265;
        }
      }
      
      theBarrels[x].drawMe();
      theBarrels[x].updatePosition();
      theBarrels[x].checkForGround(thePlatforms);
    }

    mario.drawMe();
    mario.update();
    mario.checkForBarrel(theBarrels);
    mario.fall();

    if (mario.isOnLadder(theLadders) == false )
    {
      mario.checkForGround(thePlatforms);
    }

    for (Platform platform : thePlatforms)
    {
      platform.drawMe();
    }

    for (Ladder ladder : theLadders)
    {
      ladder.drawMe();
    }

    drawLives(mario);
    if (mario.xPos > 300 && mario.xPos < 450 && mario.yPos > 160 && mario.yPos < 174)
    {
      mario.victory();
    }
    
    image(pauline, 250, 170);
    image(donkeyKong, 200, 245);
    image(barrelStack, 80, 250);
  }

  //Draw images of mario in the top left corner depending of lives left of the sketch window
  void drawLives(Mario mario)
  {
    if (mario.myLives == 2)
    {
      image(marioImage, 50, 50);
      image(marioImage, 100, 50);
    } 
    else if (mario.myLives == 1)
    {
      image(marioImage, 50, 50);
    }
  }
}
