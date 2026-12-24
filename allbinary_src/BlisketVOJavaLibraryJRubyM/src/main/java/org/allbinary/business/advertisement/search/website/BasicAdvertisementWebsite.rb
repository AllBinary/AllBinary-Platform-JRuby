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
# package org.allbinary.business.advertisement.search.website

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/business/advertisement/search/website/AdvertisementWebsiteInterface"

module ::Org; module Allbinary; module Business; module Advertisement; module Search; module Website

class BasicAdvertisementWebsite
    include AdvertisementWebsiteInterface
    attr_accessor :websiteId

    def jfields_org_allbinary_business_advertisement_search_website_BasicAdvertisementWebsite
        @websiteId = nil unless instance_variable_defined?(:@websiteId)
    end
    

    def initialize(websiteId)
        jfields_org_allbinary_business_advertisement_search_website_BasicAdvertisementWebsite
        @websiteId = websiteId
    end
    

    def toString()
        return @websiteId
    end
    java_overload :toString, 0
    alias_method :to_s, :toString
end

end; end; end; end; end; end

