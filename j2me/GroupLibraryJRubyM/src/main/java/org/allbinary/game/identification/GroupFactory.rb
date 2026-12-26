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
# package org.allbinary.game.identification

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Identification

class GroupFactory
    attr_accessor :logUtil, :NULL_GROUP_ARRAY, :list, :index

    def jfields_org_allbinary_game_identification_GroupFactory
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @NULL_GROUP_ARRAY = Array.new(0, nil)
        @list = ::Org::Allbinary::Util::BasicArrayListD.new()
        @index = 0
    end

    def initialize
        jfields_org_allbinary_game_identification_GroupFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_identification_GroupFactory_instance
    end
    

    def getNextGroup()
        group = @list.objectArray[@index]
        @index = ((((@index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        return group
    end
    

    def getNextGroupByName(name)
        group = self.getNextGroup()
        group.setName(name)
        return group
    end
    

    def init(groups, nameArray)
        stringMaker = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        _TEAM = "Team "
        @list.clear()
        @index = 0
        size = @list.size()
        name = nil
        while size < groups
            name = stringUtil.EMPTY_STRING
            if size < nameArray.length
                name = nameArray[size]
            else
                stringMaker.delete(0, stringMaker.length())
                name = stringMaker.append(_TEAM).appendint(size).to_s
            end
            @list.add(Group.new(name, ((((size + 3)).to_i + 32768) % 65536 - 32768)))
            size = ((((size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end

    def self.instance()
        GroupFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_identification_GroupFactory_instance) ? @@jfields_org_allbinary_game_identification_GroupFactory_instance : nil
    end

    def self.instance=(value)
        GroupFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_identification_GroupFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_identification_GroupFactory_instance = GroupFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GroupFactory.java_static_fields
            return GroupFactory.const_get(name, false) if GroupFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
autoload :Group, "org/allbinary/game/identification/Group" unless const_defined?(:Group, false)

begin
    GroupFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

