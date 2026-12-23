package com.wizzer.mle.codegen;

import com.wizzer.mle.codegen.*;

public class MasterMakefileTemplate
{
  protected static String nl;
  public static synchronized MasterMakefileTemplate create(String lineSeparator)
  {
    nl = lineSeparator;
    MasterMakefileTemplate result = new MasterMakefileTemplate();
    nl = null;
    return result;
  }

  public final String NL = nl == null ? (System.getProperties().getProperty("line.separator")) : nl;
  protected final String TEXT_1 = "##########################################################################" + NL + "# -*- Makefile -*-" + NL + "#" + NL + "# The MIT License (MIT)" + NL + "#" + NL + "# Copyright (c) 2000-2020 Wizzer Works" + NL + "#" + NL + "# Permission is hereby granted, free of charge, to any person obtaining a copy" + NL + "# of this software and associated documentation files (the \"Software\"), to deal" + NL + "# in the Software without restriction, including without limitation the rights" + NL + "# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell" + NL + "# copies of the Software, and to permit persons to whom the Software is" + NL + "# furnished to do so, subject to the following conditions:" + NL + "#" + NL + "# The above copyright notice and this permission notice shall be included in all" + NL + "# copies or substantial portions of the Software." + NL + "#" + NL + "# THE SOFTWARE IS PROVIDED \"AS IS\", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR" + NL + "# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY," + NL + "# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE" + NL + "# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER" + NL + "# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM," + NL + "# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE" + NL + "# SOFTWARE." + NL + "#" + NL + "#  For information concerning this header file, contact Mark S. Millard," + NL + "#  of Wizzer Works at msm@wizzerworks.com." + NL + "#" + NL + "#  More information concerning Wizzer Works may be found at" + NL + "#" + NL + "#      http://www.wizzerworks.com" + NL + "#" + NL + "##########################################################################" + NL + "" + NL + "ISM_DEPTH = ../.." + NL + "include $(ISM_DEPTH)/ismdefs" + NL + "" + NL + "all $(COMMONTARGS):" + NL + "" + NL + "gengroup: $(ISM_DEPTH)/workprints/";
  protected final String TEXT_2 = NL + "\tcd `pwd`/$(ISM_DEPTH); gengroup -c";
  protected final String TEXT_3 = " ";
  protected final String TEXT_4 = " workprints/";
  protected final String TEXT_5 = NL + NL + "genscene: $(ISM_DEPTH)/workprints/";
  protected final String TEXT_6 = NL + "\tcd `pwd`/$(ISM_DEPTH); genscene -c";
  protected final String TEXT_7 = NL + NL + "genmedia: $(ISM_DEPTH)/workprints/";
  protected final String TEXT_8 = NL + "\tcd `pwd`/$(ISM_DEPTH); genmedia";
  protected final String TEXT_9 = NL + NL + "gentables: $(ISM_DEPTH)/workprints/";
  protected final String TEXT_10 = NL + "\tcd `pwd`/$(ISM_DEPTH); gentables -c";
  protected final String TEXT_11 = NL + NL + "genppscript: $(ISM_DEPTH)/workprints/";
  protected final String TEXT_12 = NL + "\tcd `pwd`/$(ISM_DEPTH); genppscript";
  protected final String TEXT_13 = NL;
  protected final String TEXT_14 = ": genppscript" + NL;
  protected final String TEXT_15 = ": gengroup genscene genmedia gentables" + NL + "" + NL + "gendpp: ";
  protected final String TEXT_16 = NL + "\tcd `pwd`/$(ISM_DEPTH); gendpp -c";
  protected final String TEXT_17 = "/";
  protected final String TEXT_18 = NL + NL + "include $(ISMRULES)";

  public String generate(Object argument)
  {
    final StringBuffer stringBuffer = new StringBuffer();
    IMasteringConfiguration config = (IMasteringConfiguration)argument;
    String projectName = (String)config.getPropertyValue(IMasteringConfiguration.PROJECT_NAME);
    String projectDestination = (String)config.getPropertyValue(IMasteringConfiguration.PROJECT_DESTINATION_DIRECTORY);
    String projectSource = (String)config.getPropertyValue(IMasteringConfiguration.PROJECT_SOURCE_DIRECTORY);
    Boolean isVerbose = (Boolean)config.getPropertyValue(IMasteringConfiguration.VERBOSE);
    Boolean isBigEndian = (Boolean)config.getPropertyValue(IMasteringConfiguration.ENDIAN_MODE);
    String tags = (String)config.getPropertyValue(IMasteringConfiguration.TAGS);
    String workprint = (String)config.getPropertyValue(IMasteringConfiguration.DWP);
    String playprint = (String)config.getPropertyValue(IMasteringConfiguration.DPP);
    String actorid = (String)config.getPropertyValue(IMasteringConfiguration.GENGROUP_ACTORID);
    String groupid = (String)config.getPropertyValue(IMasteringConfiguration.GENGROUP_GROUPID);
    Boolean isGroupFixedPoint = (Boolean)config.getPropertyValue(IMasteringConfiguration.GENGROUP_FIXED_POINT);
    String sceneid = (String)config.getPropertyValue(IMasteringConfiguration.GENSCENE_SCENEID);
    Boolean isSceneFixedPoint = (Boolean)config.getPropertyValue(IMasteringConfiguration.GENSCENE_FIXED_POINT);
    String bom = (String)config.getPropertyValue(IMasteringConfiguration.GENMEDIA_INVENTORY);
    String script = (String)config.getPropertyValue(IMasteringConfiguration.GENPPSCRIPT_SCRIPT);
    String toc = (String)config.getPropertyValue(IMasteringConfiguration.GENPPSCRIPT_TOC);
    stringBuffer.append(TEXT_1);
    stringBuffer.append(workprint);
    stringBuffer.append(TEXT_2);
    if (isVerbose.booleanValue())
		stringBuffer.append(" -v");
    if (isBigEndian.booleanValue())
		stringBuffer.append(" -b");
	else
		stringBuffer.append(" -l");
    if (isGroupFixedPoint.booleanValue())
		stringBuffer.append(" -f");
    stringBuffer.append(" -d");
    stringBuffer.append(TEXT_3);
    stringBuffer.append(projectDestination);
    stringBuffer.append(TEXT_3);
    stringBuffer.append(tags);
    stringBuffer.append(TEXT_4);
    stringBuffer.append(workprint);
    stringBuffer.append(TEXT_3);
    stringBuffer.append(actorid);
    stringBuffer.append(TEXT_3);
    stringBuffer.append(groupid);
    stringBuffer.append(TEXT_5);
    stringBuffer.append(workprint);
    stringBuffer.append(TEXT_6);
    if (isVerbose.booleanValue())
		stringBuffer.append(" -v");
    if (isBigEndian.booleanValue())
		stringBuffer.append(" -b");
	else
		stringBuffer.append(" -l");
    if (isSceneFixedPoint.booleanValue())
		stringBuffer.append(" -f");
    stringBuffer.append(" -d");
    stringBuffer.append(TEXT_3);
    stringBuffer.append(projectDestination);
    stringBuffer.append(TEXT_3);
    stringBuffer.append(tags);
    stringBuffer.append(TEXT_4);
    stringBuffer.append(workprint);
    stringBuffer.append(TEXT_3);
    stringBuffer.append(sceneid);
    stringBuffer.append(TEXT_7);
    stringBuffer.append(workprint);
    stringBuffer.append(TEXT_8);
    if (isBigEndian.booleanValue())
		stringBuffer.append(" -b");
	else
		stringBuffer.append(" -l");
    stringBuffer.append(" -d");
    stringBuffer.append(TEXT_3);
    stringBuffer.append(projectDestination);
    stringBuffer.append(TEXT_3);
    stringBuffer.append(tags);
    stringBuffer.append(TEXT_4);
    stringBuffer.append(workprint);
    stringBuffer.append(TEXT_3);
    stringBuffer.append(bom);
    stringBuffer.append(TEXT_9);
    stringBuffer.append(workprint);
    stringBuffer.append(TEXT_10);
    stringBuffer.append(" -d");
    stringBuffer.append(TEXT_3);
    stringBuffer.append(projectDestination);
    stringBuffer.append(TEXT_3);
    stringBuffer.append(tags);
    stringBuffer.append(TEXT_4);
    stringBuffer.append(workprint);
    stringBuffer.append(TEXT_11);
    stringBuffer.append(workprint);
    stringBuffer.append(TEXT_12);
    stringBuffer.append(" -d");
    stringBuffer.append(TEXT_3);
    stringBuffer.append(projectDestination);
    stringBuffer.append(TEXT_3);
    stringBuffer.append(tags);
    stringBuffer.append(TEXT_4);
    stringBuffer.append(workprint);
    stringBuffer.append(TEXT_3);
    stringBuffer.append(playprint);
    stringBuffer.append(TEXT_3);
    stringBuffer.append(script);
    stringBuffer.append(TEXT_3);
    stringBuffer.append(toc);
    stringBuffer.append(TEXT_13);
    stringBuffer.append(TEXT_13);
    stringBuffer.append(script);
    stringBuffer.append(TEXT_14);
    stringBuffer.append(TEXT_13);
    stringBuffer.append(playprint);
    stringBuffer.append(TEXT_15);
    stringBuffer.append(playprint);
    stringBuffer.append(TEXT_3);
    stringBuffer.append(script);
    stringBuffer.append(TEXT_16);
    if (isBigEndian.booleanValue())
		stringBuffer.append(" -b");
	else
		stringBuffer.append(" -l");
    stringBuffer.append(" -d");
    stringBuffer.append(TEXT_3);
    stringBuffer.append(projectDestination);
    stringBuffer.append(TEXT_3);
    stringBuffer.append("-s");
    stringBuffer.append(TEXT_3);
    stringBuffer.append(projectDestination);
    stringBuffer.append(TEXT_3);
    stringBuffer.append(tags);
    stringBuffer.append(TEXT_4);
    stringBuffer.append(workprint);
    stringBuffer.append(TEXT_3);
    stringBuffer.append(projectDestination);
    stringBuffer.append(TEXT_17);
    stringBuffer.append(script);
    stringBuffer.append(TEXT_18);
    stringBuffer.append(TEXT_13);
    return stringBuffer.toString();
  }
}
