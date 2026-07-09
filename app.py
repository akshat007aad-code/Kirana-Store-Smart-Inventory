from datetime import date
from functools import wraps

from flask import Flask, render_template, request, redirect, url_for, session, flash

from db import get_connection
from ai import ask_ai
from auth import (
    hash_password,
    is_strong_password,
    password_requirements_text,
    generate_unique_password,
)

app = Flask(__name__)
app.secret_key = "change-this-secret-key-before-deploying"

ROLES = {
    "factory": {"label": "Factory Owner", "table": "factory_users"},
    "wholesaler": {"label": "Wholesaler", "table": "wholesaler_users"},
    "vendor": {"label": "Vendor", "table": "vendor_users"},
    "customer": {"label": "Customer", "table": "customer_users"},
    "billing": {"label": "Billing Person", "table": "billing_users"},
}


def valid_role_or_404(role):
    if role not in ROLES:
        from flask import abort

        abort(404)


def login_required(role):
    def decorator(view):
        @wraps(view)
        def wrapped(*args, **kwargs):
            if session.get("role") != role:
                flash(f"Please log in as {ROLES[role]['label']} first.", "error")
                return redirect(url_for("login", role=role))
            return view(*args, **kwargs)
        return wrapped
    return decorator


# ---------------------------------------------------------------------------
# Landing / auth
# ---------------------------------------------------------------------------

@app.route("/")
def index():
    return render_template("index.html", roles=ROLES)


@app.route("/<role>/signup", methods=["GET", "POST"])
def signup(role):
    valid_role_or_404(role)
    table = ROLES[role]["table"]

    if request.method == "POST":
        username = request.form.get("username", "").strip()
        password = request.form.get("password", "").strip()
        action = request.form.get("action")

        conn = get_connection()
        cur = conn.cursor()

        if not username:
            flash("Username is required.", "error")
            cur.close(); conn.close()
            return render_template("signup.html", role=role, roles=ROLES,
                                    requirements=password_requirements_text())

        cur.execute(f"SELECT COUNT(*) FROM {table} WHERE username = %s", (username,))
        if cur.fetchone()[0] > 0:
            flash("Username already exists.", "error")
            cur.close(); conn.close()
            return render_template("signup.html", role=role, roles=ROLES,
                                    requirements=password_requirements_text())

        if action == "suggest":
            suggested = generate_unique_password(cur, table)
            cur.close(); conn.close()
            return render_template("signup.html", role=role, roles=ROLES,
                                    requirements=password_requirements_text(),
                                    username=username, suggested_password=suggested)

        if not is_strong_password(password):
            flash("Weak password. It must meet every requirement below.", "error")
            cur.close(); conn.close()
            return render_template("signup.html", role=role, roles=ROLES,
                                    requirements=password_requirements_text(),
                                    username=username)

        cur.execute(f"INSERT INTO {table} (username, password) VALUES (%s, %s)",
                    (username, hash_password(password)))
        conn.commit()
        cur.close(); conn.close()

        flash("Signup successful. You can log in now.", "success")
        return redirect(url_for("login", role=role))

    return render_template("signup.html", role=role, roles=ROLES,
                            requirements=password_requirements_text())


@app.route("/<role>/login", methods=["GET", "POST"])
def login(role):
    valid_role_or_404(role)
    table = ROLES[role]["table"]

    if request.method == "POST":
        username = request.form.get("username", "").strip()
        password = request.form.get("password", "").strip()

        conn = get_connection()
        cur = conn.cursor()
        cur.execute(f"SELECT * FROM {table} WHERE username=%s AND password=%s",
                    (username, hash_password(password)))
        user = cur.fetchone()
        cur.close(); conn.close()

        if user:
            session["role"] = role
            session["username"] = username
            flash(f"Welcome, {username}", "success")
            return redirect(url_for(f"{role}_dashboard"))
        flash("Login failed. Check your username and password.", "error")

    return render_template("login.html", role=role, roles=ROLES)


@app.route("/logout")
def logout():
    session.clear()
    flash("Logged out.", "success")
    return redirect(url_for("index"))


# ---------------------------------------------------------------------------
# FACTORY
# ---------------------------------------------------------------------------

@app.route("/factory/dashboard")
@login_required("factory")
def factory_dashboard():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT * FROM factory_inventory ORDER BY id DESC")
    inventory = cur.fetchall()
    cur.execute("SELECT id, wholesaler_name, item_name, quantity FROM wholesaler_requests WHERE factory_name=%s",
                (session["username"],))
    requests_ = cur.fetchall()
    cur.close(); conn.close()
    return render_template("factory/dashboard.html", inventory=inventory,
                            pending_requests=requests_)


@app.route("/factory/manufacture", methods=["GET", "POST"])
@login_required("factory")
def factory_manufacture():
    if request.method == "POST":
        name = request.form.get("item_name", "").strip()
        category = request.form.get("category", "").strip()
        try:
            qty = int(request.form.get("quantity", ""))
            price = float(request.form.get("price", ""))
        except ValueError:
            flash("Quantity and price must be valid numbers.", "error")
            return redirect(url_for("factory_manufacture"))

        conn = get_connection(); cur = conn.cursor()
        try:
            cur.execute(
                "INSERT INTO factory_inventory (item_name, category, quantity, production_date) "
                "VALUES (%s, %s, %s, %s)",
                (name, category, qty, date.today()),
            )
            cur.execute(
                "INSERT INTO price_list (item_name, price_per_unit) VALUES (%s, %s) "
                "ON DUPLICATE KEY UPDATE price_per_unit=%s",
                (name, price, price),
            )
            conn.commit()
            flash(f"{qty} units of {name} manufactured at price {price}.", "success")
        except Exception as e:
            conn.rollback()
            flash(f"Error: {e}", "error")
        finally:
            cur.close(); conn.close()
        return redirect(url_for("factory_dashboard"))

    return render_template("factory/manufacture.html")


@app.route("/factory/transfer", methods=["GET", "POST"])
@login_required("factory")
def factory_transfer():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT item_name, quantity FROM factory_inventory")
    stock = cur.fetchall()

    if request.method == "POST":
        item_name = request.form.get("item_name", "").strip()
        wholesaler = request.form.get("wholesaler_name", "").strip()
        try:
            qty = int(request.form.get("quantity", ""))
        except ValueError:
            flash("Quantity must be a number.", "error")
            cur.close(); conn.close()
            return redirect(url_for("factory_transfer"))

        if qty <= 0:
            flash("Quantity must be greater than 0.", "error")
        else:
            cur.execute("SELECT quantity FROM factory_inventory WHERE item_name=%s", (item_name,))
            result = cur.fetchone()
            if not result:
                flash("Item not found.", "error")
            elif qty > result[0]:
                flash("Insufficient stock.", "error")
            else:
                cur.execute("UPDATE factory_inventory SET quantity = quantity - %s WHERE item_name=%s",
                            (qty, item_name))
                cur.execute(
                    "INSERT INTO factory_to_wholesaler (item_name, quantity, wholesaler_name, transfer_date) "
                    "VALUES (%s,%s,%s,%s)",
                    (item_name, qty, wholesaler, date.today()),
                )
                conn.commit()
                flash(f"Transferred {qty} units of {item_name} to {wholesaler}.", "success")
        cur.close(); conn.close()
        return redirect(url_for("factory_dashboard"))

    cur.close(); conn.close()
    return render_template("factory/transfer.html", stock=stock)


@app.route("/factory/requests")
@login_required("factory")
def factory_requests():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT id, wholesaler_name, item_name, quantity FROM wholesaler_requests WHERE factory_name=%s",
                (session["username"],))
    reqs = cur.fetchall()
    cur.close(); conn.close()
    return render_template("factory/requests.html", requests=reqs)


@app.route("/factory/requests/fulfill/<int:req_id>", methods=["POST"])
@login_required("factory")
def factory_fulfill(req_id):
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT wholesaler_name, item_name, quantity FROM wholesaler_requests WHERE id=%s", (req_id,))
    req = cur.fetchone()
    if not req:
        flash("Invalid request ID.", "error")
        cur.close(); conn.close()
        return redirect(url_for("factory_requests"))

    wholesaler, item, qty = req
    cur.execute("SELECT quantity FROM factory_inventory WHERE item_name=%s", (item,))
    inv = cur.fetchone()
    if not inv or inv[0] < qty:
        flash("Not enough stock to fulfill this request.", "error")
    else:
        cur.execute("UPDATE factory_inventory SET quantity=quantity-%s WHERE item_name=%s", (qty, item))
        cur.execute(
            "INSERT INTO factory_to_wholesaler (item_name, quantity, wholesaler_name, transfer_date) "
            "VALUES (%s,%s,%s,%s)",
            (item, qty, wholesaler, date.today()),
        )
        cur.execute("DELETE FROM wholesaler_requests WHERE id=%s", (req_id,))
        conn.commit()
        flash("Request fulfilled.", "success")
    cur.close(); conn.close()
    return redirect(url_for("factory_requests"))


@app.route("/factory/requests/cancel/<int:req_id>", methods=["POST"])
@login_required("factory")
def factory_cancel_request(req_id):
    flash("Request for this wholesaler is cancelled successfully.", "success")
    return redirect(url_for("factory_requests"))


@app.route("/factory/ai-insights")
@login_required("factory")
def factory_ai_insights():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT item_name, category, quantity FROM factory_inventory")
    inventory = cur.fetchall()
    cur.execute(
        "SELECT item_name, SUM(quantity) FROM wholesaler_requests WHERE factory_name=%s GROUP BY item_name",
        (session["username"],),
    )
    pending = cur.fetchall()
    cur.close(); conn.close()

    if not inventory and not pending:
        return render_template("factory/ai_insights.html", analysis=None,
                                error="Add some inventory first so there's something to analyze.")

    inv_lines = "\n".join(f"- {name} ({cat}): {qty} units in stock" for name, cat, qty in inventory) or "- (no inventory yet)"
    req_lines = "\n".join(f"- {name}: {qty} units requested by wholesalers, unfulfilled" for name, qty in pending) or "- (no pending requests)"

    system = (
        "You are an inventory planning assistant for a small factory in a grocery supply chain. "
        "You are given the factory's current stock levels and outstanding wholesaler requests. "
        "Base every observation strictly on the data given — never invent items, quantities, or "
        "requests that are not listed. Reply in short plain-text bullet points (max 6 bullets), "
        "flagging items that are low or fully depleted relative to what's being requested, and "
        "which items to prioritize manufacturing next. No markdown headers, no preamble."
    )
    user_message = f"Current factory inventory:\n{inv_lines}\n\nOutstanding wholesaler requests:\n{req_lines}"

    analysis, error = ask_ai(system, user_message)
    return render_template("factory/ai_insights.html", analysis=analysis, error=error)


# ---------------------------------------------------------------------------
# WHOLESALER
# ---------------------------------------------------------------------------

def _add_to_wholesaler_inventory(cur, item, qty, category):
    cur.execute("SELECT quantity FROM wholesaler_inventory WHERE item_name=%s", (item,))
    result = cur.fetchone()
    if result:
        cur.execute("UPDATE wholesaler_inventory SET quantity=%s WHERE item_name=%s",
                    (result[0] + qty, item))
    else:
        cur.execute("INSERT INTO wholesaler_inventory (item_name, quantity, category) VALUES (%s, %s, %s)",
                    (item, qty, category))


@app.route("/wholesaler/dashboard")
@login_required("wholesaler")
def wholesaler_dashboard():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT * FROM wholesaler_inventory ORDER BY id DESC")
    inventory = cur.fetchall()
    cur.close(); conn.close()
    return render_template("wholesaler/dashboard.html", inventory=inventory)


@app.route("/wholesaler/transfers")
@login_required("wholesaler")
def wholesaler_transfers():
    username = session["username"]
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT * FROM factory_to_wholesaler WHERE wholesaler_name=%s", (username,))
    rows = cur.fetchall()
    for row in rows:
        _add_to_wholesaler_inventory(cur, row[1], row[2], "Uncategorized")
    conn.commit()
    cur.close(); conn.close()
    return render_template("wholesaler/transfers.html", rows=rows)


@app.route("/wholesaler/inventory/update", methods=["GET", "POST"])
@login_required("wholesaler")
def wholesaler_update_inventory():
    if request.method == "POST":
        item = request.form.get("item_name", "").strip()
        cat = request.form.get("category", "").strip()
        try:
            qty = int(request.form.get("quantity", ""))
        except ValueError:
            flash("Quantity must be a number.", "error")
            return redirect(url_for("wholesaler_update_inventory"))

        conn = get_connection(); cur = conn.cursor()
        _add_to_wholesaler_inventory(cur, item, qty, cat)
        conn.commit()
        cur.close(); conn.close()
        flash("Inventory updated successfully.", "success")
        return redirect(url_for("wholesaler_dashboard"))

    return render_template("wholesaler/update_inventory.html")


@app.route("/wholesaler/request", methods=["GET", "POST"])
@login_required("wholesaler")
def wholesaler_request():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT username FROM factory_users")
    factories = [r[0] for r in cur.fetchall()]

    if request.method == "POST":
        factory_name = request.form.get("factory_name", "").strip()
        item = request.form.get("item_name", "").strip()
        try:
            qty = int(request.form.get("quantity", ""))
        except ValueError:
            flash("Quantity must be a number.", "error")
            cur.close(); conn.close()
            return redirect(url_for("wholesaler_request"))

        if factory_name not in factories:
            flash("Invalid factory selected.", "error")
        else:
            cur.execute(
                "INSERT INTO wholesaler_requests (wholesaler_name, factory_name, item_name, quantity, request_date) "
                "VALUES (%s, %s, %s, %s, %s)",
                (session["username"], factory_name, item, qty, date.today()),
            )
            conn.commit()
            flash(f"Request sent to factory '{factory_name}' for {qty} units of {item}.", "success")
        cur.close(); conn.close()
        return redirect(url_for("wholesaler_dashboard"))

    cur.close(); conn.close()
    return render_template("wholesaler/request.html", factories=factories)


@app.route("/wholesaler/supply", methods=["GET", "POST"])
@login_required("wholesaler")
def wholesaler_supply():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT item_name, quantity FROM wholesaler_inventory")
    stock = cur.fetchall()

    if request.method == "POST":
        item = request.form.get("item_name", "").strip()
        vendor = request.form.get("vendor_name", "").strip()
        try:
            qty = int(request.form.get("quantity", ""))
        except ValueError:
            flash("Quantity must be a number.", "error")
            cur.close(); conn.close()
            return redirect(url_for("wholesaler_supply"))

        cur.execute("SELECT quantity FROM wholesaler_inventory WHERE item_name=%s", (item,))
        result = cur.fetchone()
        if not result:
            flash("Item not found in wholesaler inventory.", "error")
        elif qty > result[0]:
            flash("Insufficient stock.", "error")
        else:
            cur.execute("UPDATE wholesaler_inventory SET quantity = quantity - %s WHERE item_name=%s",
                        (qty, item))
            cur.execute(
                "INSERT INTO wholesaler_to_vendor (item_name, quantity, vendor_name, transfer_date) "
                "VALUES (%s, %s, %s, %s)",
                (item, qty, vendor, date.today()),
            )
            conn.commit()
            flash(f"{qty} units of {item} supplied to vendor {vendor}.", "success")
        cur.close(); conn.close()
        return redirect(url_for("wholesaler_dashboard"))

    cur.close(); conn.close()
    return render_template("wholesaler/supply.html", stock=stock)


@app.route("/wholesaler/inventory")
@login_required("wholesaler")
def wholesaler_inventory():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT * FROM wholesaler_inventory")
    rows = cur.fetchall()
    cur.close(); conn.close()
    return render_template("wholesaler/inventory.html", rows=rows)


# ---------------------------------------------------------------------------
# VENDOR
# ---------------------------------------------------------------------------

def _add_to_vendor_inventory(cur, vendor_name, item, qty, category):
    cur.execute("SELECT quantity FROM vendor_inventory WHERE vendor_name=%s AND item_name=%s",
                (vendor_name, item))
    result = cur.fetchone()
    if result:
        cur.execute("UPDATE vendor_inventory SET quantity=%s WHERE vendor_name=%s AND item_name=%s",
                    (result[0] + qty, vendor_name, item))
    else:
        cur.execute(
            "INSERT INTO vendor_inventory (vendor_name, item_name, quantity, category) VALUES (%s, %s, %s, %s)",
            (vendor_name, item, qty, category),
        )


@app.route("/vendor/dashboard")
@login_required("vendor")
def vendor_dashboard():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT item_name, quantity, category, last_updated FROM vendor_inventory WHERE vendor_name=%s",
                (session["username"],))
    inventory = cur.fetchall()
    cur.close(); conn.close()
    return render_template("vendor/dashboard.html", inventory=inventory)


@app.route("/vendor/receive")
@login_required("vendor")
def vendor_receive():
    vendor_name = session["username"]
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT * FROM wholesaler_to_vendor WHERE vendor_name=%s", (vendor_name,))
    rows = cur.fetchall()
    for row in rows:
        _add_to_vendor_inventory(cur, vendor_name, row[1], row[2], "Uncategorized")
    conn.commit()
    cur.close(); conn.close()
    return render_template("vendor/receive.html", rows=rows)


@app.route("/vendor/inventory")
@login_required("vendor")
def vendor_inventory():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT item_name, quantity, category, last_updated FROM vendor_inventory WHERE vendor_name=%s",
                (session["username"],))
    rows = cur.fetchall()
    cur.close(); conn.close()
    return render_template("vendor/inventory.html", rows=rows)


@app.route("/vendor/sales")
@login_required("vendor")
def vendor_sales():
    conn = get_connection(); cur = conn.cursor()
    cur.execute(
        "SELECT item_name, quantity_sold, username, sale_date FROM sales_records "
        "WHERE vendor_name=%s ORDER BY sale_date DESC",
        (session["username"],),
    )
    rows = cur.fetchall()
    cur.close(); conn.close()
    return render_template("vendor/sales.html", rows=rows)


# ---------------------------------------------------------------------------
# CUSTOMER
# ---------------------------------------------------------------------------

@app.route("/customer/dashboard")
@login_required("customer")
def customer_dashboard():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT item_name, quantity FROM customer_cart WHERE username=%s", (session["username"],))
    cart = cur.fetchall()
    cur.close(); conn.close()
    return render_template("customer/dashboard.html", cart=cart)


@app.route("/customer/items", methods=["GET", "POST"])
@login_required("customer")
def customer_items():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT id, item_name, quantity, category FROM vendor_inventory")
    items = cur.fetchall()

    if request.method == "POST":
        item_name = request.form.get("item_name", "").strip()
        try:
            qty = int(request.form.get("quantity", ""))
        except ValueError:
            flash("Quantity must be a number.", "error")
            cur.close(); conn.close()
            return redirect(url_for("customer_items"))

        cur.execute("SELECT SUM(quantity) FROM vendor_inventory WHERE item_name=%s", (item_name,))
        result = cur.fetchone()
        available = result[0] or 0
        if not available:
            flash("Item not found in vendor inventory.", "error")
        elif qty > available:
            flash("Not enough stock available.", "error")
        else:
            cur.execute("INSERT INTO customer_cart (username, item_name, quantity) VALUES (%s, %s, %s)",
                        (session["username"], item_name, qty))
            conn.commit()
            flash(f"{qty} units of '{item_name}' added to your cart.", "success")
        cur.close(); conn.close()
        return redirect(url_for("customer_items"))

    cur.close(); conn.close()
    return render_template("customer/items.html", items=items)


@app.route("/customer/cart")
@login_required("customer")
def customer_cart():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT item_name, quantity FROM customer_cart WHERE username=%s", (session["username"],))
    rows = cur.fetchall()
    cur.close(); conn.close()
    return render_template("customer/cart.html", rows=rows)


@app.route("/customer/ai-assistant", methods=["GET", "POST"])
@login_required("customer")
def customer_ai_assistant():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT item_name, SUM(quantity), category FROM vendor_inventory "
                "GROUP BY item_name, category HAVING SUM(quantity) > 0")
    catalog = cur.fetchall()
    cur.close(); conn.close()

    answer = None
    query = ""

    if request.method == "POST":
        query = request.form.get("query", "").strip()
        if not query:
            flash("Tell the assistant what you're looking for.", "error")
        elif not catalog:
            flash("No items are currently in stock to recommend from.", "error")
        else:
            catalog_lines = "\n".join(f"- {name} ({cat}): {qty} in stock" for name, qty, cat in catalog)
            system = (
                "You are a friendly shopping assistant for a small grocery store (kirana store). "
                "You may ONLY recommend items from the catalog given below — never invent an item "
                "that isn't listed, and never claim something is in stock if it isn't. If nothing in "
                "the catalog fits the customer's request, say so plainly and suggest the closest "
                "available alternative from the list, or say nothing fits. Keep the reply to 2-4 short "
                "sentences plus a plain bullet list of the specific item names you recommend (exact "
                "names from the catalog). No markdown headers."
            )
            user_message = f"Available catalog:\n{catalog_lines}\n\nCustomer request: {query}"
            answer, error = ask_ai(system, user_message)
            if error:
                flash(error, "error")

    return render_template("customer/ai_assistant.html", answer=answer, query=query, catalog=catalog)



@app.route("/customer/checkout", methods=["POST"])
@login_required("customer")
def customer_checkout():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT COUNT(*) FROM customer_cart WHERE username=%s", (session["username"],))
    count = cur.fetchone()[0]
    cur.close(); conn.close()
    if count == 0:
        flash("Your cart is empty. Add items before billing.", "error")
    else:
        flash("Your cart is ready. A billing person will now handle checkout.", "success")
    return redirect(url_for("customer_dashboard"))


# ---------------------------------------------------------------------------
# BILLING
# ---------------------------------------------------------------------------

@app.route("/billing/dashboard")
@login_required("billing")
def billing_dashboard():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT COUNT(*) FROM customer_cart")
    cart_count = cur.fetchone()[0]
    cur.execute("SELECT COUNT(*) FROM billing_info")
    bill_count = cur.fetchone()[0]
    cur.close(); conn.close()
    return render_template("billing/dashboard.html", cart_count=cart_count, bill_count=bill_count)


@app.route("/billing/carts")
@login_required("billing")
def billing_carts():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT * FROM customer_cart")
    rows = cur.fetchall()
    cur.close(); conn.close()
    return render_template("billing/carts.html", rows=rows)


@app.route("/billing/generate", methods=["GET", "POST"])
@login_required("billing")
def billing_generate():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT DISTINCT username FROM customer_cart")
    customers = [r[0] for r in cur.fetchall()]

    bill_table = None
    total = None
    customer = None

    if request.method == "POST":
        customer = request.form.get("username", "").strip()
        stage = request.form.get("stage")

        cur.execute("SELECT item_name, quantity FROM customer_cart WHERE username=%s", (customer,))
        cart_items = cur.fetchall()

        if not cart_items:
            flash("No items found in customer's cart.", "error")
            cur.close(); conn.close()
            return redirect(url_for("billing_generate"))

        bill_table = []
        total = 0.0
        for item_name, qty in cart_items:
            cur.execute("SELECT price_per_unit FROM price_list WHERE item_name=%s", (item_name,))
            price_data = cur.fetchone()
            if not price_data:
                bill_table.append((item_name, qty, None, "Price not found!"))
                continue
            price = float(price_data[0])
            subtotal = qty * price
            total += subtotal
            bill_table.append((item_name, qty, price, subtotal))

        if stage == "confirm":
            cur.execute("INSERT INTO billing_info (username, total_amount, bill_date) VALUES (%s, %s, %s)",
                        (customer, total, date.today()))
            cur.execute("DELETE FROM customer_cart WHERE username=%s", (customer,))
            conn.commit()
            flash("Bill generated and saved successfully!", "success")
            cur.close(); conn.close()
            return redirect(url_for("billing_dashboard"))

    cur.close(); conn.close()
    return render_template("billing/generate.html", customers=customers,
                            bill_table=bill_table, total=total, customer=customer)


@app.route("/billing/records")
@login_required("billing")
def billing_records():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT * FROM billing_info ORDER BY id DESC")
    rows = cur.fetchall()
    cur.close(); conn.close()
    return render_template("billing/records.html", rows=rows)


@app.route("/billing/sell", methods=["GET", "POST"])
@login_required("billing")
def billing_sell():
    conn = get_connection(); cur = conn.cursor()
    cur.execute("SELECT DISTINCT username FROM customer_cart")
    customers = [r[0] for r in cur.fetchall()]
    cur.execute("SELECT username FROM vendor_users")
    vendors = [r[0] for r in cur.fetchall()]

    if request.method == "POST":
        customer = request.form.get("username", "").strip()
        vendor = request.form.get("vendor_name", "").strip()

        cur.execute("SELECT item_name, quantity FROM customer_cart WHERE username=%s", (customer,))
        items = cur.fetchall()

        if not items:
            flash("No items in this customer's cart.", "error")
        else:
            try:
                for item_name, qty in items:
                    cur.execute(
                        "UPDATE vendor_inventory SET quantity = quantity - %s "
                        "WHERE vendor_name=%s AND item_name=%s",
                        (qty, vendor, item_name),
                    )
                    cur.execute(
                        "INSERT INTO sales_records (vendor_name, item_name, quantity_sold, username, sale_date) "
                        "VALUES (%s, %s, %s, %s, %s)",
                        (vendor, item_name, qty, customer, date.today()),
                    )
                cur.execute("DELETE FROM customer_cart WHERE username=%s", (customer,))
                conn.commit()
                flash(f"Sold all items from {customer}'s cart and emptied it.", "success")
            except Exception as e:
                conn.rollback()
                flash(f"Error during sale: {e}", "error")

        cur.close(); conn.close()
        return redirect(url_for("billing_dashboard"))

    cur.close(); conn.close()
    return render_template("billing/sell.html", customers=customers, vendors=vendors)


if __name__ == "__main__":
    app.run(debug=True, port=5000)
