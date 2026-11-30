//train whistle Sound Effect from <a href="https://pixabay.com/sound-effects/?utm_source=link-attribution&utm_medium=referral&utm_campaign=music&utm_content=102834">Pixabay</a>

//import the sound library
import processing.sound.*;

float timeLength = 60; // the number to count up to
float timerValue = 0; //count of the current timer

SoundFile ding;

Train train;

//declare a SoundFile
SoundFile whistle;

void setup() {
  size(400, 400);
  //load the sound effect from the data folder
  whistle = new SoundFile(this, "train-whistle.wav");

  train = new Train(random(100, 300), random(0.5, 2));
  
  ding = new SoundFile(this, "pling.wav");
}

void draw() {
  background(255);

  train.update();
  
  IncrementTimer();
}

void IncrementTimer(){
  timerValue += 1;
  
  //has timer reached the appropriate time
  if(timerValue >= timeLength){
    //time is up
    timerValue = 0;
    
    ding.play();
    background(random(255),random(255),random(255));
  }
}

void keyPressed(){
 //press space to toot the horn! But don't allow it to keep starting
 if(key == ' ' && !whistle.isPlaying()){
   whistle.play();
 }

}
