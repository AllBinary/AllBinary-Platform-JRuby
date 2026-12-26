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
# package org.allbinary.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/layer/Layer"

module ::Org; module Allbinary; module Layer

class NullLayer < Layer
    

    def self.getInstance()
        return @@jfields_org_allbinary_layer_NullLayer_instance
    end
    

    def initialize()
        super(0, 0)
    end
    

    def paint(graphics)
    end
    java_overload :paint, 1, -> { [::Javax::Microedition::Lcdui::Graphics] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) end

    def self.instance()
        NullLayer.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_layer_NullLayer_instance) ? @@jfields_org_allbinary_layer_NullLayer_instance : nil
    end

    def self.instance=(value)
        NullLayer.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_layer_NullLayer_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_layer_NullLayer_instance = NullLayer.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            NullLayer.java_static_fields
            return NullLayer.const_get(name, false) if NullLayer.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end

begin
    NullLayer.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

