# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.graphics.form

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Form

class ItemIndexDx
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_form_ItemIndexDx_instance
    end
    

    # throws Exception
    def getDx(index, item, dx, dy)
        return 0
    end

    def self.instance()
        ItemIndexDx.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_form_ItemIndexDx_instance) ? @@jfields_org_allbinary_graphics_form_ItemIndexDx_instance : nil
    end

    def self.instance=(value)
        ItemIndexDx.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_form_ItemIndexDx_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_form_ItemIndexDx_instance = ItemIndexDx.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ItemIndexDx.java_static_fields
            return ItemIndexDx.const_get(name, false) if ItemIndexDx.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Graphics; module Form; module Item; autoload :ABCustomItem, "org/allbinary/graphics/form/item/ABCustomItem" unless const_defined?(:ABCustomItem, false); end; end; end; end; end

begin
    ItemIndexDx.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

