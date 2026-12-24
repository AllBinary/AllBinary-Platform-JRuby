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
# package org.allbinary.business.advertisement.area

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Business; module Advertisement; module Area

class AdvertisementAreaData
    attr_accessor :NAME, :DESCRIPTION, :CONSTRAINTS

    def jfields_org_allbinary_business_advertisement_area_AdvertisementAreaData
        @NAME = "ADVERTISEMENT_NAME"
        @DESCRIPTION = "ADVERTISEMENT_DESCRIPTION"
        @CONSTRAINTS = "ADVERTISEMENT_CONSTRAINTS"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_business_advertisement_area_AdvertisementAreaData_instance
    end
    

    def initialize()
        jfields_org_allbinary_business_advertisement_area_AdvertisementAreaData
    end

    def self.instance()
        AdvertisementAreaData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_business_advertisement_area_AdvertisementAreaData_instance) ? @@jfields_org_allbinary_business_advertisement_area_AdvertisementAreaData_instance : nil
    end

    def self.instance=(value)
        AdvertisementAreaData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_business_advertisement_area_AdvertisementAreaData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_business_advertisement_area_AdvertisementAreaData_instance = AdvertisementAreaData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AdvertisementAreaData.java_static_fields
            return AdvertisementAreaData.const_get(name, false) if AdvertisementAreaData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    AdvertisementAreaData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

