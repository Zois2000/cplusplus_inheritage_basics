/**
 * @author    Andreas Schweizer
 */

#include <iostream>
#include "dogs/Boxer.h"

Boxer::~Boxer() {
  std::cout << "boxer destructed" << std::endl;
}

void Boxer::bark() {
  std::cout << "wau" << std::endl;
}
