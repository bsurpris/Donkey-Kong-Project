/*
Platform class for Donkey Kong
Author: Brandon Surpris
Date: 2024.6.4
*/

class Platform
{
  //Store type of platform
  String type;
  
  //Store y position of platform
  float yPos;
  
  //Left most x position of platform
  float startXPos;
  
  //Right most x position of platform
  float endXPos;
  
  //Set color of platform
  int myColor;
  
   Platform()
   {
    type = "NULL";
    yPos = 0;
    startXPos = 0;
    endXPos = 0;
    myColor = #A72929;
   }
 
  Platform(String platformType, float y)
  {
    type = platformType;
    yPos = y;
    myColor = #A72929;
  }
  
  //Draw platform to sketch window
  void drawMe()
  {
    
    if(type.equals("Right"))
    {
      startXPos = 100;
      endXPos = width;
    }
    
    else if(type.equals("Left"))
    {
      startXPos = 0;
      endXPos = width-100;
    }
    
    else if(type.equals("Ground"))
    {
      startXPos = 0;
      endXPos = width;
    }
    
    else if(type.equals("Top"))
    {
      startXPos = 150;
      endXPos = 450;
    }
    
    stroke(myColor);
    strokeWeight(10);
    line(startXPos,yPos,endXPos,yPos);
  }
  
}
