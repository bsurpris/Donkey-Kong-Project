/*
base class for all screen classes
Author: Brandon Surpris
Date: 2024.06.4
*/
 
abstract class Screen {
  /**
   must be implemented, draws the screen
   */
  abstract void drawMe();

  /**
   must be implemented, handles mouse input
   (can be left empty if no mouse input)
   */
  abstract void processMouse();

  /**
   must be implemented, handles keyboard input
   (can be left empty if no mouse input)
   */
  abstract void processKey();
}
