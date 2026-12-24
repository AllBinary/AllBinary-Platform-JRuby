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
# package org.allbinary.business.context.modules.storefront.statistics.inventory

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Business; module Context; module Modules; module Storefront; module Statistics; module Inventory

class StoreFrontInventoryStatisticsData
    attr_accessor :NAME, :NUMBEROFITEMS, :TOTALVALUE

    def jfields_org_allbinary_business_context_modules_storefront_statistics_inventory_StoreFrontInventoryStatisticsData
        @NAME = "STOREFRONT_INVENTORY_STATISTICS_NAME"
        @NUMBEROFITEMS = "STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS"
        @TOTALVALUE = "STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_business_context_modules_storefront_statistics_inventory_StoreFrontInventoryStatisticsData_instance
    end
    

    def initialize()
        jfields_org_allbinary_business_context_modules_storefront_statistics_inventory_StoreFrontInventoryStatisticsData
    end

    def self.instance()
        StoreFrontInventoryStatisticsData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_business_context_modules_storefront_statistics_inventory_StoreFrontInventoryStatisticsData_instance) ? @@jfields_org_allbinary_business_context_modules_storefront_statistics_inventory_StoreFrontInventoryStatisticsData_instance : nil
    end

    def self.instance=(value)
        StoreFrontInventoryStatisticsData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_business_context_modules_storefront_statistics_inventory_StoreFrontInventoryStatisticsData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_business_context_modules_storefront_statistics_inventory_StoreFrontInventoryStatisticsData_instance = StoreFrontInventoryStatisticsData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            StoreFrontInventoryStatisticsData.java_static_fields
            return StoreFrontInventoryStatisticsData.const_get(name, false) if StoreFrontInventoryStatisticsData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    StoreFrontInventoryStatisticsData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end; end

