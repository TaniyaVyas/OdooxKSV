import json


class AnalyticsService:

    @staticmethod
    def load_json(file_path):
        try:
            with open(file_path, "r") as file:
                return json.load(file)
        except:
            return []

    @staticmethod
    def get_dashboard_stats():

        requirements = AnalyticsService.load_json(
            "data/requirements.json"
        )

        quotations = AnalyticsService.load_json(
            "data/quotations.json"
        )

        orders = AnalyticsService.load_json(
            "data/orders.json"
        )

        reviews = AnalyticsService.load_json(
            "data/reviews.json"
        )

        vendors = AnalyticsService.load_json(
            "data/vendors.json"
        )

        stats = {
            "total_requirements": len(requirements),
            "total_quotations": len(quotations),
            "total_orders": len(orders),
            "total_reviews": len(reviews),
            "total_vendors": len(vendors)
        }

        return stats


# -----------------------------
# Test Code
# -----------------------------

dashboard = AnalyticsService.get_dashboard_stats()

print("\n===== VendorBridge Analytics =====\n")

print("Total Requirements :", dashboard["total_requirements"])
print("Total Quotations   :", dashboard["total_quotations"])
print("Total Orders       :", dashboard["total_orders"])
print("Total Reviews      :", dashboard["total_reviews"])
print("Total Vendors      :", dashboard["total_vendors"])