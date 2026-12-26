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
# package org.allbinary.business.time.modified

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/data/tree/dom/DomNodeInterface"

module ::Org; module Allbinary; module Business; module TimePackage; module Modified

class TimeLastModifiedView
    include ::Org::Allbinary::DataPackage::Tree::Dom::DomNodeInterface
    attr_accessor :timeLastModified

    def jfields_org_allbinary_business_time_modified_TimeLastModifiedView
        @timeLastModified = nil unless instance_variable_defined?(:@timeLastModified)
    end

    def initialize(*args)
        case args.length
        when 1 then jnew_org_allbinary_business_time_modified_TimeLastModifiedView_1(*args)
        else raise ArgumentError, "No constructor of TimeLastModifiedView takes #{args.length} arguments"
        end
    end

    def jnew_org_allbinary_business_time_modified_TimeLastModifiedView_1(*java_overload_args)
        java_m = 0
        java_n = 0
        (java_n += 1; java_m = 1) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(TimeLastModified))
        (java_n += 1; java_m = 2) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::W3c::Dom::Node))
        if java_n > 1
            java_m = JavaOverloadPick.cached((::Module === self ? self : self.class), :jnew_org_allbinary_business_time_modified_TimeLastModifiedView_1, java_overload_args) do
                java_p = nil
                java_p = JavaOverloadPick.better(java_p, 1, [TimeLastModified]) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(TimeLastModified))
                java_p = JavaOverloadPick.better(java_p, 2, [::Org::W3c::Dom::Node]) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::W3c::Dom::Node))
                java_p[0]
            end
        end
        return jnew_org_allbinary_business_time_modified_TimeLastModifiedView_1_1(*java_overload_args) if java_m == 1
        return jnew_org_allbinary_business_time_modified_TimeLastModifiedView_1_2(*java_overload_args) if java_m == 2
        return jnew_org_allbinary_business_time_modified_TimeLastModifiedView_1_2(*java_overload_args)
    end
    

    def jnew_org_allbinary_business_time_modified_TimeLastModifiedView_1_1(timeLastModified)
        jfields_org_allbinary_business_time_modified_TimeLastModifiedView
        self.setTimeLastModified(timeLastModified)
    end
    

    def jnew_org_allbinary_business_time_modified_TimeLastModifiedView_1_2(node)
        jfields_org_allbinary_business_time_modified_TimeLastModifiedView
        self.setTimeLastModified(TimeLastModified.new(::Org::Allbinary::DataPackage::Tree::Dom::DomNodeHelper.getTextNodeValue(node)))
    end
    

    # throws Exception
    def toXmlNode(document)
        return ::Org::Allbinary::DataPackage::Tree::Dom::ModDomHelper.createTextNode(document, ::Org::Allbinary::Business::Entry::EntryData.getInstance().TIMECREATED, self.getTimeLastModified().to_s)
    end
    java_overload :toXmlNode, 1
    

    def getTimeLastModified()
        return @timeLastModified
    end
    java_overload :getTimeLastModified, 0
    

    def setTimeLastModified(timeLastModified)
        @timeLastModified = timeLastModified
    end
    java_overload :setTimeLastModified, 1
end

module ::Org; module Allbinary; module Business; module Entry; autoload :EntryData, "org/allbinary/business/entry/EntryData" unless const_defined?(:EntryData, false); end; end; end; end
module ::Org; module Allbinary; module DataPackage; module Tree; module Dom; autoload :DomNodeHelper, "org/allbinary/data/tree/dom/DomNodeHelper" unless const_defined?(:DomNodeHelper, false); end; end; end; end; end
module ::Org; module Allbinary; module DataPackage; module Tree; module Dom; autoload :ModDomHelper, "org/allbinary/data/tree/dom/ModDomHelper" unless const_defined?(:ModDomHelper, false); end; end; end; end; end
module ::Org; module W3c; module Dom; autoload :Document, "org/w3c/dom/Document" unless const_defined?(:Document, false); end; end; end
module ::Org; module W3c; module Dom; autoload :Node, "org/w3c/dom/Node" unless const_defined?(:Node, false); end; end; end
autoload :TimeLastModified, "org/allbinary/business/time/modified/TimeLastModified" unless const_defined?(:TimeLastModified, false)

end; end; end; end; end

