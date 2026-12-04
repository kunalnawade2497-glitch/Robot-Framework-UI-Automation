# Cart page locators
CART_TITLE = "//span[@data-test='title']"
CART_ITEMS = "//div[@data-test='inventory-item']"
CART_PRODUCT_NAME = ".//div[@data-test='inventory-item-name']"
CART_PRODUCT_PRICE = ".//div[@data-test='inventory-item-price']"
CART_QUANTITY = ".//div[@class='cart_quantity']"
CHECKOUT_BUTTON = "//button[@data-test='checkout']"
CONTINUE_SHOPPING = "//button[@data-test='continue-shopping']"
REMOVE_BUTTON = "//button[@data-test='remove']"

# Dynamic XPath locators

def get_cart_product_locator(product_name):
    return f"//div[@class='cart_item'][.//div[@class='inventory_item_name' and normalize-space()='{product_name}']]"

def get_cart_quantity_locator(product_name):
    return  f"{get_cart_product_locator(product_name)}//div[@class='cart_quantity']"

def get_cart_price_locator(product_name):
    return f"{get_cart_product_locator(product_name)}//div[@class='inventory_item_price']"