#include <iostream>
#include <cwchar>
#include <cstring>
#include <cwctype>
#include <windows.h>

// --- 1. countwords ---
// Алгоритм: считаем переходы от "не-символа слова" к "символу слова"
template<typename T>
int countwords_impl(const T* str) {
    int count = 0;
    bool inWord = false;

    while (*str) {
        // Считаем разделителями пробел, табуляцию и основные знаки препинания
        if (isspace((unsigned int)*str) || *str == ',' || *str == '.' || *str == '!' || *str == '?') {
            inWord = false;
        }
        else {
            if (!inWord) {
                count++;
                inWord = true;
            }
        }
        str++;
    }
    return count;
}

int countwords_a(const char* str) { return countwords_impl(str); }
int countwords_w(const wchar_t* str) { return countwords_impl(str); }

// --- 2. reversestring ---
template<typename T>
void reversestring_impl(T* str) {
    if (!str) return;
    int len = 0;
    while (str[len]) len++;

    for (int i = 0; i < len / 2; i++) {
        T temp = str[i];
        str[i] = str[len - 1 - i];
        str[len - 1 - i] = temp;
    }
}

void reversestring_a(char* str) { reversestring_impl(str); }
void reversestring_w(wchar_t* str) { reversestring_impl(str); }

// --- 3. isstringpalindrome ---
template<typename T, typename LowerFunc>
BOOL isstringpalindrome_impl(const T* str, LowerFunc toLower) {
    int left = 0;
    int right = 0;
    while (str[right]) right++;
    right--; // ставим на последний символ перед \0

    while (left < right) {
        // Пропускаем пробелы слева
        while (left < right && isspace((unsigned int)str[left])) left++;
        // Пропускаем пробелы справа
        while (left < right && isspace((unsigned int)str[right])) right--;

        if (toLower(str[left]) != toLower(str[right])) {
            return FALSE;
        }
        left++;
        right--;
    }
    return TRUE;
}

BOOL isstringpalindrome_a(const char* str) {
    return isstringpalindrome_impl(str, [](char c) { return (char)tolower((unsigned char)c); });
}
BOOL isstringpalindrome_w(const wchar_t* str) {
    return isstringpalindrome_impl(str, [](wchar_t c) { return towlower(c); });
}

int main() {
    setlocale(LC_ALL, "ru_RU.UTF-8");

    // Тест countwords
    const char* sA1 = "Hello, world! One, two, three.";
    std::cout << "Words (ANSI): " << countwords_a(sA1) << " (Expected: 5)" << std::endl;

    // Тест reversestring
    char sA2[] = "Reverse Me";
    reversestring_a(sA2);
    std::cout << "Reversed (ANSI): " << sA2 << std::endl;

    // Тест isstringpalindrome
    const wchar_t* sW3 = L"А роза упала на лапу Азора";
    // Примечание: Для корректной работы с кириллицей в консоли 
    // палиндром лучше проверять на строках без пробелов или с учетом локали
    if (isstringpalindrome_w(sW3)) {
        std::wcout << L"Palindrome (Unicode): YES" << std::endl;
    }
    else {
        std::wcout << L"Palindrome (Unicode): NO" << std::endl;
    }

    return 0;
}
