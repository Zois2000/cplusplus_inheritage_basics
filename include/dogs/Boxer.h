/**
 * @file      Boxer.h
 * @author    Andreas Schweizer
 * @brief     Implements a boxer
 */

#pragma once

#include "Dog.h"

/**
 * @brief implements a boxer
 */
class Boxer : public Dog {
 public:
  /**
   * @brief destructor
   */
  ~Boxer() override;
  /**
   * @brief   prints the barking sound of this boxer to stdout
   * @details overrides Dog::bark
   */
  void bark() override;
};
