Table musicData;
boolean showShapes = false;
void setup()
{
  size(900,700);
  //loads my listening data from the CSV
  musicData = loadTable("dear data 100 collection.csv", "csv");
}

  //R&B - pink 
  //Rap - blue
  //Pop - purple
  //House - green
  //Other - orange
  ////////////////
  //Studying - circle
  //Travelling - triangle
  //Getting ready - square
  //Relaxing - diamond

void draw() {
  background(255, 196, 196);

  // Title and subtitle
  fill(50);
  textAlign(CENTER);
  textSize(28);
  text("My spotify listening habits", width / 2, 50);
  textSize(15);
  text("Dear data 100 - Creative coding", width / 2, 80);

  //use same centre point for the rings and record label
  float centreX = width / 2;
  float centreY = 325;
  //num of spaces on each ring, from inside to outside (100 in total)
  int[] ringSizes = {12, 20, 28, 40};

  // draw four rings first so they are behind the shapes
  noFill();
  stroke(180, 120, 135);
  strokeWeight(1);
  for (int ring = 0; ring < ringSizes.length; ring++) {
    float radius = 85 + ring * 40;
    circle(centreX, centreY, radius * 2);
  }
  //draw record label and small hole in the middle
  fill(255, 220, 230);
  stroke(100);
  strokeWeight(2);
  circle(centreX, centreY, 100);
  fill(100);
  circle(centreX, centreY, 8);
  // Stop here while the shapes are hidden.
  if (!showShapes) {
  return;
  }

  // skip the csv title and headings. row 2 is the first listen
  int rowNumber = 2;
  noFill();
  strokeWeight(3);

  for (int ring = 0; ring < ringSizes.length; ring++) {
    float radius = 85 + ring * 40;
    //fill the spaces on this ring while there are still rows to read
    for (int spot = 0; spot < ringSizes[ring] &&
                       rowNumber < musicData.getRowCount(); spot++) {
      TableRow row = musicData.getRow(rowNumber);
      //genre is in the third column and activity is in the fourth
      //remove extra spaces and use lowercase so the text matches the text below
      String genre = row.getString(2).trim().toLowerCase();
      String activity = row.getString(3).trim().toLowerCase();

      // start at the top of each ring and go clockwise
      float angle = -HALF_PI + TWO_PI * spot / ringSizes[ring];
      float x = centreX + cos(angle) * radius;
      float y = centreY + sin(angle) * radius;
      
      //each listen gets a colour for its genre and a shape for its activity
      genreColour(genre);
      activityShape(activity, x, y);
      rowNumber++;
    }
  }

  // key at the bottom
  textAlign(LEFT);
  textSize(14);

  String[] genres = {"R&B", "Rap", "Pop", "House", "Other"};
  for (int i = 0; i < genres.length; i++) {
    float x = 250 + i * 110;
    genreColour(genres[i].toLowerCase());
    line(x, 580, x + 17, 580);

    fill(50);
    text(genres[i], x + 25, 585);
  }

  //draw the activity key with grey outlines so shapes are easier to compare
  String[] activities = {"Studying", "Travelling", "Getting ready", "Relaxing"};
  for (int i = 0; i < activities.length; i++) {
    float x = 250 + i * 135;
    noFill();
    stroke(70);
    activityShape(activities[i].toLowerCase(), x, 625);

    fill(50);
    text(activities[i], x + 16, 630);
  }

  text("Genre", 150, 585);
  text("Activity", 150, 630);
}
//set the outline colour based on the genre
void genreColour(String genre) {
  if (genre.equals("r&b")) {
    stroke(255, 70, 160);
  } else if (genre.equals("rap")) {
    stroke(70, 130, 255);
  } else if (genre.equals("pop")) {
    stroke(150, 80, 220);
  } else if (genre.equals("house")) {
    stroke(55, 165, 90);
  } else {
    stroke(240, 135, 40);
  }
}
//choose the shape for the activity and draw it around x and y
void activityShape(String activity, float x, float y) {
  if (activity.equals("studying")) {
    circle(x, y, 17);
  } else if (activity.equals("travelling")) {
    triangle(x, y - 9, x - 9, y + 8, x + 9, y + 8);
  } else if (activity.equals("getting ready")) {
    square(x - 8, y - 8, 16);
  } else if (activity.equals("relaxing")) {
    quad(x, y - 10, x + 9, y, x, y + 10, x - 9, y);
  }
}

void mouseClicked() {
  if (dist(mouseX, mouseY, width / 2, 325) <= 205) {
    showShapes = !showShapes;
  }
}
