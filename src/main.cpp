#include <iostream>
#include "calc.h"

int main() {
	Calc calc;

	std::cout << "4 + 6 = " << calc.add(4, 6) << std::endl;
	std::cout << "10 - 7 = " << calc.sub(10, 7) << std::endl;

	return 0;
}
