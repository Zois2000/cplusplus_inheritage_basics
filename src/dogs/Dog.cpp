/**
 * @author    Andreas Schweizer
 */

#include <iostream>
#include "dogs/Dog.h"

Dog::~Dog() {
  std::cout << "dog destructed" << std::endl;
}

void Dog::bark() {
  std::cout << "wuff" << std::endl;
}
