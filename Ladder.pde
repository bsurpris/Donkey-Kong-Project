/*
Ladder class for Donkey Kong
Author: Brandon Surpris
Date: 2024.6.4
*/

class Ladder
{
  //Platform that ladder lives on
  Platform myPlatform;
  
  //Store left most x-position of ladder
  float leftXPos;
  
  //Store right most x-position of ladder
  float rightXPos;
  
  //Store top y-position of ladder
  float topYPos;
  
  //Store bottom y-postion of ladder
  float bottomYPos;
  
  //Setcolor of ladder
  int myColor;
  
  Ladder()
  {
    myPlatform = thePlatforms[0];
    bottomYPos = 0;
    topYPos = 0;
    leftXPos = 0;
    rightXPos = 0 ;
    myColor = 0;
  }
  
  Ladder(Platform platform, int x)
  {
    myPlatform = platform;
    bottomYPos = platform.yPos;
    topYPos = platform.yPos - 115;
    leftXPos = x-30;
    rightXPos = x+30;
    myColor = #55DFE3;
  }
  
  //Draw Ladder to sketch window
  void drawMe()
  {
    strokeWeight(5);
    stroke(myColor);
    //draw ladder side bars
    line(leftXPos,bottomYPos, leftXPos,topYPos+20);
    line(rightXPos,bottomYPos, rightXPos,topYPos+20);    
    //draw ladder rungs
    line(leftXPos,bottomYPos-30, rightXPos,bottomYPos - 30);
    line(leftXPos,bottomYPos-60, rightXPos,bottomYPos - 60);
    line(leftXPos,bottomYPos-90, rightXPos,bottomYPos - 90);
  }
  
} 
