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

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Visual; module Transform; module Info

class BasicViewData
    attr_accessor :GENERICDIR, :USERDIR, :ADDRESSDIR, :BILLINGADDRESSDIR, :SHIPPINGADDRESSDIR, :COMMERCEDIR, :INVENTORYDIR, :BASKETDIR, :ITEMDIR, :MONEYDIR, :SHIPPINGDIR, :ORDERDIR, :ORDEREMAILDIR, :ORDERHISTORYDIR, :ORDERREVIEWDIR, :PAYMENTDIR, :GENERATIONDIR, :PRODUCTSDIR, :IGNOREXMLXSL, :REVIEWORDERVIEWXSL, :ORDERVIEWXSL, :INVENTORYXSL, :BASKETXSL, :CHECKOUTBASKETXSL, :MINIBASKETXSL, :BILLINGADDRESSCHANGEFORMXSL, :BILLINGADDRESSINPUTFORMXSL, :BILLINGADDRESSVIEWXSL, :SHIPPINGADDRESSCHANGEFORMXSL, :SHIPPINGADDRESSINPUTFORMXSL, :SHIPPINGADDRESSVIEWXSL, :NEWTAXADDRESSXSL, :EDITTAXADDRESSXSL, :SHIPPINGMETHODSXSL, :ORDERCUSTOMEREMAILVIEWXSL, :ORDERMANAGEREMAILVIEWXSL, :EDITCUSTOMERXSL, :ORDERHISTORYXSL, :PAYMENTVIEWXSL, :SUMMARYXSL, :PAYMENTGATEWAYOPTIONSXSL, :MAKEPAYMENTVIEWXSL

    def jfields_org_allbinary_logic_visual_transform_info_BasicViewData
        @GENERICDIR = "generic/"
        @USERDIR = (@GENERICDIR).java_text + "user/"
        @ADDRESSDIR = (@USERDIR).java_text + "address/"
        @BILLINGADDRESSDIR = (@ADDRESSDIR).java_text + "billing/"
        @SHIPPINGADDRESSDIR = (@ADDRESSDIR).java_text + "shipping/"
        @COMMERCEDIR = (@USERDIR).java_text + "commerce/"
        @INVENTORYDIR = (@COMMERCEDIR).java_text + "inventory/"
        @BASKETDIR = (@INVENTORYDIR).java_text + "basket/"
        @ITEMDIR = (@INVENTORYDIR).java_text + "item/"
        @MONEYDIR = (@COMMERCEDIR).java_text + "money/"
        @SHIPPINGDIR = (@COMMERCEDIR).java_text + "shipping/"
        @ORDERDIR = (@INVENTORYDIR).java_text + "order/"
        @ORDEREMAILDIR = (@ORDERDIR).java_text + "email/"
        @ORDERHISTORYDIR = (@ORDERDIR).java_text + "history/"
        @ORDERREVIEWDIR = (@ORDERDIR).java_text + "review/"
        @PAYMENTDIR = (@MONEYDIR).java_text + "payment/"
        @GENERATIONDIR = (@GENERICDIR).java_text + "generation/"
        @PRODUCTSDIR = (@GENERICDIR).java_text + "products/"
        @IGNOREXMLXSL = (@GENERICDIR).java_text + "ignoreXmlView.xsl"
        @REVIEWORDERVIEWXSL = (@ORDERREVIEWDIR).java_text + "reviewOrderView.xsl"
        @ORDERVIEWXSL = @REVIEWORDERVIEWXSL
        @INVENTORYXSL = (@INVENTORYDIR).java_text + "inventory.xsl"
        @BASKETXSL = (@BASKETDIR).java_text + "basket.xsl"
        @CHECKOUTBASKETXSL = (@BASKETDIR).java_text + "staticBasket.xsl"
        @MINIBASKETXSL = (@BASKETDIR).java_text + "miniBasket.xsl"
        @BILLINGADDRESSCHANGEFORMXSL = (@BILLINGADDRESSDIR).java_text + "billingAddressChangeForm.xsl"
        @BILLINGADDRESSINPUTFORMXSL = (@BILLINGADDRESSDIR).java_text + "billingAddressInputForm.xsl"
        @BILLINGADDRESSVIEWXSL = (@BILLINGADDRESSDIR).java_text + "billingAddressView.xsl"
        @SHIPPINGADDRESSCHANGEFORMXSL = (@SHIPPINGADDRESSDIR).java_text + "shippingAddressChangeForm.xsl"
        @SHIPPINGADDRESSINPUTFORMXSL = (@SHIPPINGADDRESSDIR).java_text + "shippingAddressInputForm.xsl"
        @SHIPPINGADDRESSVIEWXSL = (@SHIPPINGADDRESSDIR).java_text + "shippingAddressView.xsl"
        @NEWTAXADDRESSXSL = (@SHIPPINGADDRESSDIR).java_text + "newTaxAddressView.xsl"
        @EDITTAXADDRESSXSL = (@SHIPPINGADDRESSDIR).java_text + "editTaxAddressView.xsl"
        @SHIPPINGMETHODSXSL = (@SHIPPINGDIR).java_text + "shippingMethods.xsl"
        @ORDERCUSTOMEREMAILVIEWXSL = (@ORDEREMAILDIR).java_text + "orderCustomerEmailView.xsl"
        @ORDERMANAGEREMAILVIEWXSL = (@ORDEREMAILDIR).java_text + "orderManagerEmailView.xsl"
        @EDITCUSTOMERXSL = (@USERDIR).java_text + "editCustomerInputForm.xsl"
        @ORDERHISTORYXSL = (@ORDERHISTORYDIR).java_text + "orderHistory.xsl"
        @PAYMENTVIEWXSL = (@PAYMENTDIR).java_text + "paymentView.xsl"
        @SUMMARYXSL = (@ITEMDIR).java_text + "summary/summary.xsl"
        @PAYMENTGATEWAYOPTIONSXSL = (@PAYMENTDIR).java_text + "paymentGatewayOptions.xsl"
        @MAKEPAYMENTVIEWXSL = (@PAYMENTDIR).java_text + "invoice/" + "makePayment.xsl"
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

