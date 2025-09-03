/*
Mario class for Donkey Kong
Author: Brandon Surpris
Date: 2024.6.4
*/

class Mario
{

  //Track Mario lives
  int myLives;

  //Track Mario x position
  float xPos;

  //Track Mario y position
  float yPos;

  //Set gravity for Mario
  float gravity;

  //Track Mario y velocity
  float ySpeed;

  //Check if Mario object is jumping
  boolean isJumping;

  //Check if Mario object is on platform
  boolean isOnPlatform;

  //Store current Mario image
  PImage currentImage;

  //Store right facing Mario image
  PImage marioImageRight;

  //Store left facing Mario image
  PImage marioImageLeft;

  Mario()
  {
    myLives = 2;
    xPos = 100;
    yPos = height - 50;
    gravity = 0;
    ySpeed = 0;
    isJumping = false;
    isOnPlatform = false;
    marioImageRight = loadImage("MarioRight.png");
    marioImageLeft = loadImage("MarioLeft.png");
    currentImage = marioImageRight;
  }

  //Draw Mario to sketch window
  void drawMe()
  {
    stroke(0);
    image(currentImage, xPos, yPos);
  }
  
  //Check if Mario is standing on any platform in game
  //Platform[]: Array of platforms in game
  void checkForGround(Platform[] platforms) {

    isOnPlatform = false;
    for (Platform platform : platforms) 
    {
      if (isOnPlatform(platform) == true ) 
      {
        isOnPlatform = true;

        gravity = 0;
        isJumping = false;
        ySpeed = 0;
      }

      if (isOnPlatform == false) 
      {
        gravity = 2;
      }
    }
  }
  
  //Check if Mario is standing on a platform in game
  //Platform: A platform object in game
  //Return: Return true if Mario is on the platform and return false if Mario is not on the platform
  boolean isOnPlatform(Platform platform) 
  {
    if (xPos + 20 >= platform.startXPos && xPos - 20 <= platform.endXPos && yPos + 15 >= platform.yPos - 6  && yPos - 15 <= platform.yPos + 5)
    {
      return true;
    }
    return false;
  }
  
  //Check if Mario is overlapping with a platform
  //Platform[]: Array of platforms used in game
  //Return: Return true if Mario is overlapping with platform and false if Mario is not overlapping with a platform
  boolean isOverlappingPlatform(Platform[] platforms)
  {
    for (Platform platform : platforms)
    {
      for (float y = yPos - 15; y < yPos + 13; y++)
      {
        if (y >= platform.yPos - 5 && y <= platform.yPos + 5)
        {
          return true;
        }
      }
    }
    return false;
  }

  //Mario moves to the right
  void moveRight()
  {
    currentImage = marioImageRight;
    if (xPos != width && isOverlappingPlatform(thePlatforms) == false)
    {
      xPos += 10;      
   }
  }

  //Mario moves to the left
  void moveLeft()
  {
    currentImage = marioImageLeft;
    if (xPos != 0 && isOverlappingPlatform(thePlatforms) == false)
    {
      xPos -= 10;      
    }
  }

  //Mario falls down
  void fall()
  {
    yPos += gravity;
  }

  //allow mario object to jump however it can not jump onto ladders
  void jump()
  {
    if (!isJumping && isOnPlatform)
    {
      isJumping = true;
      yPos -= 5;
      ySpeed = -17;
    }
  }
  
  //Update Mario y position
  void update()
  {
    yPos += gravity;
    if (isJumping)
    {
      yPos += ySpeed;
      ySpeed += 2;

      if (ySpeed > 0)
      {
        isJumping = false;
      }
      
    }
  }

  //Mario loses a life and goes back to start point
  void death()
  {
    myLives -= 1;
    xPos = 100;
    yPos = 770;
    if (myLives == 0)
    {
      currentScreen = theLoss;
    } 
    else
    {
      currentScreen = deathScreen;
    }
  }
  
  //check if Mario is touching a barrel and run death function if barrel is touched
  //Barrel[]: Array of barrels used in game
  void checkForBarrel(Barrel[] barrels)
  {
    for (Barrel barrel : barrels)
    {
      
      //store distance between barrel and mario object
      float distance = dist(xPos, yPos, barrel.xPos, barrel.yPos);

      if (distance <= 25 )
      {
        JOptionPane.showMessageDialog(null, "You were hit!" );
        death();
      }
    }
  }

  //Mario moves upward on a ladder
  void ascendLadder()
  {
    yPos -= 10;
  }

  //Check if Mario is on a ladder or not
  //Ladder[]: Array of ladders in game
  //Return: return true if Mario is on a ladder and false if Mario is not on a ladder
  boolean isOnLadder(Ladder[] ladders)
  {
    for (Ladder ladder : ladders)
    {
      if (xPos >= ladder.leftXPos && xPos <= ladder.rightXPos && yPos <= ladder.bottomYPos && yPos >= ladder.topYPos)
      {
        return true;
      }
    }
    return false;
  }
  
  //Display message that you reached the top and change currrent screen to victory screen
  void victory()
  {
    JOptionPane.showMessageDialog(null, "You made it!" );
    xPos = 100;
    yPos = 770;
    currentScreen = theVictory;
  }
}
