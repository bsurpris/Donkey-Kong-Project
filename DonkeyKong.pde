/*
Donkey Kong game main file
Author: Brandon Surpris
Date: 2024.6.4
*/

//In order game to run properly please install the sound library 
//The audio in your game folder may occasionally delete and cause an error when you the program is run. Go to your file and reinstall the mp3 through the right click option whenever this happens.

import static javax.swing.JOptionPane.*;
import javax.swing.*;
import processing.sound.*;

//Array to store platform objects
Platform[] thePlatforms;

//Array to store barrel objects
Barrel[] theBarrels;

//Array to store ladder objects
Ladder[] theLadders;

//The current screen object being displayed
Screen currentScreen;

//The game death screen object
DeathScreen deathScreen;

//The title screen object
TitleScreen theTitle;

//The main game screen object
GameScreen theGame;

//The game loss screen object
LossScreen theLoss;

//The game victory screen object
VictoryScreen theVictory;

//The tutorial screen object 
TutorialScreen theTutorial;

//The mario object
Mario mario;

//Soundfile object for background music
SoundFile backgroundMusic;

//Font object with Donkey Kong font
PFont donkeyKong;

//Image object with image of mario
PImage marioImage;

void setup()
{

  size(900, 800);
  
  thePlatforms = new Platform[7];
   
  thePlatforms[0] = new Platform("Ground", height-10);
  thePlatforms[1] = new Platform("Left", height-110);
  thePlatforms[2] = new Platform("Right", height-210);
  thePlatforms[3] = new Platform("Left", height-310);
  thePlatforms[4] = new Platform("Right", height-410);
  thePlatforms[5] = new Platform("Left", height-510);
  thePlatforms[6] = new Platform("Top", height-610);
  
  theLadders = new Ladder[7];
  
  theLadders[0] = new Ladder(thePlatforms[0], 700);
  theLadders[1] = new Ladder(thePlatforms[1], 150);
  theLadders[2] = new Ladder(thePlatforms[2], 750);
  theLadders[3] = new Ladder(thePlatforms[3], 200);
  theLadders[4]= new Ladder(thePlatforms[4], 700);
  theLadders[5] = new Ladder(thePlatforms[5], 375);
  theLadders[6] = new Ladder(thePlatforms[2], 600);

 
  mario = new Mario();
  
  theGame = new GameScreen();
  theTitle = new TitleScreen();
  deathScreen = new DeathScreen();
  theLoss = new LossScreen();
  theVictory = new VictoryScreen();
  theTutorial = new TutorialScreen();
  
  currentScreen = theTitle;
  
  backgroundMusic = new SoundFile(this,"DKTheme.mp3");
  backgroundMusic.loop();
  backgroundMusic.amp(0.25);
  
  donkeyKong = createFont("DonkeyKong.ttf", 128);  
  
  marioImage = loadImage("MarioRight.png");
}

void draw()
{
  currentScreen.drawMe();
}

void keyPressed()
{
  currentScreen.processKey();
}
