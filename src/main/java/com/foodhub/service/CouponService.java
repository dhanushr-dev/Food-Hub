package com.foodhub.service;

import com.foodhub.dao.CouponDAO;
import com.foodhub.model.Coupon;

import java.util.List;

public class CouponService {
    private final CouponDAO couponDAO = new CouponDAO();

    public Coupon validateAndGetCoupon(String code, double cartSubtotal) {
        if (code == null || code.trim().isEmpty()) {
            return null;
        }
        Coupon coupon = couponDAO.getByCode(code.trim());
        if (coupon == null || !coupon.isActive()) {
            return null;
        }
        if (cartSubtotal < coupon.getMinOrderAmount()) {
            return null;
        }
        return coupon;
    }

    public double calculateDiscount(Coupon coupon, double cartSubtotal) {
        if (coupon == null || cartSubtotal < coupon.getMinOrderAmount()) {
            return 0.0;
        }
        double discount = (cartSubtotal * coupon.getDiscountPercent()) / 100.0;
        if (discount > coupon.getMaxDiscount()) {
            discount = coupon.getMaxDiscount();
        }
        return Math.round(discount * 100.0) / 100.0;
    }

    public List<Coupon> getActiveCoupons() {
        return couponDAO.getActiveCoupons();
    }
}
