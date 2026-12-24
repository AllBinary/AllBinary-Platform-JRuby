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
# package org.allbinary.business.user.commerce.inventory.item.option

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Business; module User; module Commerce; module Inventory; module Item; module Option

class XmlOptionItemData

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:XML_FILE_STATUS, "XMLOPTIONITEM_XML_FILE_STATUS")
        const_set(:OPTION_XML_FILE, "XMLOPTIONITEM_OPTION_XML_FILE")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:XML_FILE_STATUS, :OPTION_XML_FILE].include?(name)
            XmlOptionItemData.java_static_fields
            return XmlOptionItemData.const_get(name, false) if XmlOptionItemData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    XmlOptionItemData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end; end

