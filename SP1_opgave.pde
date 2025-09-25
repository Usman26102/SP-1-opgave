void setup() {
  size(1200, 600);
  background(30, 45, 60);  // mørk baggrund

  textAlign(LEFT, CENTER);
  textSize(24);
  fill(255);
  noStroke();

  // GROUP A og GROUP C overskrifter
  fill(0, 200, 255);
  textSize(20);
  text("GROUP A", 40, 40);
  text("GROUP C", 680, 40);

  // GROUP B og GROUP D overskrifter
  fill(255, 255, 0);
  text("GROUP B", 40, 320);
  text("GROUP D", 680, 320);

  // Grupper og lande uden flagfarver
  textSize(30);
  fill(0);

  // Gruppe A
  drawGroup(40, 70, new String[]{"RUSSIA", "SAUDI ARABIA", "EGYPT", "URUGUAY"});

  // Gruppe B
  drawGroup(40, 350, new String[]{"PORTUGAL", "SPAIN", "MOROCCO", "IRAN"});

  // Gruppe C
  drawGroup(680, 70, new String[]{"FRANCE", "AUSTRALIA", "PERU", "DENMARK"});

  // Gruppe D
  drawGroup(680, 350, new String[]{"ARGENTINA", "ICELAND", "CROATIA", "NIGERIA"});
}

// Funktion til at tegne en gruppe uden farvede flag (bare tomme rektangler)
void drawGroup(float x, float y, String[] countries) {
  stroke(255);
  noFill();
  for (int i = 0; i < countries.length; i++) {
    // Tegn tomt flag-område (rektangel)
    rect(x, y + i * 50, 60, 30);
    
    // Skriv landets navn
    fill(0);
    noStroke();
    text(countries[i], x + 80, y + i * 50 + 15);
    stroke(255);
    noFill();
  }
}
