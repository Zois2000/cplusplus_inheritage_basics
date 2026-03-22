/**
 * @file      Dog.h
 * @author    Andreas Schweizer
 * @brief     Implements a dog
 * @details   Abstract class
 */

#pragma once

/**
 * @brief implements a dog
 */
class Dog {
 public:
 /**
  * @brief   pure virtual destructor
  */
  virtual ~Dog() = 0;
  /**
   * @brief   prints the barking sound of this dog to stdout
   * @return
   */
  virtual void bark();
};
