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
# package org.allbinary.graphics.form.item

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Form; module Item

class CustomItemUtil
    attr_accessor :CUSTOM_ITEM_ARRAY

    def jfields_org_allbinary_graphics_form_item_CustomItemUtil
        @CUSTOM_ITEM_ARRAY = Array.new(0, nil)
    end

    def initialize
        jfields_org_allbinary_graphics_form_item_CustomItemUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_form_item_CustomItemUtil_instance
    end

    def self.instance()
        CustomItemUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_form_item_CustomItemUtil_instance) ? @@jfields_org_allbinary_graphics_form_item_CustomItemUtil_instance : nil
    end

    def self.instance=(value)
        CustomItemUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_form_item_CustomItemUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_form_item_CustomItemUtil_instance = CustomItemUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            CustomItemUtil.java_static_fields
            return CustomItemUtil.const_get(name, false) if CustomItemUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :ABCustomItem, "org/allbinary/graphics/form/item/ABCustomItem" unless const_defined?(:ABCustomItem, false)

begin
    CustomItemUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

