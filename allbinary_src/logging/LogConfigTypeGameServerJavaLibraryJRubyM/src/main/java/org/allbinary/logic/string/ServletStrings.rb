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
# package org.allbinary.logic.string

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module StringPackage

class ServletStrings
    attr_accessor :DOPOST, :DOGET, :REQUEST_EXCEPTION

    def jfields_org_allbinary_logic_string_ServletStrings
        @DOPOST = "doPost"
        @DOGET = "doGet"
        @REQUEST_EXCEPTION = "Request Failed"
    end

    def initialize
        jfields_org_allbinary_logic_string_ServletStrings
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_string_ServletStrings_instance
    end

    def self.instance()
        ServletStrings.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_string_ServletStrings_instance) ? @@jfields_org_allbinary_logic_string_ServletStrings_instance : nil
    end

    def self.instance=(value)
        ServletStrings.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_string_ServletStrings_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_string_ServletStrings_instance = ServletStrings.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ServletStrings.java_static_fields
            return ServletStrings.const_get(name, false) if ServletStrings.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    ServletStrings.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

