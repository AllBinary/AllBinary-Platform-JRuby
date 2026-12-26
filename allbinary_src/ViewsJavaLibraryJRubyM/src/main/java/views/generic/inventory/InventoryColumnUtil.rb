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
# package views.generic.inventory

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Views; module Generic; module Inventory

class InventoryColumnUtil
    attr_accessor :logUtil, :basicItemData

    def jfields_views_generic_inventory_InventoryColumnUtil
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @basicItemData = ::Org::Allbinary::Business::User::Commerce::Inventory::Item::BasicItemData.getInstance()
    end

    def initialize
        jfields_views_generic_inventory_InventoryColumnUtil
    end
    

    def self.getInstance()
        return @@jfields_views_generic_inventory_InventoryColumnUtil_instance
    end
    

    def getColumnWhereLike(inventoryEntity, category, column)
        @logUtil.putF("Start Category: " + (category).java_text, self, "getKeywords")
        keywords = ::Org::Allbinary::Util::BasicArrayListD.new()
        vectorOfHashMaps = inventoryEntity.getAllRows()
        size = vectorOfHashMaps.size()
        index = 0
        while index < size
            hashMap = vectorOfHashMaps.get(index)
            categoryName = hashMap.get(@basicItemData.CATEGORY)
            if !(::Org::Allbinary::Logic::StringPackage::StringValidationUtil.getInstance().isEmpty(categoryName)) && categoryName.start_with?(category)
                keywords.add(hashMap.get(column))
            end
            index += 1
        end
        return keywords
    end

    def self.instance()
        InventoryColumnUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_views_generic_inventory_InventoryColumnUtil_instance) ? @@jfields_views_generic_inventory_InventoryColumnUtil_instance : nil
    end

    def self.instance=(value)
        InventoryColumnUtil.java_static_fields unless @java_static_fields_started
        @@jfields_views_generic_inventory_InventoryColumnUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_views_generic_inventory_InventoryColumnUtil_instance = InventoryColumnUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            InventoryColumnUtil.java_static_fields
            return InventoryColumnUtil.const_get(name, false) if InventoryColumnUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Business; module User; module Commerce; module Inventory; module Item; autoload :BasicItemData, "org/allbinary/business/user/commerce/inventory/item/BasicItemData" unless const_defined?(:BasicItemData, false); end; end; end; end; end; end; end
module ::Org; module Allbinary; module DataPackage; module Tables; module User; module Commerce; module Inventory; module Item; autoload :InventoryEntity, "org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntity" unless const_defined?(:InventoryEntity, false); end; end; end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringValidationUtil, "org/allbinary/logic/string/StringValidationUtil" unless const_defined?(:StringValidationUtil, false); end; end; end; end

begin
    InventoryColumnUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

