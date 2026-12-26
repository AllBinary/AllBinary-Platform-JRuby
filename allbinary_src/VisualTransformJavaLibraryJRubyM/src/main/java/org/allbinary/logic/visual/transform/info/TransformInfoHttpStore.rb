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
# package org.allbinary.logic.visual.transform.info

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"
# require "javax/servlet/jsp/PageContext"
require "org/allbinary/logic/visual/transform/info/TransformInfoHttp"
require "org/allbinary/logic/visual/transform/info/TransformInfoHttpStoreInterface"

module ::Org; module Allbinary; module Logic; module Visual; module Transform; module Info

class TransformInfoHttpStore < TransformInfoHttp
    include TransformInfoHttpStoreInterface
    attr_accessor :logUtil

    def jfields_org_allbinary_logic_visual_transform_info_TransformInfoHttpStore
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
    end

    def initialize(*args)
        case args.length
        when 2 then jnew_org_allbinary_logic_visual_transform_info_TransformInfoHttpStore_2(*args)
        when 3 then jnew_org_allbinary_logic_visual_transform_info_TransformInfoHttpStore_3(*args)
        else raise ArgumentError, "No constructor of TransformInfoHttpStore takes #{args.length} arguments"
        end
    end

    def jnew_org_allbinary_logic_visual_transform_info_TransformInfoHttpStore_3(*java_overload_args)
        java_m = 0
        java_n = 0
        (java_n += 1; java_m = 1) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::JavaRuntime::Util::HashMap)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::JavaRuntime::Util::HashMap)) && !(java_overload_args[2].is_a?(::Numeric) || java_overload_args[2] == true || java_overload_args[2] == false || java_overload_args[2].is_a?(::Array))
        (java_n += 1; java_m = 2) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Business::Context::Modules::Storefront::StoreFrontInterface)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::JavaRuntime::Util::HashMap)) && !(java_overload_args[2].is_a?(::Numeric) || java_overload_args[2] == true || java_overload_args[2] == false || java_overload_args[2].is_a?(::Array))
        if java_n > 1
            java_m = JavaOverloadPick.cached((::Module === self ? self : self.class), :jnew_org_allbinary_logic_visual_transform_info_TransformInfoHttpStore_3, java_overload_args) do
                java_p = nil
                java_p = JavaOverloadPick.better(java_p, 1, [::JavaRuntime::Util::HashMap, ::JavaRuntime::Util::HashMap, nil]) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::JavaRuntime::Util::HashMap)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::JavaRuntime::Util::HashMap)) && !(java_overload_args[2].is_a?(::Numeric) || java_overload_args[2] == true || java_overload_args[2] == false || java_overload_args[2].is_a?(::Array))
                java_p = JavaOverloadPick.better(java_p, 2, [::Org::Allbinary::Business::Context::Modules::Storefront::StoreFrontInterface, ::JavaRuntime::Util::HashMap, nil]) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Business::Context::Modules::Storefront::StoreFrontInterface)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::JavaRuntime::Util::HashMap)) && !(java_overload_args[2].is_a?(::Numeric) || java_overload_args[2] == true || java_overload_args[2] == false || java_overload_args[2].is_a?(::Array))
                java_p[0]
            end
        end
        return jnew_org_allbinary_logic_visual_transform_info_TransformInfoHttpStore_3_1(*java_overload_args) if java_m == 1
        return jnew_org_allbinary_logic_visual_transform_info_TransformInfoHttpStore_3_2(*java_overload_args) if java_m == 2
        return jnew_org_allbinary_logic_visual_transform_info_TransformInfoHttpStore_3_2(*java_overload_args)
    end
    

    def jnew_org_allbinary_logic_visual_transform_info_TransformInfoHttpStore_2(propertiesHashMap, pageContext)
        TransformInfoHttpStore.superclass.instance_method(:initialize).bind(self).call(propertiesHashMap, pageContext, true)
        jfields_org_allbinary_logic_visual_transform_info_TransformInfoHttpStore
        if ::Org::Allbinary::Logic::Communication::Log::Config::Type::LogConfigTypes::LOGGING.contains(::Org::Allbinary::Logic::Communication::Log::Config::Type::LogConfigTypeFactory.getInstance().VIEW)
            @logUtil.putF("Properties HashMap: " + (propertiesHashMap.to_s).java_text, self, @commonStrings.CONSTRUCTOR)
        end
    end
    

    def jnew_org_allbinary_logic_visual_transform_info_TransformInfoHttpStore_3_1(databaseHashMap, propertiesHashMap, pageContext)
        TransformInfoHttpStore.superclass.instance_method(:initialize).bind(self).call(databaseHashMap, propertiesHashMap, pageContext)
        jfields_org_allbinary_logic_visual_transform_info_TransformInfoHttpStore
        if ::Org::Allbinary::Logic::Communication::Log::Config::Type::LogConfigTypes::LOGGING.contains(::Org::Allbinary::Logic::Communication::Log::Config::Type::LogConfigTypeFactory.getInstance().VIEW)
            stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
            stringBuffer.append("Database HashMap: ")
            stringBuffer.append(databaseHashMap.to_s)
            stringBuffer.append("\nProperties HashMap: ")
            stringBuffer.append(propertiesHashMap.to_s)
            @logUtil.putF(stringBuffer.to_s, self, "Constructor(HashMap, HashMap , PageContext)")
        end
        self.setStoreName(databaseHashMap.get(::Org::Allbinary::Business::Context::Modules::Storefront::StoreFrontData.getInstance().NAME))
    end
    

    def jnew_org_allbinary_logic_visual_transform_info_TransformInfoHttpStore_3_2(storeFrontInterface, propertiesHashMap, pageContext)
        TransformInfoHttpStore.superclass.instance_method(:initialize).bind(self).call(propertiesHashMap, pageContext)
        jfields_org_allbinary_logic_visual_transform_info_TransformInfoHttpStore
        if ::Org::Allbinary::Logic::Communication::Log::Config::Type::LogConfigTypes::LOGGING.contains(::Org::Allbinary::Logic::Communication::Log::Config::Type::LogConfigTypeFactory.getInstance().VIEW)
            @logUtil.putF("Properties HashMap: " + (propertiesHashMap.to_s).java_text, self, @commonStrings.CONSTRUCTOR)
        end
        self.setStoreName(storeFrontInterface.getName())
    end
    

    # throws Exception
    def getPath()
        stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        stringBuffer.append(::Org::Allbinary::Globals::URLGLOBALS.getMainPath())
        stringBuffer.append(::Org::Allbinary::Globals::FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
        stringBuffer.append(self.getStoreName())
        stringBuffer.append(::Org::Allbinary::Logic::Io::Path::AbPathData.getInstance().SEPARATOR)
        return stringBuffer.to_s
    end
    java_overload :getPath, 0
    

    # throws Exception
    def getTemplateFilePath()
        return ::Org::Allbinary::Logic::Io::Path::AbPath.new(self.getPath(), self.getTemplateFile())
    end
    java_overload :getTemplateFilePath, 0
    

    # throws Exception
    def getObjectConfigFilePath()
        return ::Org::Allbinary::Logic::Io::Path::AbPath.new(self.getPath(), self.getObjectConfigFile())
    end
    java_overload :getObjectConfigFilePath, 0
    

    # throws Exception
    def getDataFilePath()
        return ::Org::Allbinary::Logic::Io::Path::AbPath.new(self.getPath(), self.getDataFile())
    end
    java_overload :getDataFilePath, 0
    

    def setStoreName(value)
        TransformInfoHttpStore.superclass.java_super_method(:setStoreName, 1).bind(self).call(value)
    end
    java_overload :setStoreName, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def getStoreName()
        return TransformInfoHttpStore.superclass.java_super_method(:getStoreName, 0).bind(self).call()
    end
    java_overload :getStoreName, 0
end

module ::JavaRuntime; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Org; module Allbinary; module Business; module Context; module Modules; module Storefront; autoload :StoreFrontData, "org/allbinary/business/context/modules/storefront/StoreFrontData" unless const_defined?(:StoreFrontData, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Business; module Context; module Modules; module Storefront; autoload :StoreFrontInterface, "org/allbinary/business/context/modules/storefront/StoreFrontInterface" unless const_defined?(:StoreFrontInterface, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Globals; autoload :FREEBLISKET_PATH_GLOBALS, "org/allbinary/globals/FREEBLISKET_PATH_GLOBALS" unless const_defined?(:FREEBLISKET_PATH_GLOBALS, false); end; end; end
module ::Org; module Allbinary; module Globals; autoload :URLGLOBALS, "org/allbinary/globals/URLGLOBALS" unless const_defined?(:URLGLOBALS, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Io; module Path; autoload :AbPath, "org/allbinary/logic/io/path/AbPath" unless const_defined?(:AbPath, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Io; module Path; autoload :AbPathData, "org/allbinary/logic/io/path/AbPathData" unless const_defined?(:AbPathData, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; module Config; module Type; autoload :LogConfigTypeFactory, "org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory" unless const_defined?(:LogConfigTypeFactory, false); end; end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; module Config; module Type; autoload :LogConfigTypes, "org/allbinary/logic/communication/log/config/type/LogConfigTypes" unless const_defined?(:LogConfigTypes, false); end; end; end; end; end; end; end

end; end; end; end; end; end

