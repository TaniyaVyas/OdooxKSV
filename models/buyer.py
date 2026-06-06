print("Running buyer.py...")
import sys
import os

# Add project root to path
sys.path.append(
    os.path.dirname(
        os.path.dirname(
            os.path.abspath(__file__)
        )
    )
)

from utils.json_handler import read_json, write_json


class Buyer:
    def __init__(
        self,
        buyer_id,
        user_id,
        company_name,
        industry,
        location,
        contact_number
    ):
        self.buyer_id = buyer_id
        self.user_id = user_id
        self.company_name = company_name
        self.industry = industry
        self.location = location
        self.contact_number = contact_number

    def to_dict(self):
        return {
            "buyer_id": self.buyer_id,
            "user_id": self.user_id,
            "company_name": self.company_name,
            "industry": self.industry,
            "location": self.location,
            "contact_number": self.contact_number
        }


# Read existing buyers
buyers = read_json("data/buyers.json")

# Create new buyer
buyer = Buyer(
    buyer_id=len(buyers) + 1,
    user_id=2,
    company_name="ABC College",
    industry="Education",
    location="Ahmedabad",
    contact_number="9876543210"
)

# Add to list
buyers.append(buyer.to_dict())

# Save back to JSON
write_json("data/buyers.json", buyers)

print("Buyer added successfully!")

print("\nCurrent Buyers:")
for b in buyers:
    print(b)