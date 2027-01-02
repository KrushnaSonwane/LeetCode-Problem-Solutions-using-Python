class Solution:
    def secondHighest(self, s: str) -> int:
        max1, max2 = -1, -1
        for ch in s:
            if ch in '0123456789':
                num = int(ch)
                if num > max1: max2, max1 = max1, num
                elif num == max1: continue
                else: max2 = max(max2, num)
        return max2 if max2 != max1 else -1