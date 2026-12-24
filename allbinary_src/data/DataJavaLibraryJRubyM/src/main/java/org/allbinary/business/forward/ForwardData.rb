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
# package org.allbinary.business.forward

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Business; module Forward

class ForwardData
    attr_accessor :PAGE, :NAME, :VALUE

    def jfields_org_allbinary_business_forward_ForwardData
        @PAGE = "FORWARD_PAGE"
        @NAME = "FORWARD_NAME"
        @VALUE = "FORWARD_VALUE"
    end
    

    def initialize()
        jfields_org_allbinary_business_forward_ForwardData
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_business_forward_ForwardData_instance
    end

    def self.instance()
        ForwardData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_business_forward_ForwardData_instance) ? @@jfields_org_allbinary_business_forward_ForwardData_instance : nil
    end

    def self.instance=(value)
        ForwardData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_business_forward_ForwardData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_business_forward_ForwardData_instance = ForwardData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ForwardData.java_static_fields
            return ForwardData.const_get(name, false) if ForwardData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    ForwardData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

