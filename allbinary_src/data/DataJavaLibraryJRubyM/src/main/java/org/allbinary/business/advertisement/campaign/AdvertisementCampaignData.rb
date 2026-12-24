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
# package org.allbinary.business.advertisement.campaign

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Business; module Advertisement; module Campaign

class AdvertisementCampaignData
    attr_accessor :NAME, :DESCRIPTION, :CONFIG

    def jfields_org_allbinary_business_advertisement_campaign_AdvertisementCampaignData
        @NAME = "ADVERTISEMENTCAMPAIGN_NAME"
        @DESCRIPTION = "ADVERTISEMENTCAMPAIGN_DESCRIPTION"
        @CONFIG = "ADVERTISEMENTCAMPAIGN_CONFIG"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_business_advertisement_campaign_AdvertisementCampaignData_instance
    end
    

    def initialize()
        jfields_org_allbinary_business_advertisement_campaign_AdvertisementCampaignData
    end

    def self.instance()
        AdvertisementCampaignData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_business_advertisement_campaign_AdvertisementCampaignData_instance) ? @@jfields_org_allbinary_business_advertisement_campaign_AdvertisementCampaignData_instance : nil
    end

    def self.instance=(value)
        AdvertisementCampaignData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_business_advertisement_campaign_AdvertisementCampaignData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_business_advertisement_campaign_AdvertisementCampaignData_instance = AdvertisementCampaignData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AdvertisementCampaignData.java_static_fields
            return AdvertisementCampaignData.const_get(name, false) if AdvertisementCampaignData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    AdvertisementCampaignData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

