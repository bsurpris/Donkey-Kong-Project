/*
Barrel class for DonkeyKong
Author: Brandon Surpris
Date: 2024.6.4
*/

class Barrel
{
  //x position of Barrel object
  float xPos;
  
  //y position of Barrel object
  float yPos;
  
  //x velocity of Barrel object
  int xSpeed;
  
  // force of gravity upon Barrel object
  int gravity;
  
  //track whether or not Barrel object is on a platform 
  boolean isOnPlatform;
  
  //Image used to display Barrel object
  PImage barrelImage;

  Barrel()
  {
    xPos = -10000;
    yPos = 1000;
    xSpeed = 0;
    gravity = 0;
    isOnPlatform = false;
    barrelImage = loadImage("Barrel.png");
  }
  
  Barrel(int x, int y)
  {
    xPos = x;
    yPos = y;
    xSpeed = 0;
    gravity = 0;
    isOnPlatform = true;
    barrelImage = loadImage("Barrel.png");
  }
  
   //Draw barrel to sketch window
   void drawMe()
   {
     imageMode(CENTER);
     image(barrelImage, xPos, yPos);
   }
  
  //Update barrel position
  void updatePosition()
  {
    xPos += xSpeed;
    yPos += gravity;
  }

 
  //Check if Barrel is on any platform in the game and set gravity if Barrel is not on a platform
  //Platform[]: Array of platforms in game
  void checkForGround(Platform[] platforms) 
  {
    
    //Store whether on not Barrel is on a platform
    boolean isOnPlatform = false;
    
    for (Platform platform : platforms) {
      if (isOnPlatform(platform)) {
        isOnPlatform = true;
        if (platform.type.equals("Left"))
        {
          xSpeed = 3;
        } 
        else if(platform.type.equals("Right"))
        {
          xSpeed = -3;
        }
        else if(platform.type.equals("Ground"))
        {
          xSpeed = -3;
        }
        else
        {
          xSpeed = 0;
        }
        gravity = 0;
      }
    }

    if (!isOnPlatform) 
    {
      gravity = 5;
      xSpeed = 0;
    }
  }

  //Check if Barrel is on top of a platform
  //Platform: Any platform in the game
  //Return: Return true if Barrel is on top of the platform and false if Barrel is not on the platform
  boolean isOnPlatform(Platform platform) 
  {
    if (xPos + 20 >= platform.startXPos && xPos - 20 <= platform.endXPos && yPos + 20 >= platform.yPos && yPos - 20 <= platform.yPos + 40) 
    {
      return true;
    }
    
    return false;
  }
}
