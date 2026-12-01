void setup() {
  size(700, 700);
  stroke(255);
  strokeWeight(1);
  noFill();
  colorMode(HSB, 255);
}

void draw() {
  background(0);
  int border = 120;
  for (int n = 1; n < 6; n++) {
    for (int d = 1; d < 6; d++) {
      pushMatrix();
      translate(n * border, d * border);
      drawRose(n, d);
      popMatrix();
    }
  }
}

void drawRose(float n, float d) {
  float k = n / d;
  float amplitude = 30 + 10 * sin(millis() * 0.001);
  stroke((n  * 5 + (d - 1)) * 255 / 24, 204, 255);

  beginShape();

  for (float theta = 0; theta < TWO_PI * d; theta += 0.1) {
    float radius = amplitude * cos(k * theta);
    float x = radius * cos(theta);
    float y = radius * sin(theta);
    vertex(x, y);
  }

  endShape(CLOSE);
}