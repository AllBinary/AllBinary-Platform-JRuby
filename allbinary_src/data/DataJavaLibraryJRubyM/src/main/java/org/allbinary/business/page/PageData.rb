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
# package org.allbinary.business.page

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Business; module Page

class PageData
    attr_accessor :NAME

    def jfields_org_allbinary_business_page_PageData
        @NAME = "PAGE_NAME"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_business_page_PageData_instance
    end
    

    def initialize()
        jfields_org_allbinary_business_page_PageData
    end

    def self.instance()
        PageData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_business_page_PageData_instance) ? @@jfields_org_allbinary_business_page_PageData_instance : nil
    end

    def self.instance=(value)
        PageData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_business_page_PageData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_business_page_PageData_instance = PageData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            PageData.java_static_fields
            return PageData.const_get(name, false) if PageData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    PageData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

