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
# package org.allbinary.business.user.role

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Business; module User; module Role

class BasicUserRoleFactory
    attr_accessor :INACTIVITYTIMEOUT, :CUSTOMERTIMEOUT, :CUSTOMERMAXSESSIONTIME, :MAXSESSIONTIME, :INSTALLER, :ADMINISTRATOR, :CUSTOMER, :SUBSCRIBERCUSTOMER, :WHOLESALECUSTOMER, :STOREMANAGER, :PRODUCTMANAGER, :CUSTOMERMANAGER, :PAYMENTMANAGER, :ORDERMANAGER, :WEBMANAGER, :REVIEWER, :SHIPPING, :ADJUSTER, :WORKFLOWEDITOR, :WIZARD, :VIEWEDITOR

    def jfields_org_allbinary_business_user_role_BasicUserRoleFactory
        @INACTIVITYTIMEOUT = 360000000
        @CUSTOMERTIMEOUT = 360000000
        @CUSTOMERMAXSESSIONTIME = 360000000
        @MAXSESSIONTIME = 360000000
        @INSTALLER = BasicUserRole.new("Installer", 16, @MAXSESSIONTIME, @INACTIVITYTIMEOUT)
        @ADMINISTRATOR = BasicUserRole.new("Administrator", 0, @MAXSESSIONTIME, @INACTIVITYTIMEOUT)
        @CUSTOMER = BasicUserRole.new("CustomerUser", "Customer User", 1, @CUSTOMERTIMEOUT, @CUSTOMERMAXSESSIONTIME)
        @SUBSCRIBERCUSTOMER = BasicUserRole.new("SubscriberUser", "Subscriber User", 2, @CUSTOMERTIMEOUT, @CUSTOMERMAXSESSIONTIME)
        @WHOLESALECUSTOMER = BasicUserRole.new("WholesaleUser", "Wholesale User", 3, @CUSTOMERTIMEOUT, @CUSTOMERMAXSESSIONTIME)
        @STOREMANAGER = BasicUserRole.new("StoreManager", "Store Manager", 4, @MAXSESSIONTIME, @INACTIVITYTIMEOUT)
        @PRODUCTMANAGER = BasicUserRole.new("ProductManager", "Product Manager", 5, @MAXSESSIONTIME, @INACTIVITYTIMEOUT)
        @CUSTOMERMANAGER = BasicUserRole.new("UserManager", "User Manager", 6, @MAXSESSIONTIME, @INACTIVITYTIMEOUT)
        @PAYMENTMANAGER = BasicUserRole.new("PaymentManager", "Payment Manager", 7, @MAXSESSIONTIME, @INACTIVITYTIMEOUT)
        @ORDERMANAGER = BasicUserRole.new("OrderManager", "Order Manager", 8, @MAXSESSIONTIME, @INACTIVITYTIMEOUT)
        @WEBMANAGER = BasicUserRole.new("WebManager", "Web Manager", 9, @MAXSESSIONTIME, @INACTIVITYTIMEOUT)
        @REVIEWER = BasicUserRole.new("Reviewer", 10, @MAXSESSIONTIME, @INACTIVITYTIMEOUT)
        @SHIPPING = BasicUserRole.new("Shipping", 11, @MAXSESSIONTIME, @INACTIVITYTIMEOUT)
        @ADJUSTER = BasicUserRole.new("Adjuster", 12, @MAXSESSIONTIME, @INACTIVITYTIMEOUT)
        @WORKFLOWEDITOR = BasicUserRole.new("WorkFlowEditor", "WorkFlow Editor", 13, @MAXSESSIONTIME, @INACTIVITYTIMEOUT)
        @WIZARD = BasicUserRole.new("WizardUser", "Wizard User", 14, @MAXSESSIONTIME, @INACTIVITYTIMEOUT)
        @VIEWEDITOR = BasicUserRole.new("ViewEditor", "View Editor", 15, @MAXSESSIONTIME, @INACTIVITYTIMEOUT)
    end

    def initialize
        jfields_org_allbinary_business_user_role_BasicUserRoleFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_business_user_role_BasicUserRoleFactory_instance
    end

    def self.instance()
        BasicUserRoleFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_business_user_role_BasicUserRoleFactory_instance) ? @@jfields_org_allbinary_business_user_role_BasicUserRoleFactory_instance : nil
    end

    def self.instance=(value)
        BasicUserRoleFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_business_user_role_BasicUserRoleFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_business_user_role_BasicUserRoleFactory_instance = BasicUserRoleFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            BasicUserRoleFactory.java_static_fields
            return BasicUserRoleFactory.const_get(name, false) if BasicUserRoleFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :BasicUserRole, "org/allbinary/business/user/role/BasicUserRole" unless const_defined?(:BasicUserRole, false)

begin
    BasicUserRoleFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

