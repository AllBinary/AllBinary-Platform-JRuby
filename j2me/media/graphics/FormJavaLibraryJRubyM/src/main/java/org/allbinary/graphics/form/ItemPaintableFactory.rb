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
# package org.allbinary.graphics.form

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/graphics/form/ItemPaintable"

module ::Org; module Allbinary; module Graphics; module Form

class ItemPaintableFactory < ItemPaintable
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_form_ItemPaintableFactory_instance
    end
    

    # throws Exception
    def getInstanceItemPaintable(paintableForm)
        return @@jfields_org_allbinary_graphics_form_ItemPaintableFactory_instance
    end
    java_overload :getInstanceItemPaintable, 1, -> { [PaintableForm] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(PaintableForm)) end

    def self.instance()
        ItemPaintableFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_form_ItemPaintableFactory_instance) ? @@jfields_org_allbinary_graphics_form_ItemPaintableFactory_instance : nil
    end

    def self.instance=(value)
        ItemPaintableFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_form_ItemPaintableFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_form_ItemPaintableFactory_instance = ItemPaintableFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ItemPaintableFactory.java_static_fields
            return ItemPaintableFactory.const_get(name, false) if ItemPaintableFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :PaintableForm, "org/allbinary/graphics/form/PaintableForm" unless const_defined?(:PaintableForm, false)

begin
    ItemPaintableFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

