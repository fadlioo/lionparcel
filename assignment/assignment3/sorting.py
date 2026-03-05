"""
Assignment 3 - Sorting Algorithm
Create a reusable function that returns an array of integers sorted in
descending order, even numbers first then odd numbers from the input array.

Input:  [3, 2, 5, 1, 8, 9, 6]
Output: [8, 6, 2, 9, 5, 3, 1]
"""


def sort_even_first_desc(arr):
    """
    Sort an array of integers in descending order with even numbers first,
    then odd numbers.

    Args:
        arr (list): List of integers to sort.

    Returns:
        list: Sorted list with even numbers (descending) followed by
              odd numbers (descending).
    """
    even_numbers = sorted([x for x in arr if x % 2 == 0], reverse=True)
    odd_numbers = sorted([x for x in arr if x % 2 != 0], reverse=True)
    return even_numbers + odd_numbers


if __name__ == "__main__":
    # Test with the given input
    input_array = [3, 2, 5, 1, 8, 9, 6]
    output_array = sort_even_first_desc(input_array)

    print("=" * 50)
    print("Assignment 3 - Sorting Algorithm")
    print("=" * 50)
    print(f"Input  : {input_array}")
    print(f"Output : {output_array}")
    print("=" * 50)

    # Additional test cases
    test_cases = [
        [10, 3, 7, 2, 4, 1, 5],
        [1, 2, 3, 4, 5, 6, 7, 8, 9, 10],
        [2, 4, 6, 8],
        [1, 3, 5, 7],
        [],
    ]

    print("\nAdditional Test Cases:")
    print("-" * 50)
    for i, test in enumerate(test_cases, 1):
        result = sort_even_first_desc(test)
        print(f"Test {i}: Input  = {test}")
        print(f"         Output = {result}")
        print("-" * 50)
