<?xml version='1.0' encoding='UTF-8'?>
<Project Type="Project" LVVersion="24008000">
	<Property Name="NI.LV.All.SaveVersion" Type="Str">24.0</Property>
	<Property Name="NI.LV.All.SourceOnly" Type="Bool">true</Property>
	<Item Name="My Computer" Type="My Computer">
		<Property Name="server.app.propertiesEnabled" Type="Bool">true</Property>
		<Property Name="server.control.propertiesEnabled" Type="Bool">true</Property>
		<Property Name="server.tcp.enabled" Type="Bool">false</Property>
		<Property Name="server.tcp.port" Type="Int">0</Property>
		<Property Name="server.tcp.serviceName" Type="Str">My Computer/VI Server</Property>
		<Property Name="server.tcp.serviceName.default" Type="Str">My Computer/VI Server</Property>
		<Property Name="server.vi.callsEnabled" Type="Bool">true</Property>
		<Property Name="server.vi.propertiesEnabled" Type="Bool">true</Property>
		<Property Name="specify.custom.address" Type="Bool">false</Property>
		<Item Name="Publish Data.vi" Type="VI" URL="../Publish Data.vi"/>
		<Item Name="Publish State Data.ctl" Type="VI" URL="../Publish State Data.ctl"/>
		<Item Name="Publish_States.ctl" Type="VI" URL="../Publish_States.ctl"/>
		<Item Name="Query Measurements.vi" Type="VI" URL="../Query Measurements.vi"/>
		<Item Name="Query Metadata.vi" Type="VI" URL="../Query Metadata.vi"/>
		<Item Name="Query Steps.vi" Type="VI" URL="../Query Steps.vi"/>
		<Item Name="README.txt" Type="Document" URL="../README.txt"/>
		<Item Name="Dependencies" Type="Dependencies">
			<Item Name="Create Hardware Items and Aliases.vi" Type="VI" URL="../Create Hardware Items and Aliases.vi"/>
			<Item Name="Create Metadata and Aliases.vi" Type="VI" URL="../Create Metadata and Aliases.vi"/>
			<Item Name="Create Operators and Aliases.vi" Type="VI" URL="../Create Operators and Aliases.vi"/>
			<Item Name="Create Software Items and Aliases.vi" Type="VI" URL="../Create Software Items and Aliases.vi"/>
			<Item Name="Create Test Stations and Aliases.vi" Type="VI" URL="../Create Test Stations and Aliases.vi"/>
			<Item Name="Create UUT Instances and Aliases.vi" Type="VI" URL="../Create UUT Instances and Aliases.vi"/>
			<Item Name="Create UUTs and Aliases.vi" Type="VI" URL="../Create UUTs and Aliases.vi"/>
			<Item Name="Initialize Data Store Paths.vi" Type="VI" URL="../../Common/Initialize Data Store Paths.vi"/>
			<Item Name="Restore Data Store Paths.vi" Type="VI" URL="../../Common/Restore Data Store Paths.vi"/>
			<Item Name="Test Result Info.ctl" Type="VI" URL="../Test Result Info.ctl"/>
			<Item Name="Write Environment Variable.vi" Type="VI" URL="../../Common/Write Environment Variable.vi"/>
		</Item>
		<Item Name="Build Specifications" Type="Build"/>
	</Item>
</Project>
