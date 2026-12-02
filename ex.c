int g;
void set(int **p, int *q) { *p = q; }
int *get(int **p) { return *p; }
int main(void) {
  int a;
  int *x = &a, *y;
  set(&y, x);
  int *z = get(&y);
  *z = 1;
  g = *z;
  return 0;
}
