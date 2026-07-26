🧬 Biotech Funding SQL Analysis Questions
Basic SQL

Q1. Table me total kitne deals hain?

Q2. Har deal_type ke kitne deals hue hain? Result ko count ke descending order me dikhaiye.

Q3. value_usd_bn ke basis par Top 5 sabse bade deals dikhaiye.

Q4. Har year ka total funding (SUM(value_usd_bn)) aur average funding (AVG(value_usd_bn)) nikaliye.

Q5. Sirf is_megadeal = 1 wale deals ki complete details dikhaiye aur unhe value_usd_bn ke descending order me sort kijiye.

Q6. Kaun se acquirer_or_investors ne ek se zyada deals ki hain?

Q7. Har deal_type ke liye sabse bada (MAX(value_usd_bn)) deal amount dikhaiye.

Q8. Kis deal_type ka total funding sabse zyada hai?

Q9. CASE WHEN ka use karke deals ko classify kijiye:

Small (<1 bn)
Medium (1–10 bn)
Mega (>10 bn)

Aur har category me total deals dikhaiye.

Intermediate SQL

Q10. ROW_NUMBER() ka use karke har year ke andar sabse bada deal identify kijiye.

Q11. RANK() ka use karke har deal_type ke andar deals ko funding ke hisaab se rank dijiye.

Q12. Un deals ko dikhaiye jinka value_usd_bn overall average funding se zyada hai.

Q13. Har year ke liye jis acquirer_or_investors ne sabse zyada total funding ki hai, uska naam aur total funding dikhaiye.

Advanced SQL

Q14. LAG() ka use karke previous deal ka funding amount aur current deal ke beech difference nikaliye.

Q15. Funding amount ke basis par Top 20% deals identify kijiye (NTILE() ya PERCENT_RANK()).

Q16. Un deals ki details dikhaiye jinka value_usd_bn apne hi deal_type ke average funding se zyada hai.

Q17. Har year ka second highest funding deal dikhaiye.

Q18. Har deal_type ke liye highest funding deal ki complete details dikhaiye.

Q19. Har investor ki total funding aur total deals dikhaiye.

Q20. Year-wise Mega Deals (is_megadeal = 1) ki total funding nikaliye.

Bonus Interview Questions

Q21. Kis year me sabse zyada funding hui?

Q22. Top 5 investors by total funding.

Q23. Top 3 deals har year ke liye dikhaiye.

Q24. Har year me kitne Mega Deals hue?

Q25. Kis deal_type ka average funding sabse zyada hai?

Q26. Har investor ke liye average deal size nikaliye.

Q27. Year-over-Year funding growth calculate kijiye (LAG() ka use karke).

Q28. Funding ke basis par deals ko 4 quartiles me divide kijiye (NTILE(4)).

Q29. Har deal_type ke liye cumulative funding calculate kijiye.

Q30. Sabse consistent investor identify kijiye jisne multiple years me deals ki hain.
