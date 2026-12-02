# Inventory page locators
PAGE_TITLE = "//span[@data-test='title']"
PRODUCT_ITEMS = "//div[@data-test='inventory-item']"
PRODUCT_NAME = ".//div[@data-test='inventory-item-name']"
PRODUCT_PRICE = ".//div[@data-test='inventory-item-price']"
ADD_TO_CART_BUTTON = ".//button[contains(@data-test,'add-to-cart')]"
REMOVE_BUTTON = ".//button[contains(@data-test,'remove')]"
CART_ICON = "//a[@data-test='shopping-cart-link']"
CART_BADGE = "//span[@data-test='shopping-cart-badge']"
SORT_DROPDOWN = "//select[@data-test='product-sort-container']"

# Dynamic XPath locators

def get_product_locator(product_name):
    return  f"//div[@data-test='inventory-item'][.//div[@data-test='inventory-item-name' and normalize-space()='{product_name}']]"

def get_add_to_cart_locator(product_name):
    return  f"{get_product_locator(product_name)}//button[contains(@data-test,'add-to-cart')]"

def get_remove_product_locator(product_name):
    return  f"{get_product_locator(product_name)}//button[contains(@data-test,'remove')]"