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
# package org.allbinary.time

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module TimePackage

class TimeUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_time_TimeUtil_instance
    end
    

    def setCalendar(calendar, yearString, monthString, dayString, hourString)
        year = yearString.to_i
        month = monthString.to_i
        day = dayString.to_i
        hour = hourString.to_i
        calendar.set(year, month, day, hour, 0)
    end
    

    def setCalendarWithTime(calendar, yearString, monthString, dayString, hourString, minuteString, secondString)
        year = yearString.to_i
        month = monthString.to_i
        day = dayString.to_i
        hour = hourString.to_i
        minute = minuteString.to_i
        second = secondString.to_i
        calendar.set(year, month, day, hour, minute, second)
    end
    

    def setExpirationCalendar(calendar, yearsString, monthsString, daysString, hoursString, minutesString, secondsString)
        year = calendar.get(::JavaRuntime::Util::Calendar::YEAR) + yearsString.to_i
        month = calendar.get(::JavaRuntime::Util::Calendar::MONTH) + monthsString.to_i
        day = calendar.get(::JavaRuntime::Util::Calendar::DAY_OF_MONTH) + daysString.to_i
        hour = calendar.get(::JavaRuntime::Util::Calendar::HOUR) + hoursString.to_i
        minute = calendar.get(::JavaRuntime::Util::Calendar::MINUTE) + minutesString.to_i
        second = calendar.get(::JavaRuntime::Util::Calendar::SECOND) + secondsString.to_i
        calendar.set(year, month, day, hour, minute, second)
    end
    

    def getTotalTime(yearString, monthString, dayString, hourString, minuteString, secondString)
        time = @@jfields_org_allbinary_time_TimeUtil_calendar.getTimeInMillis()
        self.setExpirationCalendar(@@jfields_org_allbinary_time_TimeUtil_calendar, yearString, monthString, dayString, hourString, minuteString, secondString)
        timeDelta = @@jfields_org_allbinary_time_TimeUtil_calendar.getTimeInMillis()
        return ((jw = (timeDelta - time)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
    end

    def self.instance()
        TimeUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_time_TimeUtil_instance) ? @@jfields_org_allbinary_time_TimeUtil_instance : nil
    end

    def self.instance=(value)
        TimeUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_time_TimeUtil_instance = value
    end

    def self.calendar()
        TimeUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_time_TimeUtil_calendar) ? @@jfields_org_allbinary_time_TimeUtil_calendar : nil
    end

    def self.calendar=(value)
        TimeUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_time_TimeUtil_calendar = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_time_TimeUtil_instance = TimeUtil.new()
            @@jfields_org_allbinary_time_TimeUtil_calendar = ::JavaRuntime::Util::Calendar.getInstance()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            TimeUtil.java_static_fields
            return TimeUtil.const_get(name, false) if TimeUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Util; autoload :Calendar, "java/util/Calendar" unless const_defined?(:Calendar, false); end; end

begin
    TimeUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

