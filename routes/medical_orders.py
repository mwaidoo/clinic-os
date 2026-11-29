
from flask import Blueprint, render_template, abort

from services.order_service import (
    get_all_orders,
    get_order_by_id,
    get_services_by_order_id,
    get_authorizations_by_order_id,
    get_denials_by_order_id
)


medical_orders_bp = Blueprint(
    "medical_orders",
    __name__,
    url_prefix="/orders"
)


@medical_orders_bp.route("/")
def list_orders():

    orders = get_all_orders()

    return render_template(
        "orders/list.html",
        orders=orders
    )


@medical_orders_bp.route("/<int:order_id>")
def order_detail(order_id):

    order = get_order_by_id(order_id)

    if order is None:
        abort(404)

    services = get_services_by_order_id(order_id)

    authorizations = get_authorizations_by_order_id(order_id)

    denials = get_denials_by_order_id(order_id)

    return render_template(
        "orders/detail.html",
        order=order,
        services=services,
        authorizations=authorizations,
        denials=denials
    )


