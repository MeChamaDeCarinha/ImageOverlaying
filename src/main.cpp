#include "image.h"

int main(int argc, char** argv) {
    Image vertical("images/vertical.png");
    Image horizontal("images/horizontal.png");

    vertical.overlay(horizontal, 0, 0);
    vertical.write("images/output.png");

    return 0;
}




