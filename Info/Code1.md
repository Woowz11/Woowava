## V.1

# JAVA
```java
public class Logger {
	public static void println(string message){
		STD.cout += message + STD.endl;
	}
}
```

```java
public class HelloWorld {
	public static void main(string[] args) {
		Logger.println("Hello, World!");
	}
}
```

# C++

```cpp
#include <iostream>
#include <string>

class Logger {
public:
    static void println(const std::string& message) {
        std::cout << message << std::endl;
    }
};
```

```cpp
#include <iostream>
#include <string>

class HelloWorld {
public:
	static void main() {
		Logger::println("Hello, World!"); // Logger будет отдельным классом, и он тоже компилируемый
	}
};

int main() {
	HelloWorld::main();
	return 0;
}
```

## V.0

# JAVA

```java
public class HelloWorld {
	public static void main(String[] args) {
		System.out.println("Hello, World!");
	}
}
```

# C++

```cpp
#include <iostream>
#include <string>

class HelloWorld {
public:
	static void main() {
		std::cout << "Hello, World!" << std::endl;
	}
};

int main() {
	HelloWorld::main();
	return 0;
}
```