/**
 * @mainpage  Program of barking dogs
 * @section   Introduction
 *            The PackMain program is a dog pack barking simulation
 *
 * @author    Andreas Schweizer
 * @file      PackMain.cpp
 * @brief     The main function of the dog barking simulation program
 */

#include <vector>
#include "dogs/Dog.h"
#include "dogs/Boxer.h"
#include "dogs/GermanShepherd.h"

/**
* @brief   the main function of the dog barking program
* @return  0
*/
int main() {
  GermanShepherd germanShepherd;
  Boxer boxer;
  std::vector<Dog*> dogs;
  dogs.push_back(&germanShepherd);
  dogs.push_back(&boxer);
  for (auto dog : dogs) {
    dog->bark();
  }
  return 0;
}
