#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.logic.visual.transform.info


module ::Org; module Allbinary; module Logic; module Visual; module Transform; module Info

class BasicViewData
    attr_accessor :GENERICDIR, :USERDIR, :ADDRESSDIR, :BILLINGADDRESSDIR, :SHIPPINGADDRESSDIR, :COMMERCEDIR, :INVENTORYDIR, :BASKETDIR, :ITEMDIR, :MONEYDIR, :SHIPPINGDIR, :ORDERDIR, :ORDEREMAILDIR, :ORDERHISTORYDIR, :ORDERREVIEWDIR, :PAYMENTDIR, :GENERATIONDIR, :PRODUCTSDIR, :IGNOREXMLXSL, :REVIEWORDERVIEWXSL, :ORDERVIEWXSL, :INVENTORYXSL, :BASKETXSL, :CHECKOUTBASKETXSL, :MINIBASKETXSL, :BILLINGADDRESSCHANGEFORMXSL, :BILLINGADDRESSINPUTFORMXSL, :BILLINGADDRESSVIEWXSL, :SHIPPINGADDRESSCHANGEFORMXSL, :SHIPPINGADDRESSINPUTFORMXSL, :SHIPPINGADDRESSVIEWXSL, :NEWTAXADDRESSXSL, :EDITTAXADDRESSXSL, :SHIPPINGMETHODSXSL, :ORDERCUSTOMEREMAILVIEWXSL, :ORDERMANAGEREMAILVIEWXSL, :EDITCUSTOMERXSL, :ORDERHISTORYXSL, :PAYMENTVIEWXSL, :SUMMARYXSL, :PAYMENTGATEWAYOPTIONSXSL, :MAKEPAYMENTVIEWXSL

    def jfields_org_allbinary_logic_visual_transform_info_BasicViewData
        @GENERICDIR = "generic/"
        @USERDIR = @GENERICDIR + "user/"
        @ADDRESSDIR = @USERDIR + "address/"
        @BILLINGADDRESSDIR = @ADDRESSDIR + "billing/"
        @SHIPPINGADDRESSDIR = @ADDRESSDIR + "shipping/"
        @COMMERCEDIR = @USERDIR + "commerce/"
        @INVENTORYDIR = @COMMERCEDIR + "inventory/"
        @BASKETDIR = @INVENTORYDIR + "basket/"
        @ITEMDIR = @INVENTORYDIR + "item/"
        @MONEYDIR = @COMMERCEDIR + "money/"
        @SHIPPINGDIR = @COMMERCEDIR + "shipping/"
        @ORDERDIR = @INVENTORYDIR + "order/"
        @ORDEREMAILDIR = @ORDERDIR + "email/"
        @ORDERHISTORYDIR = @ORDERDIR + "history/"
        @ORDERREVIEWDIR = @ORDERDIR + "review/"
        @PAYMENTDIR = @MONEYDIR + "payment/"
        @GENERATIONDIR = @GENERICDIR + "generation/"
        @PRODUCTSDIR = @GENERICDIR + "products/"
        @IGNOREXMLXSL = @GENERICDIR + "ignoreXmlView.xsl"
        @REVIEWORDERVIEWXSL = @ORDERREVIEWDIR + "reviewOrderView.xsl"
        @ORDERVIEWXSL = @REVIEWORDERVIEWXSL
        @INVENTORYXSL = @INVENTORYDIR + "inventory.xsl"
        @BASKETXSL = @BASKETDIR + "basket.xsl"
        @CHECKOUTBASKETXSL = @BASKETDIR + "staticBasket.xsl"
        @MINIBASKETXSL = @BASKETDIR + "miniBasket.xsl"
        @BILLINGADDRESSCHANGEFORMXSL = @BILLINGADDRESSDIR + "billingAddressChangeForm.xsl"
        @BILLINGADDRESSINPUTFORMXSL = @BILLINGADDRESSDIR + "billingAddressInputForm.xsl"
        @BILLINGADDRESSVIEWXSL = @BILLINGADDRESSDIR + "billingAddressView.xsl"
        @SHIPPINGADDRESSCHANGEFORMXSL = @SHIPPINGADDRESSDIR + "shippingAddressChangeForm.xsl"
        @SHIPPINGADDRESSINPUTFORMXSL = @SHIPPINGADDRESSDIR + "shippingAddressInputForm.xsl"
        @SHIPPINGADDRESSVIEWXSL = @SHIPPINGADDRESSDIR + "shippingAddressView.xsl"
        @NEWTAXADDRESSXSL = @SHIPPINGADDRESSDIR + "newTaxAddressView.xsl"
        @EDITTAXADDRESSXSL = @SHIPPINGADDRESSDIR + "editTaxAddressView.xsl"
        @SHIPPINGMETHODSXSL = @SHIPPINGDIR + "shippingMethods.xsl"
        @ORDERCUSTOMEREMAILVIEWXSL = @ORDEREMAILDIR + "orderCustomerEmailView.xsl"
        @ORDERMANAGEREMAILVIEWXSL = @ORDEREMAILDIR + "orderManagerEmailView.xsl"
        @EDITCUSTOMERXSL = @USERDIR + "editCustomerInputForm.xsl"
        @ORDERHISTORYXSL = @ORDERHISTORYDIR + "orderHistory.xsl"
        @PAYMENTVIEWXSL = @PAYMENTDIR + "paymentView.xsl"
        @SUMMARYXSL = @ITEMDIR + "summary/summary.xsl"
        @PAYMENTGATEWAYOPTIONSXSL = @PAYMENTDIR + "paymentGatewayOptions.xsl"
        @MAKEPAYMENTVIEWXSL = @PAYMENTDIR + "invoice/" + "makePayment.xsl"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_visual_transform_info_BasicViewData_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_visual_transform_info_BasicViewData
    end

    def self.instance()
        BasicViewData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_visual_transform_info_BasicViewData_instance) ? @@jfields_org_allbinary_logic_visual_transform_info_BasicViewData_instance : nil
    end

    def self.instance=(value)
        BasicViewData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_visual_transform_info_BasicViewData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_visual_transform_info_BasicViewData_instance = BasicViewData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            BasicViewData.java_static_fields
            return BasicViewData.const_get(name, false) if BasicViewData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    BasicViewData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

