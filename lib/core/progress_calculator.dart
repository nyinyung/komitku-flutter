double calculateProgress(int done, int total) {
  if ( total == 0) return 0;
  return done / total * 100;
}