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
# package org.allbinary.string

require "java/lang/Object"
require "java/lang/JavaArithmetic"
# require "jsinterop/annotations/JsType"
# require "jsinterop/annotations/JsMethod"
# require "jsinterop/annotations/JsProperty"

module ::Org; module Allbinary; module StringPackage

class CommonLabels
    attr_accessor :WIDTH_LABEL, :HEIGHT_LABEL, :END_LABEL, :TOTAL_LABEL, :INDEX_LABEL, :START_LABEL, :COMMAND_LABEL, :NAME_LABEL, :START, :ELAPSED, :CURRENT, :NEXT, :ITEM_LABEL, :RESULT_, :COLON_SEP

    def jfields_org_allbinary_string_CommonLabels
        @WIDTH_LABEL = " Width: "
        @HEIGHT_LABEL = " Height: "
        @END_LABEL = "End: "
        @TOTAL_LABEL = "Total: "
        @INDEX_LABEL = "index: "
        @START_LABEL = "Start: "
        @COMMAND_LABEL = "Command: "
        @NAME_LABEL = "Name: "
        @START = @START_LABEL
        @ELAPSED = " Elapsed: "
        @CURRENT = " Current: "
        @NEXT = "Next"
        @ITEM_LABEL = "Item: "
        @RESULT_ = "Result: "
        @COLON_SEP = ": "
    end

    def initialize
        jfields_org_allbinary_string_CommonLabels
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_string_CommonLabels_instance
    end

    def self.instance()
        CommonLabels.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_string_CommonLabels_instance) ? @@jfields_org_allbinary_string_CommonLabels_instance : nil
    end

    def self.instance=(value)
        CommonLabels.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_string_CommonLabels_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_string_CommonLabels_instance = CommonLabels.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            CommonLabels.java_static_fields
            return CommonLabels.const_get(name, false) if CommonLabels.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    CommonLabels.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

