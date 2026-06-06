class RecommendationService:

    @staticmethod
    def calculate_match_score(
        vendor_rating,
        price_score,
        delivery_score
    ):
        score = (
            vendor_rating * 0.4 +
            price_score * 0.3 +
            delivery_score * 0.3
        )

        return round(score, 2)

    @staticmethod
    def recommend_best_vendor(vendors):

        best_vendor = None
        highest_score = 0

        for vendor in vendors:

            score = RecommendationService.calculate_match_score(
                vendor["rating"],
                vendor["price_score"],
                vendor["delivery_score"]
            )

            vendor["match_score"] = score

            if score > highest_score:
                highest_score = score
                best_vendor = vendor

        return best_vendor


# --------------------------------------------------
# Test Data
# --------------------------------------------------

vendors = [
    {
        "vendor_id": "vendor-001",
        "vendor_name": "Tech Solutions",
        "rating": 95,
        "price_score": 90,
        "delivery_score": 92
    },
    {
        "vendor_id": "vendor-002",
        "vendor_name": "Global Electronics",
        "rating": 88,
        "price_score": 97,
        "delivery_score": 85
    },
    {
        "vendor_id": "vendor-003",
        "vendor_name": "Smart Devices",
        "rating": 90,
        "price_score": 80,
        "delivery_score": 95
    }
]


best_vendor = RecommendationService.recommend_best_vendor(
    vendors
)

print("\n===== AI Vendor Recommendation =====\n")

print("Recommended Vendor:")
print(best_vendor)

print("\nMatch Score:", best_vendor["match_score"])