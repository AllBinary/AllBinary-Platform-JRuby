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
require "org/allbinary/layer/LayerManagerLoggingBase"

module ::Org; module Allbinary; module Layer

class LayerManagerNoDebug < LayerManagerLoggingBase
    

    def self.getInstance()
        return @@jfields_org_allbinary_layer_LayerManagerNoDebug_instance
    end

    def self.instance()
        LayerManagerNoDebug.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_layer_LayerManagerNoDebug_instance) ? @@jfields_org_allbinary_layer_LayerManagerNoDebug_instance : nil
    end

    def self.instance=(value)
        LayerManagerNoDebug.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_layer_LayerManagerNoDebug_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_layer_LayerManagerNoDebug_instance = LayerManagerNoDebug.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            LayerManagerNoDebug.java_static_fields
            return LayerManagerNoDebug.const_get(name, false) if LayerManagerNoDebug.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    LayerManagerNoDebug.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

