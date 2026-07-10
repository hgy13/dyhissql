Select 1 As 序号,出院科室名称,住院医师,COUNT(*) AS 出院人次,sum(实际住院天数) AS 住院天数和, ROUND(AVG(实际住院天数), 2) AS 平均住院天数,
    SUM(NVL(费用, 0)) AS 总费用,ROUND(AVG(费用), 2) AS 平均费用,
    SUM(CASE WHEN NVL(西药费, 0) > 0 OR NVL(中成药费, 0) > 0 OR NVL(医疗机构中药制剂费, 0) > 0 OR NVL(中草药费, 0) > 0 THEN 1 ELSE 0 END) AS 使用药品人次,
    SUM(NVL(西药费, 0) + NVL(中成药费, 0)  + NVL(中草药费, 0)) AS 药品金额,
    SUM(NVL(西药人次, 0)) AS 西药人次,SUM(NVL(西药费, 0)) AS 西药金额,
    SUM(NVL(抗菌药物人次, 0)) AS 抗菌药物人次,SUM(NVL(抗菌药物费用, 0)) AS 抗菌药物费用,
    SUM(NVL(中成药人次, 0)) AS 中成药人次,SUM(NVL(中成药费, 0)) AS 中成药金额,
    SUM(NVL(医疗机构中药制剂人次, 0)) AS 制剂人次,SUM(NVL(医疗机构中药制剂费, 0)) AS 中药制剂,
    SUM(NVL(中草药人次, 0)) AS 中草药人次,SUM(NVL(中草药费, 0)) AS 中草药金额,
    SUM(NVL(配方颗粒人次, 0)) AS 免煎剂人次,SUM(NVL(配方颗粒, 0)) AS 免煎剂,
    SUM(NVL(散装中药人次, 0)) AS 散装中药人次,SUM(NVL(散装中药, 0)) AS 散装中药,
    SUM(NVL(中医治疗人次, 0)) AS 中医治疗人次,SUM(NVL(中医治疗费用, 0)) AS 中医治疗费,
    SUM(NVL(治疗类费用, 0)) AS 治疗类费用,SUM(NVL(中医类治疗费, 0)) AS 中医类治疗费,SUM(NVL(以中医为主人次, 0)) AS 以中医为主人次,
    -- 22 中医类费用 (中医治疗费用+中成药费+中草药费)
    SUM(CASE When  NVL(中医治疗费用, 0) > 0 Or  NVL(中成药费, 0) > 0 Or NVL(中草药费, 0) > 0 THEN 1 ELSE 0 End) AS 中医类人次,
    SUM( NVL(中医治疗费用, 0)+NVL(中成药费, 0)+ NVL(中草药费, 0)) AS 中医类费用,

    -- 24 物理治疗类费用
    Null AS 物理治疗类费用,
    -- 25 物理治疗类人次 (有物理治疗类费用>0则计1)
    Null AS 物理治疗类人次,
    -- 26 康复类治疗费用 (因缺乏明确字段，暂用0)
   null AS 康复类治疗费用,
    -- 27 康复类治疗人次
    Null AS 康复类治疗人次,
    -- 29 中成药及中药人次 (有以上任一费用>0则计1)
    SUM(CASE When   NVL(中成药费, 0) > 0 Or NVL(中草药费, 0) > 0  THEN 1 ELSE 0 End) AS 中成药及中药人次,
    -- 28 中成药及中药金额 (中成药+医疗机构中药制剂+中草药)
    SUM(NVL(中成药费, 0)+ NVL(中草药费, 0)) AS 中成药及中药金额

FROM (
Select A1.出院时间,A1.病区,A1.入院科室名称,A1.出院科室名称,A1.住院医师,A1.住院流水号,A1.入院时间,A1.住院次数,A1.实际住院天数,
            A1.合同单位,A1.病案状态,A1.姓名,A1.性别,A1.年龄大于一周岁年,A1.年龄小于一周岁月龄,A1.年龄小于一周岁天龄,A1.年龄,A1.国籍名称,
            A1.民族名称,A1.现住址省名称,A1.现住址市名称,A1.现住址县名称,A1.现住址其他部分,A1.现住址电话,A1.入院途径,A1.治疗类别,
            A1.入院时情况,A1.确诊日期,A1.入院病房号,A1.转科科室1名称,A1.转科日期1,A1.出院病房号,A1.实施临床路径,A1.临床路径类别,A1.科主任,
            A1.主任医师,A1.主治医师,A1.责任护士,A1.病案质量最终,A1.质控医师,A1.质控护士,A1.质控日期,A1.离院方式,A1.拟接收机构,
            A1.再住院计划,A1.再住院计划目的,A1.临床路径标志,Case When A5.路径执行记录id Is Not Null Then 1 Else A1.符合临床路径 End As 符合临床路径,
      A6.西医出院诊断编码1,A6.西医出院诊断名称1,A6.西医出院诊断编码2,
            A6.西医出院诊断名称2,A6.西医出院诊断编码3,A6.西医出院诊断名称3,A6.西医出院诊断编码4,A6.西医出院诊断名称4,A6.中医出院诊断编码1,
            A6.中医出院诊断名称1,A6.中医出院诊断编码2,A6.中医出院诊断名称2,A6.中医出院证候编码1,中医出院证候名称1,A5.路径执行记录id,
            A5.模版id,A5.入径类型,A5.路径状态,nvl(a5.路径状态归类,'未进入') As 路径状态归类,A5.操作员,A5.操作时间,A5.有效标志,A5.入径诊断编码,A5.入径诊断名称,A5.主路径标志,
            A5.路径名称,A5.实际入径天数,A5.出径结论,A5.出径时间,A5.父模版id,A5.症候id,A5.症候名称,
            A2.西医入院诊断编码1,A2.西医入院诊断名称1,A2.西医出院诊断入院病情1,A2.西医出院诊断代码1,A2.西医出院诊断名称1 As 西医出院诊断名称1_首页,
            A2.西医出院诊断代码后1,A2.西医出院诊断名称后1,A2.出院时转归代码,A2.中医门诊诊断代码1,A2.中医门诊诊断名称1 As 中医门诊诊断名称1_首页,A2.中医出院诊断代码1,
            A2.中医出院诊断名称1 As 中医出院诊断名称1_首页,A2.中医出院诊断入院病情代码1,A2.主病入院病情,A2.中医门诊证候编码,A2.中医门诊证候名称,A2.中医治则编码,
            A2.中医治则名称,A2.中医治法编码1,A2.中医治法名称1,A2.中医治法编码2,A2.中医治法名称2,A2.病理诊断编码1,A2.病理诊断名称1,A2.病理号,
            A2.病理结果描述编号,A2.临床与病理诊断,A3.费用,A3.人次,A3.西药人次,A3.西药费,A3.抗菌药物人次,A3.抗菌药物费用,A3.中成药人次,
            A3.中成药费,A3.医疗机构中药制剂人次,A3.医疗机构中药制剂费,A3.中草药人次,A3.中草药费,A3.散装中药人次,A3.散装中药,A3.配方颗粒人次,
            A3.配方颗粒,A3.中医诊断人次,A3.中医诊断费,A3.中医治疗人次,A3.中医治疗费用,A3.中医外治人次,A3.中医外治费,A3.中医骨伤人次,
            A3.中医骨伤费,A3.中医针刺灸法人次,A3.中医针刺灸法费,A3.中医推拿人次,A3.中医推拿治疗费,A3.中医肛肠人次,A3.中医肛肠费,
            A3.中医特殊治疗人次,A3.中医特殊治疗费,A3.中药特殊调配加工费用人次,A3.中药特殊调配加工费用,A3.治疗类费用,A3.中医类治疗费,
            A3.中医类治疗费占比,A3.以中医为主人次
    From (Select a.Out_Time As 出院时间, A1.Nurse_Station_Name As 病区, E1.Dept_Name As 入院科室名称, g.Dept_Name As 出院科室名称, Nvl(J4.Name, '-') As 住院医师, a.Inpatient_Id As 住院流水号,
             a.In_Time As 入院时间, a.In_Times As 住院次数, a.In_Days As 实际住院天数, c.Pact_Name As 合同单位,
             Decode(a.Record_Status, 1, '未提交', 2, '已提交', 3, '整理', 4, '打回', 5, '编码', 6, '归档', 7, '解封') As 病案状态, a.Name As 姓名, Decode(a.Gender, 1, '男', 2, '女') As 性别,
             a.Age As 年龄大于一周岁年, a.Month_Age As 年龄小于一周岁月龄, a.Day_Age As 年龄小于一周岁天龄, Round((a.In_Time - a.Birthday) / 365, 2) 年龄, a.Country_Name As 国籍名称,
             a.Nation_Name As 民族名称, a.Present_Province_Name As 现住址省名称, a.Present_City_Name As 现住址市名称, a.Present_County_Name As 现住址县名称, a.Present_Other As 现住址其他部分,
             a.Present_Tel As 现住址电话, Decode(a.In_Type, 1, '急诊', 2, '门诊', 3, '其他医疗机构转入', 9, '其他') As 入院途径,
             Decode(a.Cure_Type, 1, '中医', '1.1', '中医', '1.2', '民族医', 2, '中西医', 3, '西医') As 治疗类别, B2.Element_Name As 入院时情况, /*CV5501.12*/ a.Confirmeddate As 确诊日期,
             a.In_Dept_Roomnumber As 入院病房号, F1.Dept_Name As 转科科室1名称, a.Transfer_Date As 转科日期1, a.Out_Dept_Roomnumber As 出院病房号, a.Clinical_Path As 实施临床路径,
             Decode(a.Clinical_Path, '1', '中医', '2', '西医', '3', '否') As 临床路径类别, Nvl(J1.Name, '-') As 科主任, Nvl(J2.Name, '-') As 主任医师, Nvl(J3.Name, '-') As 主治医师,
             Nvl(J5.Name, '-') As 责任护士, Decode(a.Record_Quality2, '1', '甲', '2', '乙', '3', '丙', '-') 病案质量最终, Nvl(J9.Name, '-') As 质控医师, Nvl(J10.Name, '-') As 质控护士, a.Qc_Date As 质控日期,
             Decode(a.Out_Type, '1', '医嘱离院', '2', '医嘱转院', '3', '医嘱转社区卫生服务机构乡镇卫生院', '4', '非医嘱离院', '5', '死亡', '9', '其他') As 离院方式, a.Receiving_Hos_Name As 拟接收机构,
             Decode(a.In_Plan_Flag, '1', '无', '2', '有', '-') As 再住院计划, a.In_Plan_Reason As 再住院计划目的,
       decode(nvl(a1.EXT5,'0'),'0','不符合临床路径','1','符合不入径','2','已入径','3','已出径') AS 临床路径标志,decode(nvl(a1.EXT5,'0'),'0',0,'1',1,'2',1,'3',1) 符合临床路径
    From Mrs_Base a, f_Ip_Inmaininfo A1, c_Dictionary B1 /*医疗付费方式*/, c_Dictionary B2 /*入院时情况*/, c_Dictionary B3 /*血型*/, c_Dictionary B4 /*rh*/, c_Pactunit c, c_Dept E1, c_Dept F1, c_Dept F2,
         c_Dept F3, c_Dept g, c_Staff J1, c_Staff J2, c_Staff J3, c_Staff J4, c_Staff J5, c_Staff J6, c_Staff J7, c_Staff J8, c_Staff J9, c_Staff J10, c_Staff J11, c_Staff J12, c_Staff J13, c_Staff J14
    Where a.Inpatient_Id = A1.Inpatient_Id And a.Medical_Payment_Type = B1.Element_Value(+) And a.Insituation = B2.Element_Value(+) And a.Blood_Type = B3.Element_Value(+) And a.Rh = B4.Element_Value(+) --
            And a.Pact_Id = c.Id(+) And a.In_Dept_Id = E1.Id(+) And a.Transfer_Dept_Id = F1.Id(+) And a.Transfer_Dept_Id2 = F2.Id(+) And a.Transfer_Dept_Id3 = F3.Id(+) --
            And a.Out_Dept_Id = g.Id(+) And a.Dept_Director_Code = J1.Id(+) And a.Professional_Doc_Id = J2.Id(+) And a.Attending_Doc_Id = J3.Id(+) And a.Inhos_Doc_Id = J4.Id(+) --
            And a.Duty_Nur_Id = J5.Id(+) And a.Refresher_Doc_Id = J6.Id(+) And a.Intern_Doc_Id = J7.Id(+) And a.Coding_Empl_Code = J8.Id(+) And a.Qc_Doc_Id = J9.Id(+) And a.Qc_Nur_Id = J10.Id(+) --
            And a.Submit_Id = J11.Id(+) And a.Archive_Id = J12.Id(+) And a.Return_Id = J13.Id(+) And a.Oper_Id = J14.Id(+) --
             And B1.Type_Code(+) = 'CV07.10.005' And B2.Type_Code(+) = 'CV5501.12' And B3.Type_Code(+) = 'CV04.50.005' And
            B4.Type_Code(+) = 'CV04.50.020' --
            And a.Hos_Id = '0102' And a.Record_Status Not In ('1') --And a.patient_no ='00411312'
            And a.Out_Time Between to_date('2026-07-06 00:00:00','yyyy/mm/dd hh24:mi:ss') And to_date('2026-07-06 23:59:59','yyyy/mm/dd hh24:mi:ss')) a1,
    (
    --a2:首页诊断
    --包含西医门诊诊断、西医入院诊断,西医出院诊断1、、损伤中毒、病理诊断中医门诊诊断、中医出院诊断、中医门诊证候、中医治则、中医治法
    Select a.Inpatient_Id As 住院流水号, a.Indiagnosis_Code As 西医入院诊断编码1, a.Indiagnosis_Name As 西医入院诊断名称1,
             Decode(a.Main_Diag_Condition, '1', '有', '2', '临床未确定', '3', '情况不明', '4', '无') 西医出院诊断入院病情1, a.Main_Diag_Code As 西医出院诊断代码1, a.Main_Diag_Name As 西医出院诊断名称1,
             a.Main_Diag_Code2 As 西医出院诊断代码后1, a.Main_Diag_Name2 As 西医出院诊断名称后1,
             Decode(a.Outcome_State_Code, '治愈', '1', '好转', '2', '未愈 ', '3', '死亡', '4', '其他', '9') As 出院时转归代码, a.Cm_Clinic_Diag_Code As 中医门诊诊断代码1,
             a.Cm_Clinic_Diag_Name As 中医门诊诊断名称1, a.Main_Disease_Code As 中医出院诊断代码1, a.Main_Disease_Name As 中医出院诊断名称1, a.Main_Disease_Condition As 中医出院诊断入院病情代码1,
             Decode(a.Main_Disease_Condition, '1', '有', '2', '临床未确定', '3', '情况不明', '4', '无') As 主病入院病情, a.Tcmcliniczhcode As 中医门诊证候编码, a.Tcmcliniczh As 中医门诊证候名称,
             a.Zyzzbm As 中医治则编码, a.Zyzz As 中医治则名称, a.Zyzfbm As 中医治法编码1, a.Zyzf As 中医治法名称1, a.Zyzfbm2 As 中医治法编码2, a.Zyzf2 As 中医治法名称2,
             a.Pathology_Diag_Code As 病理诊断编码1, a.Pathology_Diag_Name As 病理诊断名称1, a.Pathology_Number As 病理号, a.Pathologydescribe_Code As 病理结果描述编号,
             Decode(a.Pathologydigsituation, '0', '未做', '1', '符合', '2', '不符合', '3', '不肯定') As 临床与病理诊断
    From Mrs_Base a
    Where a.Hos_Id = '0102' And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss')
    ) a2,
    (
    Select 住院流水号, Sum(金额) As 费用, 1 As 人次,
             --药品
             Decode(Sum(Decode(病案费目, '西药费', 金额, '抗菌药物费用', 金额, 0)), 0, 0, 1) As 西药人次,
             Sum(Decode(病案费目, '西药费', 金额, '抗菌药物费用', 金额, 0)) As 西药费,
             Decode(Sum(Decode(病案费目, '抗菌药物费用', 金额, 0)), 0, 0, 1) As 抗菌药物人次, Sum(Decode(病案费目, '抗菌药物费用', 金额, 0)) As 抗菌药物费用,
             Decode(Sum(Decode(病案费目, '中成药费', 金额, '医疗机构中药制剂费', 金额, 0)), 0, 0, 1) As 中成药人次,
             Sum(Decode(病案费目, '中成药费', 金额, '医疗机构中药制剂费', 金额, 0)) As 中成药费,
             Decode(Sum(Decode(病案费目, '医疗机构中药制剂', 金额, 0)), 0, 0, 1) As 医疗机构中药制剂人次,
             Sum(Decode(病案费目, '医疗机构中药制剂', 金额, 0)) As 医疗机构中药制剂费,
             Decode(Sum(Decode(病案费目, '中草药费', 金额, 0)), 0, 0, 1) As 中草药人次, Sum(Decode(病案费目, '中草药费', 金额, 0)) As 中草药费,
             Decode(Sum(Decode(Nvl(配方颗粒, '0') || 病案费目, '0中草药费', 金额, 0)), 0, 0, 1) As 散装中药人次,
             Sum(Decode(Nvl(配方颗粒, '0') || 病案费目, '0中草药费', 金额, 0)) As 散装中药,
             Decode(Sum(Decode(Nvl(配方颗粒, '0') || 病案费目, '1中草药费', 金额, 0)), 0, 0, 1) As 配方颗粒人次,
             Sum(Decode(Nvl(配方颗粒, '0') || 病案费目, '1中草药费', 金额, 0)) As 配方颗粒,
             -- 中医类
             Decode(Sum(Decode(病案费目, '中医诊断费', 金额, 0)), 0, 0, 1) As 中医诊断人次, Sum(Decode(病案费目, '中医诊断费', 金额, 0)) As 中医诊断费,
             -- 中医治疗41-47
             Decode((Sum(Decode(病案费目, '中医外治费', 金额, 0)) + Sum(Decode(病案费目, '中医骨伤费', 金额, 0)) +
                             Sum(Decode(病案费目, '针刺灸法费', 金额, 0)) + Sum(Decode(病案费目, '中医推拿治疗费', 金额, 0)) +
                             Sum(Decode(病案费目, '中医肛肠治疗费', 金额, 0)) + Sum(Decode(病案费目, '中医特殊治疗费', 金额, 0))), 0, 0, 1) As 中医治疗人次,
             (Sum(Decode(病案费目, '中医外治费', 金额, 0)) + Sum(Decode(病案费目, '中医骨伤费', 金额, 0)) + Sum(Decode(病案费目, '针刺灸法费', 金额, 0)) +
                Sum(Decode(病案费目, '中医推拿治疗费', 金额, 0)) + Sum(Decode(病案费目, '中医肛肠治疗费', 金额, 0)) +
                Sum(Decode(病案费目, '中医特殊治疗费', 金额, 0))) As 中医治疗费用,
             Decode(Sum(Decode(病案费目, '中医外治费', 金额, 0)), 0, 0, 1) As 中医外治人次, Sum(Decode(病案费目, '中医外治费', 金额, 0)) As 中医外治费,
             Decode(Sum(Decode(病案费目, '中医骨伤费', 金额, 0)), 0, 0, 1) As 中医骨伤人次, Sum(Decode(病案费目, '中医骨伤费', 金额, 0)) As 中医骨伤费,
             Decode(Sum(Decode(病案费目, '针刺灸法费', 金额, 0)), 0, 0, 1) As 中医针刺灸法人次,
             Sum(Decode(病案费目, '针刺灸法费', 金额, 0)) As 中医针刺灸法费,
             Decode(Sum(Decode(病案费目, '中医推拿治疗费', 金额, 0)), 0, 0, 1) As 中医推拿人次,
             Sum(Decode(病案费目, '中医推拿治疗费', 金额, 0)) As 中医推拿治疗费,
             Decode(Sum(Decode(病案费目, '中医肛肠治疗费', 金额, 0)), 0, 0, 1) As 中医肛肠人次,
             Sum(Decode(病案费目, '中医肛肠治疗费', 金额, 0)) As 中医肛肠费,
             Decode(Sum(Decode(病案费目, '中医特殊治疗费', 金额, 0)), 0, 0, 1) As 中医特殊治疗人次,
             Sum(Decode(病案费目, '中医特殊治疗费', 金额, 0)) As 中医特殊治疗费,
             Decode(Sum(Decode(病案费目, '中药特殊调配加工费用', 金额, 0)), 0, 0, 1) As 中药特殊调配加工费用人次,
             Sum(Decode(病案费目, '中药特殊调配加工费用', 金额, 0)) As 中药特殊调配加工费用,
             -- 新增列：计算治疗费总和
             Sum(Decode(治疗费, 1, 金额, 0)) As 治疗类费用, Sum(Decode(中医治疗费, 1, 金额, 0)) As 中医类治疗费,
             -- 新增列：中医治疗费占比
             Round(Decode(Sum(Decode(治疗费, 1, 金额, 0)), 0, 0, Sum(Decode(中医治疗费, 1, 金额, 0)) / Sum(Decode(治疗费, 1, 金额, 0))), 4) As 中医类治疗费占比,
             -- 新增列：中医治疗人次
             Case
                 When Sum(Decode(治疗费, 1, 金额, 0)) = 0 Then
                    0
                 When Sum(Decode(中医治疗费, 1, 金额, 0)) / Sum(Decode(治疗费, 1, 金额, 0)) >= 0.6 Then
                    1
                 Else
                    0
             End As 以中医为主人次
    From (Select b.Inpatient_Id As 住院流水号, b.Drug_Id As 收费编码, b.Drug_Id As 项目id, b.Drug_Name As 项目名称, b.Term_Id As 组套id,
                         b.Term_Name As 组套名称, b.Specs As 规格, b.Term_Type As 药品类型, e.Element_Value As 病案编码, e.Element_Name As 病案费目,
                         b.Pack_Qty As 包装数, b.Qty As 数量, b.Days As 付数, b.Tot_Cost As 金额, b.Self_Cost As 自费金额, Nvl(b.Payproportion, 0) As 自费比例,
                         b.Pay_Cost As 自付金额, b.Pub_Cost As 公费金额, b.Eco_Cost As 优惠金额, b.Out_List_Code As 出库单流水号, b.Serial_Code As 序号,
                         b.Balance_State As 结算状态, F1.Dept_Name As 入院科室, F2.Dept_Name As 病区, F3.Dept_Name As 开单科室, F4.Dept_Name As 执行科室,
                         F5.Dept_Name As 发药科室, Decode(b.Term_Type, 'PCC', Decode(F5.Dept_Name, '配方颗粒药房', '1', '医共体中心免煎药房', '1')) As 配方颗粒,
                         Case
                             When e.Element_Name In
                                         ('非手术治疗项目费', '临床物理治疗费', '麻醉费', '手术费', '手术治疗费', '中医外治费', '中医骨伤费', '针刺灸法费', '中医推拿治疗费',
                                            '中医肛肠治疗费', '中医特殊治疗费', '中医其他费用', '西药费', '抗菌药物费用', '中成药费', '医疗机构中药制剂费', '中草药费', '血费',
                                            '白蛋白类制品费', '球蛋白类制品费', '凝血因子类制品费', '细胞因子类制品费', '治疗用一次性医用材料费', '手术用一次性医用材料费') Then
                                 1
                             Else
                                 0
                         End As 治疗费,
                         Case
                             When e.Element_Name In ('中医外治费', '中医骨伤费', '针刺灸法费', '中医推拿治疗费', '中医肛肠治疗费', '中医特殊治疗费', '中医其他费用',
                                            '中成药费', '医疗机构中药制剂费', '中草药费') Then
                                 1
                             Else
                                 0
                         End As 中医治疗费
             From Mrs_Base a, f_Ip_Druglist b, c_Drug_Detail c, c_Drug_Sort d, c_Dictionary e, c_Dept F1, c_Dept F2, c_Dept F3, c_Dept F4, c_Dept F5
             Where a.Inpatient_Id = b.Inpatient_Id And a.Hos_Id = b.Hos_Id And b.Drug_Id = c.Id(+) And c.Drug_Sort_Id = d.Id(+) And
                         d.Mr_Expense_Id = e.Element_Value(+) And e.Type_Code(+) = 'HSP_MR_EXPENSE' And b.Inhos_Dept_Id = F1.Id(+) And
                         b.Nurse_Station_Id = F2.Id(+) And b.Recipe_Dept_Id = F3.Id(+) And b.Execute_Dept_Id = F4.Id(+) And b.Drug_Dept_Id = F5.Id(+) And
                         a.Hos_Id = '0102' And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss') /*And b.Inpatient_Id In ('00066883_0102001_02')*/
             Union All
             Select b.Inpatient_Id, c.National_Code As 收费编码, b.Item_Id As 项目id, b.Term_Name As 项目名称, b.Term_Id As 组套id, b.Term_Name As 组套名称,
                        Null As 规格, c.Term_Type As 类型, e.Element_Value As 病案编码, e.Element_Name As 病案名称, Null As 包装数, b.Qty As 数量, Null As 付数,
                        b.Tot_Cost As 费用金额, b.Self_Cost As 自费金额, Nvl(b.Payproportion, 0) As 自费比例, b.Pay_Cost As 自付金额, b.Pub_Cost As 公费金额,
                        b.Eco_Cost As 优惠金额, Null As 出库单流水号, Null As 序号, b.Balance_State As 结算状态, F1.Dept_Name As 入院科室, F2.Dept_Name As 病区,
                        F3.Dept_Name As 开单科室, F4.Dept_Name As 执行科室, F5.Dept_Name As 发药科室, '0' As 配方颗粒,
                        Case
                             When e.Element_Name In
                                         ('非手术治疗项目费', '临床物理治疗费', '麻醉费', '手术费', '手术治疗费', '中医外治费', '中医骨伤费', '针刺灸法费', '中医推拿治疗费',
                                            '中医肛肠治疗费', '中医特殊治疗费', '中医其他费用', '西药费', '抗菌药物费用', '中成药费', '医疗机构中药制剂费', '中草药费', '血费',
                                            '白蛋白类制品费', '球蛋白类制品费', '凝血因子类制品费', '细胞因子类制品费', '治疗用一次性医用材料费', '手术用一次性医用材料费') Then
                                 1
                             Else
                                 0
                         End As 治疗费,
                         Case
                             When e.Element_Name In ('中医外治费', '中医骨伤费', '针刺灸法费', '中医推拿治疗费', '中医肛肠治疗费', '中医特殊治疗费', '中医其他费用',
                                            '中成药费', '医疗机构中药制剂费', '中草药费') Then
                                 1
                             Else
                                 0
                         End As 中医治疗费
             From Mrs_Base a, f_Ip_Itemlist b, c_Chargeitem c, c_Dictionary e, c_Dept F1, c_Dept F2, c_Dept F3, c_Dept F4, c_Dept F5
             Where a.Inpatient_Id = b.Inpatient_Id And a.Hos_Id = b.Hos_Id And b.Item_Id = c.Id(+) And c.Mr_Expense_Id = e.Element_Value(+) And
                         a.Hos_Id = '0102' And e.Type_Code(+) = 'HSP_MR_EXPENSE' And b.Inhos_Dept_Id = F1.Id(+) And b.Nur_Station_Id = F2.Id(+) And
                         b.Recipe_Dept_Id = F3.Id(+) And b.Execute_Dept_Id = F4.Id(+) And b.Stock_Dept_Id = F5.Id(+) And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss')
             )
    Group By 住院流水号
    )a3,
    (
    --取每个病人的最后执行的有效临床路径
    Select b.Inpatient_No As 住院流水号, Max(b.Id) As 路径执行记录id
    From Mrs_Base a, Cp_Main b
    Where a.Inpatient_Id = b.Inpatient_No And a.Hos_Id = '0102' And b.Cpmainflag = 1 And b.Valid_Flag = 1
    And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And	to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss')
    Group By b.Inpatient_No
    ) a4,
    (--临床路径执行记录表
    Select b.Id As 路径执行记录id, b.Cp_Id As 模版id, b.Inpatient_No As 住院流水号,
             Decode(b.Entrance_Type, '1', '正常入径', '2', '中途入径', b.Entrance_Type) As 入径类型,
             Decode(b.Cp_State, '1', '入径', '2', '执行中', '3', '正常出径', '4', '中途治愈出径', '5', '中途强制出径', '6', '中途好转出径', '7',
                             '中途变异出径', b.Cp_State) As 路径状态,Case WHEN B.CP_STATE IN ('3','4','6') THEN '完成' WHEN B.CP_STATE IN ('5','7') THEN '退出' ELSE '正在执行' END As 路径状态归类,
                b.Oper_Id As 操作员, b.Oper_Date As 操作时间,
             Decode(b.Valid_Flag, '0', '无效', '1', '有效', b.Valid_Flag) As 有效标志, b.Cp_Diagnosecode As 入径诊断编码, b.Cp_Diagnosename As 入径诊断名称,
             Decode(b.Cpmainflag, '0', '否', '1', '是', b.Cpmainflag) As 主路径标志, b.Cp_Name As 路径名称, b.Realindays As 实际入径天数,
             b.Assessinfo As 出径结论, b.Outcp_Date As 出径时间, b.Parent_Tpl_Id As 父模版id, b.Syndrome_Id As 症候id, b.Syndrome_Name As 症候名称,
             b.Hos_Id As 医院id, b.Branch_Hos_Id As 院区id
    From Mrs_Base a, Cp_Main b
    Where a.Inpatient_Id = b.Inpatient_No And a.Hos_Id = '0102' And b.Cpmainflag = 1 And b.Valid_Flag = 1 And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss')
    ) a5,
    (
    Select 住院流水号,
            max(decode(诊断分类,'西医出院诊断1',decode(序号,1,诊断编码,Null),null)） As 西医出院诊断编码1,
            max(decode(诊断分类,'西医出院诊断1',decode(序号,1,诊断名称,Null),null)） As 西医出院诊断名称1,
            max(decode(诊断分类,'西医出院诊断',decode(序号+1,2,诊断编码,Null),null)） As 西医出院诊断编码2,
            max(decode(诊断分类,'西医出院诊断',decode(序号+1,2,诊断名称,Null),null)） As 西医出院诊断名称2,
            max(decode(诊断分类,'西医出院诊断',decode(序号+1,3,诊断编码,Null),null)） As 西医出院诊断编码3,
            max(decode(诊断分类,'西医出院诊断',decode(序号+1,3,诊断名称,Null),null)） As 西医出院诊断名称3,
            max(decode(诊断分类,'西医出院诊断',decode(序号+1,4,诊断编码,Null),null)） As 西医出院诊断编码4,
            max(decode(诊断分类,'西医出院诊断',decode(序号+1,4,诊断名称,Null),null)） As 西医出院诊断名称4,
            max(decode(诊断分类,'中医出院诊断1',decode(序号,1,诊断编码,Null),null)） As 中医出院诊断编码1,
            max(decode(诊断分类,'中医出院诊断1',decode(序号,1,诊断名称,Null),null)） As 中医出院诊断名称1,
            max(decode(诊断分类,'中医出院诊断',decode(序号+1,2,诊断编码,Null),null)） As 中医出院诊断编码2,
            max(decode(诊断分类,'中医出院诊断',decode(序号+1,2,诊断名称,Null),null)） As 中医出院诊断名称2,
            max(decode(诊断分类,'中医出院证候1',decode(序号,1,诊断编码,Null),null)） As 中医出院证候编码1,
            max(decode(诊断分类,'中医出院证候1',decode(序号,1,诊断名称,Null),null)） As 中医出院证候名称1
          from(Select '诊断记录表' 来源, b.Inpatient_Id As 住院流水号, To_Number(b.Diag_Kind) As 诊断类型代码,
               Decode(b.Diag_Kind, '1', '西医出院诊断1', '2', '西医出院诊断', '3', '门诊诊断', '4', '损伤中毒诊断', 5, '病理诊断', '6', '中医出院诊断', '7',
                               '中医出院证候', '8', '门诊中医诊断', '9', '中医出院诊断1', '10', '中医出院证候1') As 诊断分类,
               Decode(b.Diag_Kind, '1', '主要诊断', '2', '其他诊断', '3', '门诊诊断', '4', '损伤中毒诊断', 5, '病理诊断', '6', '主病', '7', '主证', '8',
                               '门诊中医诊断', '9', '主要主病', '10', '主要主证') As 诊断类型,
               Row_Number() Over(Partition By b.Inpatient_Id, b.Diag_Kind Order By b.Seq_Id) As 序号, b.Seq_Id As 顺序号, b.Diag_Code As 诊断编码,
               b.Diag_Name As 诊断名称, b.Diag_Code2 As 诊断编码编码后, b.Diag_Name2 As 诊断名称编码后,
               Decode(b.In_Illness, '1', '有', '2', '临床未确定', '3', '情况不明', '4', '无') 入院病情,
               Decode(b.Outcome_State, '1', '治愈', '2', '好转', '3', '未愈', '4', '死亡', '9', '其他') 出院情况名称,
               Decode(b.Suspected_Flag, '1', '是', '0', '否') 是否疑似诊断,
               Decode(b.In_Illness_Doc, '1', '有', '2', '临床未确定', '3', '情况不明', '4', '无') 入院病情名称_医生,
               Decode(b.Outcome_State_Doc, '1', '治愈', '2', '好转', '3', '未愈', '4', '死亡', '9', '其他') 出院情况_医生
          From Mrs_Base a, Mrs_Base_Diagnose b
          Where a.Inpatient_Id = b.Inpatient_Id And a.Hos_Id = '0102' And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss'))
          Group By 住院流水号
    ) a6
    Where a1.住院流水号=a2.住院流水号(+) And a1.住院流水号=a3.住院流水号(+) And a1.住院流水号=a4.住院流水号(+)
    And a4.路径执行记录id=a5.路径执行记录id(+) And a1.住院流水号=a6.住院流水号(+)
) -- 结束内部查询
GROUP By   出院科室名称,住院医师

Union All
Select 2 As 序号,出院科室名称,'小计' As 住院医师,COUNT(*) AS 出院人次,sum(实际住院天数) AS 住院天数和, ROUND(AVG(实际住院天数), 2) AS 平均住院天数,
    SUM(NVL(费用, 0)) AS 总费用,ROUND(AVG(费用), 2) AS 平均费用,
    SUM(CASE WHEN NVL(西药费, 0) > 0 OR NVL(中成药费, 0) > 0 OR NVL(医疗机构中药制剂费, 0) > 0 OR NVL(中草药费, 0) > 0 THEN 1 ELSE 0 END) AS 使用药品人次,
    SUM(NVL(西药费, 0) + NVL(中成药费, 0)  + NVL(中草药费, 0)) AS 药品金额,
    SUM(NVL(西药人次, 0)) AS 西药人次,SUM(NVL(西药费, 0)) AS 西药金额,
    SUM(NVL(抗菌药物人次, 0)) AS 抗菌药物人次,SUM(NVL(抗菌药物费用, 0)) AS 抗菌药物费用,
    SUM(NVL(中成药人次, 0)) AS 中成药人次,SUM(NVL(中成药费, 0)) AS 中成药金额,
    SUM(NVL(医疗机构中药制剂人次, 0)) AS 制剂人次,SUM(NVL(医疗机构中药制剂费, 0)) AS 中药制剂,
    SUM(NVL(中草药人次, 0)) AS 中草药人次,SUM(NVL(中草药费, 0)) AS 中草药金额,
    SUM(NVL(配方颗粒人次, 0)) AS 免煎剂人次,SUM(NVL(配方颗粒, 0)) AS 免煎剂,
    SUM(NVL(散装中药人次, 0)) AS 散装中药人次,SUM(NVL(散装中药, 0)) AS 散装中药,
    SUM(NVL(中医治疗人次, 0)) AS 中医治疗人次,SUM(NVL(中医治疗费用, 0)) AS 中医治疗费,
    SUM(NVL(治疗类费用, 0)) AS 治疗类费用,SUM(NVL(中医类治疗费, 0)) AS 中医类治疗费,SUM(NVL(以中医为主人次, 0)) AS 以中医为主人次,
    -- 22 中医类费用 (中医治疗费用+中成药费+中草药费)
    SUM(CASE When  NVL(中医治疗费用, 0) > 0 Or  NVL(中成药费, 0) > 0 Or NVL(中草药费, 0) > 0 THEN 1 ELSE 0 End) AS 中医类人次,
    SUM( NVL(中医治疗费用, 0)+NVL(中成药费, 0)+ NVL(中草药费, 0)) AS 中医类费用,

    -- 24 物理治疗类费用
    Null AS 物理治疗类费用,
    -- 25 物理治疗类人次 (有物理治疗类费用>0则计1)
    Null AS 物理治疗类人次,
    -- 26 康复类治疗费用 (因缺乏明确字段，暂用0)
   null AS 康复类治疗费用,
    -- 27 康复类治疗人次
    Null AS 康复类治疗人次,
    -- 29 中成药及中药人次 (有以上任一费用>0则计1)
    SUM(CASE When   NVL(中成药费, 0) > 0 Or NVL(中草药费, 0) > 0  THEN 1 ELSE 0 End) AS 中成药及中药人次,
    -- 28 中成药及中药金额 (中成药+医疗机构中药制剂+中草药)
    SUM(NVL(中成药费, 0)+ NVL(中草药费, 0)) AS 中成药及中药金额

FROM (
Select A1.出院时间,A1.病区,A1.入院科室名称,A1.出院科室名称,A1.住院医师,A1.住院流水号,A1.入院时间,A1.住院次数,A1.实际住院天数,
            A1.合同单位,A1.病案状态,A1.姓名,A1.性别,A1.年龄大于一周岁年,A1.年龄小于一周岁月龄,A1.年龄小于一周岁天龄,A1.年龄,A1.国籍名称,
            A1.民族名称,A1.现住址省名称,A1.现住址市名称,A1.现住址县名称,A1.现住址其他部分,A1.现住址电话,A1.入院途径,A1.治疗类别,
            A1.入院时情况,A1.确诊日期,A1.入院病房号,A1.转科科室1名称,A1.转科日期1,A1.出院病房号,A1.实施临床路径,A1.临床路径类别,A1.科主任,
            A1.主任医师,A1.主治医师,A1.责任护士,A1.病案质量最终,A1.质控医师,A1.质控护士,A1.质控日期,A1.离院方式,A1.拟接收机构,
            A1.再住院计划,A1.再住院计划目的,A1.临床路径标志,Case When A5.路径执行记录id Is Not Null Then 1 Else A1.符合临床路径 End As 符合临床路径,
      A6.西医出院诊断编码1,A6.西医出院诊断名称1,A6.西医出院诊断编码2,
            A6.西医出院诊断名称2,A6.西医出院诊断编码3,A6.西医出院诊断名称3,A6.西医出院诊断编码4,A6.西医出院诊断名称4,A6.中医出院诊断编码1,
            A6.中医出院诊断名称1,A6.中医出院诊断编码2,A6.中医出院诊断名称2,A6.中医出院证候编码1,中医出院证候名称1,A5.路径执行记录id,
            A5.模版id,A5.入径类型,A5.路径状态,nvl(a5.路径状态归类,'未进入') As 路径状态归类,A5.操作员,A5.操作时间,A5.有效标志,A5.入径诊断编码,A5.入径诊断名称,A5.主路径标志,
            A5.路径名称,A5.实际入径天数,A5.出径结论,A5.出径时间,A5.父模版id,A5.症候id,A5.症候名称,
            A2.西医入院诊断编码1,A2.西医入院诊断名称1,A2.西医出院诊断入院病情1,A2.西医出院诊断代码1,A2.西医出院诊断名称1 As 西医出院诊断名称1_首页,
            A2.西医出院诊断代码后1,A2.西医出院诊断名称后1,A2.出院时转归代码,A2.中医门诊诊断代码1,A2.中医门诊诊断名称1 As 中医门诊诊断名称1_首页,A2.中医出院诊断代码1,
            A2.中医出院诊断名称1 As 中医出院诊断名称1_首页,A2.中医出院诊断入院病情代码1,A2.主病入院病情,A2.中医门诊证候编码,A2.中医门诊证候名称,A2.中医治则编码,
            A2.中医治则名称,A2.中医治法编码1,A2.中医治法名称1,A2.中医治法编码2,A2.中医治法名称2,A2.病理诊断编码1,A2.病理诊断名称1,A2.病理号,
            A2.病理结果描述编号,A2.临床与病理诊断,A3.费用,A3.人次,A3.西药人次,A3.西药费,A3.抗菌药物人次,A3.抗菌药物费用,A3.中成药人次,
            A3.中成药费,A3.医疗机构中药制剂人次,A3.医疗机构中药制剂费,A3.中草药人次,A3.中草药费,A3.散装中药人次,A3.散装中药,A3.配方颗粒人次,
            A3.配方颗粒,A3.中医诊断人次,A3.中医诊断费,A3.中医治疗人次,A3.中医治疗费用,A3.中医外治人次,A3.中医外治费,A3.中医骨伤人次,
            A3.中医骨伤费,A3.中医针刺灸法人次,A3.中医针刺灸法费,A3.中医推拿人次,A3.中医推拿治疗费,A3.中医肛肠人次,A3.中医肛肠费,
            A3.中医特殊治疗人次,A3.中医特殊治疗费,A3.中药特殊调配加工费用人次,A3.中药特殊调配加工费用,A3.治疗类费用,A3.中医类治疗费,
            A3.中医类治疗费占比,A3.以中医为主人次
    From (Select a.Out_Time As 出院时间, A1.Nurse_Station_Name As 病区, E1.Dept_Name As 入院科室名称, g.Dept_Name As 出院科室名称, Nvl(J4.Name, '-') As 住院医师, a.Inpatient_Id As 住院流水号,
             a.In_Time As 入院时间, a.In_Times As 住院次数, a.In_Days As 实际住院天数, c.Pact_Name As 合同单位,
             Decode(a.Record_Status, 1, '未提交', 2, '已提交', 3, '整理', 4, '打回', 5, '编码', 6, '归档', 7, '解封') As 病案状态, a.Name As 姓名, Decode(a.Gender, 1, '男', 2, '女') As 性别,
             a.Age As 年龄大于一周岁年, a.Month_Age As 年龄小于一周岁月龄, a.Day_Age As 年龄小于一周岁天龄, Round((a.In_Time - a.Birthday) / 365, 2) 年龄, a.Country_Name As 国籍名称,
             a.Nation_Name As 民族名称, a.Present_Province_Name As 现住址省名称, a.Present_City_Name As 现住址市名称, a.Present_County_Name As 现住址县名称, a.Present_Other As 现住址其他部分,
             a.Present_Tel As 现住址电话, Decode(a.In_Type, 1, '急诊', 2, '门诊', 3, '其他医疗机构转入', 9, '其他') As 入院途径,
             Decode(a.Cure_Type, 1, '中医', '1.1', '中医', '1.2', '民族医', 2, '中西医', 3, '西医') As 治疗类别, B2.Element_Name As 入院时情况, /*CV5501.12*/ a.Confirmeddate As 确诊日期,
             a.In_Dept_Roomnumber As 入院病房号, F1.Dept_Name As 转科科室1名称, a.Transfer_Date As 转科日期1, a.Out_Dept_Roomnumber As 出院病房号, a.Clinical_Path As 实施临床路径,
             Decode(a.Clinical_Path, '1', '中医', '2', '西医', '3', '否') As 临床路径类别, Nvl(J1.Name, '-') As 科主任, Nvl(J2.Name, '-') As 主任医师, Nvl(J3.Name, '-') As 主治医师,
             Nvl(J5.Name, '-') As 责任护士, Decode(a.Record_Quality2, '1', '甲', '2', '乙', '3', '丙', '-') 病案质量最终, Nvl(J9.Name, '-') As 质控医师, Nvl(J10.Name, '-') As 质控护士, a.Qc_Date As 质控日期,
             Decode(a.Out_Type, '1', '医嘱离院', '2', '医嘱转院', '3', '医嘱转社区卫生服务机构乡镇卫生院', '4', '非医嘱离院', '5', '死亡', '9', '其他') As 离院方式, a.Receiving_Hos_Name As 拟接收机构,
             Decode(a.In_Plan_Flag, '1', '无', '2', '有', '-') As 再住院计划, a.In_Plan_Reason As 再住院计划目的,
       decode(nvl(a1.EXT5,'0'),'0','不符合临床路径','1','符合不入径','2','已入径','3','已出径') AS 临床路径标志,decode(nvl(a1.EXT5,'0'),'0',0,'1',1,'2',1,'3',1) 符合临床路径
    From Mrs_Base a, f_Ip_Inmaininfo A1, c_Dictionary B1 /*医疗付费方式*/, c_Dictionary B2 /*入院时情况*/, c_Dictionary B3 /*血型*/, c_Dictionary B4 /*rh*/, c_Pactunit c, c_Dept E1, c_Dept F1, c_Dept F2,
         c_Dept F3, c_Dept g, c_Staff J1, c_Staff J2, c_Staff J3, c_Staff J4, c_Staff J5, c_Staff J6, c_Staff J7, c_Staff J8, c_Staff J9, c_Staff J10, c_Staff J11, c_Staff J12, c_Staff J13, c_Staff J14
    Where a.Inpatient_Id = A1.Inpatient_Id And a.Medical_Payment_Type = B1.Element_Value(+) And a.Insituation = B2.Element_Value(+) And a.Blood_Type = B3.Element_Value(+) And a.Rh = B4.Element_Value(+) --
            And a.Pact_Id = c.Id(+) And a.In_Dept_Id = E1.Id(+) And a.Transfer_Dept_Id = F1.Id(+) And a.Transfer_Dept_Id2 = F2.Id(+) And a.Transfer_Dept_Id3 = F3.Id(+) --
            And a.Out_Dept_Id = g.Id(+) And a.Dept_Director_Code = J1.Id(+) And a.Professional_Doc_Id = J2.Id(+) And a.Attending_Doc_Id = J3.Id(+) And a.Inhos_Doc_Id = J4.Id(+) --
            And a.Duty_Nur_Id = J5.Id(+) And a.Refresher_Doc_Id = J6.Id(+) And a.Intern_Doc_Id = J7.Id(+) And a.Coding_Empl_Code = J8.Id(+) And a.Qc_Doc_Id = J9.Id(+) And a.Qc_Nur_Id = J10.Id(+) --
            And a.Submit_Id = J11.Id(+) And a.Archive_Id = J12.Id(+) And a.Return_Id = J13.Id(+) And a.Oper_Id = J14.Id(+) --
             And B1.Type_Code(+) = 'CV07.10.005' And B2.Type_Code(+) = 'CV5501.12' And B3.Type_Code(+) = 'CV04.50.005' And
            B4.Type_Code(+) = 'CV04.50.020' --
            And a.Hos_Id = '0102' And a.Record_Status Not In ('1') --And a.patient_no ='00411312'
            And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss')) a1,
    (
    --a2:首页诊断
    --包含西医门诊诊断、西医入院诊断,西医出院诊断1、、损伤中毒、病理诊断中医门诊诊断、中医出院诊断、中医门诊证候、中医治则、中医治法
    Select a.Inpatient_Id As 住院流水号, a.Indiagnosis_Code As 西医入院诊断编码1, a.Indiagnosis_Name As 西医入院诊断名称1,
             Decode(a.Main_Diag_Condition, '1', '有', '2', '临床未确定', '3', '情况不明', '4', '无') 西医出院诊断入院病情1, a.Main_Diag_Code As 西医出院诊断代码1, a.Main_Diag_Name As 西医出院诊断名称1,
             a.Main_Diag_Code2 As 西医出院诊断代码后1, a.Main_Diag_Name2 As 西医出院诊断名称后1,
             Decode(a.Outcome_State_Code, '治愈', '1', '好转', '2', '未愈 ', '3', '死亡', '4', '其他', '9') As 出院时转归代码, a.Cm_Clinic_Diag_Code As 中医门诊诊断代码1,
             a.Cm_Clinic_Diag_Name As 中医门诊诊断名称1, a.Main_Disease_Code As 中医出院诊断代码1, a.Main_Disease_Name As 中医出院诊断名称1, a.Main_Disease_Condition As 中医出院诊断入院病情代码1,
             Decode(a.Main_Disease_Condition, '1', '有', '2', '临床未确定', '3', '情况不明', '4', '无') As 主病入院病情, a.Tcmcliniczhcode As 中医门诊证候编码, a.Tcmcliniczh As 中医门诊证候名称,
             a.Zyzzbm As 中医治则编码, a.Zyzz As 中医治则名称, a.Zyzfbm As 中医治法编码1, a.Zyzf As 中医治法名称1, a.Zyzfbm2 As 中医治法编码2, a.Zyzf2 As 中医治法名称2,
             a.Pathology_Diag_Code As 病理诊断编码1, a.Pathology_Diag_Name As 病理诊断名称1, a.Pathology_Number As 病理号, a.Pathologydescribe_Code As 病理结果描述编号,
             Decode(a.Pathologydigsituation, '0', '未做', '1', '符合', '2', '不符合', '3', '不肯定') As 临床与病理诊断
    From Mrs_Base a
    Where a.Hos_Id = '0102' And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss')
    ) a2,
    (
    Select 住院流水号, Sum(金额) As 费用, 1 As 人次,
             --药品
             Decode(Sum(Decode(病案费目, '西药费', 金额, '抗菌药物费用', 金额, 0)), 0, 0, 1) As 西药人次,
             Sum(Decode(病案费目, '西药费', 金额, '抗菌药物费用', 金额, 0)) As 西药费,
             Decode(Sum(Decode(病案费目, '抗菌药物费用', 金额, 0)), 0, 0, 1) As 抗菌药物人次, Sum(Decode(病案费目, '抗菌药物费用', 金额, 0)) As 抗菌药物费用,
             Decode(Sum(Decode(病案费目, '中成药费', 金额, '医疗机构中药制剂费', 金额, 0)), 0, 0, 1) As 中成药人次,
             Sum(Decode(病案费目, '中成药费', 金额, '医疗机构中药制剂费', 金额, 0)) As 中成药费,
             Decode(Sum(Decode(病案费目, '医疗机构中药制剂', 金额, 0)), 0, 0, 1) As 医疗机构中药制剂人次,
             Sum(Decode(病案费目, '医疗机构中药制剂', 金额, 0)) As 医疗机构中药制剂费,
             Decode(Sum(Decode(病案费目, '中草药费', 金额, 0)), 0, 0, 1) As 中草药人次, Sum(Decode(病案费目, '中草药费', 金额, 0)) As 中草药费,
             Decode(Sum(Decode(Nvl(配方颗粒, '0') || 病案费目, '0中草药费', 金额, 0)), 0, 0, 1) As 散装中药人次,
             Sum(Decode(Nvl(配方颗粒, '0') || 病案费目, '0中草药费', 金额, 0)) As 散装中药,
             Decode(Sum(Decode(Nvl(配方颗粒, '0') || 病案费目, '1中草药费', 金额, 0)), 0, 0, 1) As 配方颗粒人次,
             Sum(Decode(Nvl(配方颗粒, '0') || 病案费目, '1中草药费', 金额, 0)) As 配方颗粒,
             -- 中医类
             Decode(Sum(Decode(病案费目, '中医诊断费', 金额, 0)), 0, 0, 1) As 中医诊断人次, Sum(Decode(病案费目, '中医诊断费', 金额, 0)) As 中医诊断费,
             -- 中医治疗41-47
             Decode((Sum(Decode(病案费目, '中医外治费', 金额, 0)) + Sum(Decode(病案费目, '中医骨伤费', 金额, 0)) +
                             Sum(Decode(病案费目, '针刺灸法费', 金额, 0)) + Sum(Decode(病案费目, '中医推拿治疗费', 金额, 0)) +
                             Sum(Decode(病案费目, '中医肛肠治疗费', 金额, 0)) + Sum(Decode(病案费目, '中医特殊治疗费', 金额, 0))), 0, 0, 1) As 中医治疗人次,
             (Sum(Decode(病案费目, '中医外治费', 金额, 0)) + Sum(Decode(病案费目, '中医骨伤费', 金额, 0)) + Sum(Decode(病案费目, '针刺灸法费', 金额, 0)) +
                Sum(Decode(病案费目, '中医推拿治疗费', 金额, 0)) + Sum(Decode(病案费目, '中医肛肠治疗费', 金额, 0)) +
                Sum(Decode(病案费目, '中医特殊治疗费', 金额, 0))) As 中医治疗费用,
             Decode(Sum(Decode(病案费目, '中医外治费', 金额, 0)), 0, 0, 1) As 中医外治人次, Sum(Decode(病案费目, '中医外治费', 金额, 0)) As 中医外治费,
             Decode(Sum(Decode(病案费目, '中医骨伤费', 金额, 0)), 0, 0, 1) As 中医骨伤人次, Sum(Decode(病案费目, '中医骨伤费', 金额, 0)) As 中医骨伤费,
             Decode(Sum(Decode(病案费目, '针刺灸法费', 金额, 0)), 0, 0, 1) As 中医针刺灸法人次,
             Sum(Decode(病案费目, '针刺灸法费', 金额, 0)) As 中医针刺灸法费,
             Decode(Sum(Decode(病案费目, '中医推拿治疗费', 金额, 0)), 0, 0, 1) As 中医推拿人次,
             Sum(Decode(病案费目, '中医推拿治疗费', 金额, 0)) As 中医推拿治疗费,
             Decode(Sum(Decode(病案费目, '中医肛肠治疗费', 金额, 0)), 0, 0, 1) As 中医肛肠人次,
             Sum(Decode(病案费目, '中医肛肠治疗费', 金额, 0)) As 中医肛肠费,
             Decode(Sum(Decode(病案费目, '中医特殊治疗费', 金额, 0)), 0, 0, 1) As 中医特殊治疗人次,
             Sum(Decode(病案费目, '中医特殊治疗费', 金额, 0)) As 中医特殊治疗费,
             Decode(Sum(Decode(病案费目, '中药特殊调配加工费用', 金额, 0)), 0, 0, 1) As 中药特殊调配加工费用人次,
             Sum(Decode(病案费目, '中药特殊调配加工费用', 金额, 0)) As 中药特殊调配加工费用,
             -- 新增列：计算治疗费总和
             Sum(Decode(治疗费, 1, 金额, 0)) As 治疗类费用, Sum(Decode(中医治疗费, 1, 金额, 0)) As 中医类治疗费,
             -- 新增列：中医治疗费占比
             Round(Decode(Sum(Decode(治疗费, 1, 金额, 0)), 0, 0, Sum(Decode(中医治疗费, 1, 金额, 0)) / Sum(Decode(治疗费, 1, 金额, 0))), 4) As 中医类治疗费占比,
             -- 新增列：中医治疗人次
             Case
                 When Sum(Decode(治疗费, 1, 金额, 0)) = 0 Then
                    0
                 When Sum(Decode(中医治疗费, 1, 金额, 0)) / Sum(Decode(治疗费, 1, 金额, 0)) >= 0.6 Then
                    1
                 Else
                    0
             End As 以中医为主人次
    From (Select b.Inpatient_Id As 住院流水号, b.Drug_Id As 收费编码, b.Drug_Id As 项目id, b.Drug_Name As 项目名称, b.Term_Id As 组套id,
                         b.Term_Name As 组套名称, b.Specs As 规格, b.Term_Type As 药品类型, e.Element_Value As 病案编码, e.Element_Name As 病案费目,
                         b.Pack_Qty As 包装数, b.Qty As 数量, b.Days As 付数, b.Tot_Cost As 金额, b.Self_Cost As 自费金额, Nvl(b.Payproportion, 0) As 自费比例,
                         b.Pay_Cost As 自付金额, b.Pub_Cost As 公费金额, b.Eco_Cost As 优惠金额, b.Out_List_Code As 出库单流水号, b.Serial_Code As 序号,
                         b.Balance_State As 结算状态, F1.Dept_Name As 入院科室, F2.Dept_Name As 病区, F3.Dept_Name As 开单科室, F4.Dept_Name As 执行科室,
                         F5.Dept_Name As 发药科室, Decode(b.Term_Type, 'PCC', Decode(F5.Dept_Name, '配方颗粒药房', '1', '医共体中心免煎药房', '1')) As 配方颗粒,
                         Case
                             When e.Element_Name In
                                         ('非手术治疗项目费', '临床物理治疗费', '麻醉费', '手术费', '手术治疗费', '中医外治费', '中医骨伤费', '针刺灸法费', '中医推拿治疗费',
                                            '中医肛肠治疗费', '中医特殊治疗费', '中医其他费用', '西药费', '抗菌药物费用', '中成药费', '医疗机构中药制剂费', '中草药费', '血费',
                                            '白蛋白类制品费', '球蛋白类制品费', '凝血因子类制品费', '细胞因子类制品费', '治疗用一次性医用材料费', '手术用一次性医用材料费') Then
                                 1
                             Else
                                 0
                         End As 治疗费,
                         Case
                             When e.Element_Name In ('中医外治费', '中医骨伤费', '针刺灸法费', '中医推拿治疗费', '中医肛肠治疗费', '中医特殊治疗费', '中医其他费用',
                                            '中成药费', '医疗机构中药制剂费', '中草药费') Then
                                 1
                             Else
                                 0
                         End As 中医治疗费
             From Mrs_Base a, f_Ip_Druglist b, c_Drug_Detail c, c_Drug_Sort d, c_Dictionary e, c_Dept F1, c_Dept F2, c_Dept F3, c_Dept F4, c_Dept F5
             Where a.Inpatient_Id = b.Inpatient_Id And a.Hos_Id = b.Hos_Id And b.Drug_Id = c.Id(+) And c.Drug_Sort_Id = d.Id(+) And
                         d.Mr_Expense_Id = e.Element_Value(+) And e.Type_Code(+) = 'HSP_MR_EXPENSE' And b.Inhos_Dept_Id = F1.Id(+) And
                         b.Nurse_Station_Id = F2.Id(+) And b.Recipe_Dept_Id = F3.Id(+) And b.Execute_Dept_Id = F4.Id(+) And b.Drug_Dept_Id = F5.Id(+) And
                         a.Hos_Id = '0102' And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss') /*And b.Inpatient_Id In ('00066883_0102001_02')*/
             Union All
             Select b.Inpatient_Id, c.National_Code As 收费编码, b.Item_Id As 项目id, b.Term_Name As 项目名称, b.Term_Id As 组套id, b.Term_Name As 组套名称,
                        Null As 规格, c.Term_Type As 类型, e.Element_Value As 病案编码, e.Element_Name As 病案名称, Null As 包装数, b.Qty As 数量, Null As 付数,
                        b.Tot_Cost As 费用金额, b.Self_Cost As 自费金额, Nvl(b.Payproportion, 0) As 自费比例, b.Pay_Cost As 自付金额, b.Pub_Cost As 公费金额,
                        b.Eco_Cost As 优惠金额, Null As 出库单流水号, Null As 序号, b.Balance_State As 结算状态, F1.Dept_Name As 入院科室, F2.Dept_Name As 病区,
                        F3.Dept_Name As 开单科室, F4.Dept_Name As 执行科室, F5.Dept_Name As 发药科室, '0' As 配方颗粒,
                        Case
                             When e.Element_Name In
                                         ('非手术治疗项目费', '临床物理治疗费', '麻醉费', '手术费', '手术治疗费', '中医外治费', '中医骨伤费', '针刺灸法费', '中医推拿治疗费',
                                            '中医肛肠治疗费', '中医特殊治疗费', '中医其他费用', '西药费', '抗菌药物费用', '中成药费', '医疗机构中药制剂费', '中草药费', '血费',
                                            '白蛋白类制品费', '球蛋白类制品费', '凝血因子类制品费', '细胞因子类制品费', '治疗用一次性医用材料费', '手术用一次性医用材料费') Then
                                 1
                             Else
                                 0
                         End As 治疗费,
                         Case
                             When e.Element_Name In ('中医外治费', '中医骨伤费', '针刺灸法费', '中医推拿治疗费', '中医肛肠治疗费', '中医特殊治疗费', '中医其他费用',
                                            '中成药费', '医疗机构中药制剂费', '中草药费') Then
                                 1
                             Else
                                 0
                         End As 中医治疗费
             From Mrs_Base a, f_Ip_Itemlist b, c_Chargeitem c, c_Dictionary e, c_Dept F1, c_Dept F2, c_Dept F3, c_Dept F4, c_Dept F5
             Where a.Inpatient_Id = b.Inpatient_Id And a.Hos_Id = b.Hos_Id And b.Item_Id = c.Id(+) And c.Mr_Expense_Id = e.Element_Value(+) And
                         a.Hos_Id = '0102' And e.Type_Code(+) = 'HSP_MR_EXPENSE' And b.Inhos_Dept_Id = F1.Id(+) And b.Nur_Station_Id = F2.Id(+) And
                         b.Recipe_Dept_Id = F3.Id(+) And b.Execute_Dept_Id = F4.Id(+) And b.Stock_Dept_Id = F5.Id(+) And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss')
             )
    Group By 住院流水号
    )a3,
    (
    --取每个病人的最后执行的有效临床路径
    Select b.Inpatient_No As 住院流水号, Max(b.Id) As 路径执行记录id
    From Mrs_Base a, Cp_Main b
    Where a.Inpatient_Id = b.Inpatient_No And a.Hos_Id = '0102' And b.Cpmainflag = 1 And b.Valid_Flag = 1
    And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And	to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss')
    Group By b.Inpatient_No
    ) a4,
    (--临床路径执行记录表
    Select b.Id As 路径执行记录id, b.Cp_Id As 模版id, b.Inpatient_No As 住院流水号,
             Decode(b.Entrance_Type, '1', '正常入径', '2', '中途入径', b.Entrance_Type) As 入径类型,
             Decode(b.Cp_State, '1', '入径', '2', '执行中', '3', '正常出径', '4', '中途治愈出径', '5', '中途强制出径', '6', '中途好转出径', '7',
                             '中途变异出径', b.Cp_State) As 路径状态,Case WHEN B.CP_STATE IN ('3','4','6') THEN '完成' WHEN B.CP_STATE IN ('5','7') THEN '退出' ELSE '正在执行' END As 路径状态归类,
                b.Oper_Id As 操作员, b.Oper_Date As 操作时间,
             Decode(b.Valid_Flag, '0', '无效', '1', '有效', b.Valid_Flag) As 有效标志, b.Cp_Diagnosecode As 入径诊断编码, b.Cp_Diagnosename As 入径诊断名称,
             Decode(b.Cpmainflag, '0', '否', '1', '是', b.Cpmainflag) As 主路径标志, b.Cp_Name As 路径名称, b.Realindays As 实际入径天数,
             b.Assessinfo As 出径结论, b.Outcp_Date As 出径时间, b.Parent_Tpl_Id As 父模版id, b.Syndrome_Id As 症候id, b.Syndrome_Name As 症候名称,
             b.Hos_Id As 医院id, b.Branch_Hos_Id As 院区id
    From Mrs_Base a, Cp_Main b
    Where a.Inpatient_Id = b.Inpatient_No And a.Hos_Id = '0102' And b.Cpmainflag = 1 And b.Valid_Flag = 1 And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss')
    ) a5,
    (
    Select 住院流水号,
            max(decode(诊断分类,'西医出院诊断1',decode(序号,1,诊断编码,Null),null)） As 西医出院诊断编码1,
            max(decode(诊断分类,'西医出院诊断1',decode(序号,1,诊断名称,Null),null)） As 西医出院诊断名称1,
            max(decode(诊断分类,'西医出院诊断',decode(序号+1,2,诊断编码,Null),null)） As 西医出院诊断编码2,
            max(decode(诊断分类,'西医出院诊断',decode(序号+1,2,诊断名称,Null),null)） As 西医出院诊断名称2,
            max(decode(诊断分类,'西医出院诊断',decode(序号+1,3,诊断编码,Null),null)） As 西医出院诊断编码3,
            max(decode(诊断分类,'西医出院诊断',decode(序号+1,3,诊断名称,Null),null)） As 西医出院诊断名称3,
            max(decode(诊断分类,'西医出院诊断',decode(序号+1,4,诊断编码,Null),null)） As 西医出院诊断编码4,
            max(decode(诊断分类,'西医出院诊断',decode(序号+1,4,诊断名称,Null),null)） As 西医出院诊断名称4,
            max(decode(诊断分类,'中医出院诊断1',decode(序号,1,诊断编码,Null),null)） As 中医出院诊断编码1,
            max(decode(诊断分类,'中医出院诊断1',decode(序号,1,诊断名称,Null),null)） As 中医出院诊断名称1,
            max(decode(诊断分类,'中医出院诊断',decode(序号+1,2,诊断编码,Null),null)） As 中医出院诊断编码2,
            max(decode(诊断分类,'中医出院诊断',decode(序号+1,2,诊断名称,Null),null)） As 中医出院诊断名称2,
            max(decode(诊断分类,'中医出院证候1',decode(序号,1,诊断编码,Null),null)） As 中医出院证候编码1,
            max(decode(诊断分类,'中医出院证候1',decode(序号,1,诊断名称,Null),null)） As 中医出院证候名称1
          from(Select '诊断记录表' 来源, b.Inpatient_Id As 住院流水号, To_Number(b.Diag_Kind) As 诊断类型代码,
               Decode(b.Diag_Kind, '1', '西医出院诊断1', '2', '西医出院诊断', '3', '门诊诊断', '4', '损伤中毒诊断', 5, '病理诊断', '6', '中医出院诊断', '7',
                               '中医出院证候', '8', '门诊中医诊断', '9', '中医出院诊断1', '10', '中医出院证候1') As 诊断分类,
               Decode(b.Diag_Kind, '1', '主要诊断', '2', '其他诊断', '3', '门诊诊断', '4', '损伤中毒诊断', 5, '病理诊断', '6', '主病', '7', '主证', '8',
                               '门诊中医诊断', '9', '主要主病', '10', '主要主证') As 诊断类型,
               Row_Number() Over(Partition By b.Inpatient_Id, b.Diag_Kind Order By b.Seq_Id) As 序号, b.Seq_Id As 顺序号, b.Diag_Code As 诊断编码,
               b.Diag_Name As 诊断名称, b.Diag_Code2 As 诊断编码编码后, b.Diag_Name2 As 诊断名称编码后,
               Decode(b.In_Illness, '1', '有', '2', '临床未确定', '3', '情况不明', '4', '无') 入院病情,
               Decode(b.Outcome_State, '1', '治愈', '2', '好转', '3', '未愈', '4', '死亡', '9', '其他') 出院情况名称,
               Decode(b.Suspected_Flag, '1', '是', '0', '否') 是否疑似诊断,
               Decode(b.In_Illness_Doc, '1', '有', '2', '临床未确定', '3', '情况不明', '4', '无') 入院病情名称_医生,
               Decode(b.Outcome_State_Doc, '1', '治愈', '2', '好转', '3', '未愈', '4', '死亡', '9', '其他') 出院情况_医生
          From Mrs_Base a, Mrs_Base_Diagnose b
          Where a.Inpatient_Id = b.Inpatient_Id And a.Hos_Id = '0102' And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss'))
          Group By 住院流水号
    ) a6
    Where a1.住院流水号=a2.住院流水号(+) And a1.住院流水号=a3.住院流水号(+) And a1.住院流水号=a4.住院流水号(+)
    And a4.路径执行记录id=a5.路径执行记录id(+) And a1.住院流水号=a6.住院流水号(+)
) -- 结束内部查询
GROUP By   出院科室名称
Union All
Select 3 As 序号,
   '总计' 出院科室名称,null As 住院医师,COUNT(*) AS 出院人次,sum(实际住院天数) AS 住院天数和, ROUND(AVG(实际住院天数), 2) AS 平均住院天数,
    SUM(NVL(费用, 0)) AS 总费用,ROUND(AVG(费用), 2) AS 平均费用,
    SUM(CASE WHEN NVL(西药费, 0) > 0 OR NVL(中成药费, 0) > 0 OR NVL(医疗机构中药制剂费, 0) > 0 OR NVL(中草药费, 0) > 0 THEN 1 ELSE 0 END) AS 使用药品人次,
    SUM(NVL(西药费, 0) + NVL(中成药费, 0)  + NVL(中草药费, 0)) AS 药品金额,
    SUM(NVL(西药人次, 0)) AS 西药人次,SUM(NVL(西药费, 0)) AS 西药金额,
    SUM(NVL(抗菌药物人次, 0)) AS 抗菌药物人次,SUM(NVL(抗菌药物费用, 0)) AS 抗菌药物费用,
    SUM(NVL(中成药人次, 0)) AS 中成药人次,SUM(NVL(中成药费, 0)) AS 中成药金额,
    SUM(NVL(医疗机构中药制剂人次, 0)) AS 制剂人次,SUM(NVL(医疗机构中药制剂费, 0)) AS 中药制剂,
    SUM(NVL(中草药人次, 0)) AS 中草药人次,SUM(NVL(中草药费, 0)) AS 中草药金额,
    SUM(NVL(配方颗粒人次, 0)) AS 免煎剂人次,SUM(NVL(配方颗粒, 0)) AS 免煎剂,
    SUM(NVL(散装中药人次, 0)) AS 散装中药人次,SUM(NVL(散装中药, 0)) AS 散装中药,
    SUM(NVL(中医治疗人次, 0)) AS 中医治疗人次,SUM(NVL(中医治疗费用, 0)) AS 中医治疗费,
    SUM(NVL(治疗类费用, 0)) AS 治疗类费用,SUM(NVL(中医类治疗费, 0)) AS 中医类治疗费,SUM(NVL(以中医为主人次, 0)) AS 以中医为主人次,
    -- 22 中医类费用 (中医治疗费用+中成药费+中草药费)
    SUM(CASE When  NVL(中医治疗费用, 0) > 0 Or  NVL(中成药费, 0) > 0 Or NVL(中草药费, 0) > 0 THEN 1 ELSE 0 End) AS 中医类人次,
    SUM( NVL(中医治疗费用, 0)+NVL(中成药费, 0)+ NVL(中草药费, 0)) AS 中医类费用,

    -- 24 物理治疗类费用
    Null AS 物理治疗类费用,
    -- 25 物理治疗类人次 (有物理治疗类费用>0则计1)
    Null AS 物理治疗类人次,
    -- 26 康复类治疗费用 (因缺乏明确字段，暂用0)
   null AS 康复类治疗费用,
    -- 27 康复类治疗人次
    Null AS 康复类治疗人次,
    -- 29 中成药及中药人次 (有以上任一费用>0则计1)
    SUM(CASE When   NVL(中成药费, 0) > 0 Or NVL(中草药费, 0) > 0  THEN 1 ELSE 0 End) AS 中成药及中药人次,
    -- 28 中成药及中药金额 (中成药+医疗机构中药制剂+中草药)
    SUM(NVL(中成药费, 0)+ NVL(中草药费, 0)) AS 中成药及中药金额

FROM (
Select A1.出院时间,A1.病区,A1.入院科室名称,A1.出院科室名称,A1.住院医师,A1.住院流水号,A1.入院时间,A1.住院次数,A1.实际住院天数,
            A1.合同单位,A1.病案状态,A1.姓名,A1.性别,A1.年龄大于一周岁年,A1.年龄小于一周岁月龄,A1.年龄小于一周岁天龄,A1.年龄,A1.国籍名称,
            A1.民族名称,A1.现住址省名称,A1.现住址市名称,A1.现住址县名称,A1.现住址其他部分,A1.现住址电话,A1.入院途径,A1.治疗类别,
            A1.入院时情况,A1.确诊日期,A1.入院病房号,A1.转科科室1名称,A1.转科日期1,A1.出院病房号,A1.实施临床路径,A1.临床路径类别,A1.科主任,
            A1.主任医师,A1.主治医师,A1.责任护士,A1.病案质量最终,A1.质控医师,A1.质控护士,A1.质控日期,A1.离院方式,A1.拟接收机构,
            A1.再住院计划,A1.再住院计划目的,A1.临床路径标志,Case When A5.路径执行记录id Is Not Null Then 1 Else A1.符合临床路径 End As 符合临床路径,
      A6.西医出院诊断编码1,A6.西医出院诊断名称1,A6.西医出院诊断编码2,
            A6.西医出院诊断名称2,A6.西医出院诊断编码3,A6.西医出院诊断名称3,A6.西医出院诊断编码4,A6.西医出院诊断名称4,A6.中医出院诊断编码1,
            A6.中医出院诊断名称1,A6.中医出院诊断编码2,A6.中医出院诊断名称2,A6.中医出院证候编码1,中医出院证候名称1,A5.路径执行记录id,
            A5.模版id,A5.入径类型,A5.路径状态,nvl(a5.路径状态归类,'未进入') As 路径状态归类,A5.操作员,A5.操作时间,A5.有效标志,A5.入径诊断编码,A5.入径诊断名称,A5.主路径标志,
            A5.路径名称,A5.实际入径天数,A5.出径结论,A5.出径时间,A5.父模版id,A5.症候id,A5.症候名称,
            A2.西医入院诊断编码1,A2.西医入院诊断名称1,A2.西医出院诊断入院病情1,A2.西医出院诊断代码1,A2.西医出院诊断名称1 As 西医出院诊断名称1_首页,
            A2.西医出院诊断代码后1,A2.西医出院诊断名称后1,A2.出院时转归代码,A2.中医门诊诊断代码1,A2.中医门诊诊断名称1 As 中医门诊诊断名称1_首页,A2.中医出院诊断代码1,
            A2.中医出院诊断名称1 As 中医出院诊断名称1_首页,A2.中医出院诊断入院病情代码1,A2.主病入院病情,A2.中医门诊证候编码,A2.中医门诊证候名称,A2.中医治则编码,
            A2.中医治则名称,A2.中医治法编码1,A2.中医治法名称1,A2.中医治法编码2,A2.中医治法名称2,A2.病理诊断编码1,A2.病理诊断名称1,A2.病理号,
            A2.病理结果描述编号,A2.临床与病理诊断,A3.费用,A3.人次,A3.西药人次,A3.西药费,A3.抗菌药物人次,A3.抗菌药物费用,A3.中成药人次,
            A3.中成药费,A3.医疗机构中药制剂人次,A3.医疗机构中药制剂费,A3.中草药人次,A3.中草药费,A3.散装中药人次,A3.散装中药,A3.配方颗粒人次,
            A3.配方颗粒,A3.中医诊断人次,A3.中医诊断费,A3.中医治疗人次,A3.中医治疗费用,A3.中医外治人次,A3.中医外治费,A3.中医骨伤人次,
            A3.中医骨伤费,A3.中医针刺灸法人次,A3.中医针刺灸法费,A3.中医推拿人次,A3.中医推拿治疗费,A3.中医肛肠人次,A3.中医肛肠费,
            A3.中医特殊治疗人次,A3.中医特殊治疗费,A3.中药特殊调配加工费用人次,A3.中药特殊调配加工费用,A3.治疗类费用,A3.中医类治疗费,
            A3.中医类治疗费占比,A3.以中医为主人次
    From (Select a.Out_Time As 出院时间, A1.Nurse_Station_Name As 病区, E1.Dept_Name As 入院科室名称, g.Dept_Name As 出院科室名称, Nvl(J4.Name, '-') As 住院医师, a.Inpatient_Id As 住院流水号,
             a.In_Time As 入院时间, a.In_Times As 住院次数, a.In_Days As 实际住院天数, c.Pact_Name As 合同单位,
             Decode(a.Record_Status, 1, '未提交', 2, '已提交', 3, '整理', 4, '打回', 5, '编码', 6, '归档', 7, '解封') As 病案状态, a.Name As 姓名, Decode(a.Gender, 1, '男', 2, '女') As 性别,
             a.Age As 年龄大于一周岁年, a.Month_Age As 年龄小于一周岁月龄, a.Day_Age As 年龄小于一周岁天龄, Round((a.In_Time - a.Birthday) / 365, 2) 年龄, a.Country_Name As 国籍名称,
             a.Nation_Name As 民族名称, a.Present_Province_Name As 现住址省名称, a.Present_City_Name As 现住址市名称, a.Present_County_Name As 现住址县名称, a.Present_Other As 现住址其他部分,
             a.Present_Tel As 现住址电话, Decode(a.In_Type, 1, '急诊', 2, '门诊', 3, '其他医疗机构转入', 9, '其他') As 入院途径,
             Decode(a.Cure_Type, 1, '中医', '1.1', '中医', '1.2', '民族医', 2, '中西医', 3, '西医') As 治疗类别, B2.Element_Name As 入院时情况, /*CV5501.12*/ a.Confirmeddate As 确诊日期,
             a.In_Dept_Roomnumber As 入院病房号, F1.Dept_Name As 转科科室1名称, a.Transfer_Date As 转科日期1, a.Out_Dept_Roomnumber As 出院病房号, a.Clinical_Path As 实施临床路径,
             Decode(a.Clinical_Path, '1', '中医', '2', '西医', '3', '否') As 临床路径类别, Nvl(J1.Name, '-') As 科主任, Nvl(J2.Name, '-') As 主任医师, Nvl(J3.Name, '-') As 主治医师,
             Nvl(J5.Name, '-') As 责任护士, Decode(a.Record_Quality2, '1', '甲', '2', '乙', '3', '丙', '-') 病案质量最终, Nvl(J9.Name, '-') As 质控医师, Nvl(J10.Name, '-') As 质控护士, a.Qc_Date As 质控日期,
             Decode(a.Out_Type, '1', '医嘱离院', '2', '医嘱转院', '3', '医嘱转社区卫生服务机构乡镇卫生院', '4', '非医嘱离院', '5', '死亡', '9', '其他') As 离院方式, a.Receiving_Hos_Name As 拟接收机构,
             Decode(a.In_Plan_Flag, '1', '无', '2', '有', '-') As 再住院计划, a.In_Plan_Reason As 再住院计划目的,
       decode(nvl(a1.EXT5,'0'),'0','不符合临床路径','1','符合不入径','2','已入径','3','已出径') AS 临床路径标志,decode(nvl(a1.EXT5,'0'),'0',0,'1',1,'2',1,'3',1) 符合临床路径
    From Mrs_Base a, f_Ip_Inmaininfo A1, c_Dictionary B1 /*医疗付费方式*/, c_Dictionary B2 /*入院时情况*/, c_Dictionary B3 /*血型*/, c_Dictionary B4 /*rh*/, c_Pactunit c, c_Dept E1, c_Dept F1, c_Dept F2,
         c_Dept F3, c_Dept g, c_Staff J1, c_Staff J2, c_Staff J3, c_Staff J4, c_Staff J5, c_Staff J6, c_Staff J7, c_Staff J8, c_Staff J9, c_Staff J10, c_Staff J11, c_Staff J12, c_Staff J13, c_Staff J14
    Where a.Inpatient_Id = A1.Inpatient_Id And a.Medical_Payment_Type = B1.Element_Value(+) And a.Insituation = B2.Element_Value(+) And a.Blood_Type = B3.Element_Value(+) And a.Rh = B4.Element_Value(+) --
            And a.Pact_Id = c.Id(+) And a.In_Dept_Id = E1.Id(+) And a.Transfer_Dept_Id = F1.Id(+) And a.Transfer_Dept_Id2 = F2.Id(+) And a.Transfer_Dept_Id3 = F3.Id(+) --
            And a.Out_Dept_Id = g.Id(+) And a.Dept_Director_Code = J1.Id(+) And a.Professional_Doc_Id = J2.Id(+) And a.Attending_Doc_Id = J3.Id(+) And a.Inhos_Doc_Id = J4.Id(+) --
            And a.Duty_Nur_Id = J5.Id(+) And a.Refresher_Doc_Id = J6.Id(+) And a.Intern_Doc_Id = J7.Id(+) And a.Coding_Empl_Code = J8.Id(+) And a.Qc_Doc_Id = J9.Id(+) And a.Qc_Nur_Id = J10.Id(+) --
            And a.Submit_Id = J11.Id(+) And a.Archive_Id = J12.Id(+) And a.Return_Id = J13.Id(+) And a.Oper_Id = J14.Id(+) --
             And B1.Type_Code(+) = 'CV07.10.005' And B2.Type_Code(+) = 'CV5501.12' And B3.Type_Code(+) = 'CV04.50.005' And
            B4.Type_Code(+) = 'CV04.50.020' --
            And a.Hos_Id = '0102' And a.Record_Status Not In ('1') --And a.patient_no ='00411312'
            And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss')) a1,
    (
    --a2:首页诊断
    --包含西医门诊诊断、西医入院诊断,西医出院诊断1、、损伤中毒、病理诊断中医门诊诊断、中医出院诊断、中医门诊证候、中医治则、中医治法
    Select a.Inpatient_Id As 住院流水号, a.Indiagnosis_Code As 西医入院诊断编码1, a.Indiagnosis_Name As 西医入院诊断名称1,
             Decode(a.Main_Diag_Condition, '1', '有', '2', '临床未确定', '3', '情况不明', '4', '无') 西医出院诊断入院病情1, a.Main_Diag_Code As 西医出院诊断代码1, a.Main_Diag_Name As 西医出院诊断名称1,
             a.Main_Diag_Code2 As 西医出院诊断代码后1, a.Main_Diag_Name2 As 西医出院诊断名称后1,
             Decode(a.Outcome_State_Code, '治愈', '1', '好转', '2', '未愈 ', '3', '死亡', '4', '其他', '9') As 出院时转归代码, a.Cm_Clinic_Diag_Code As 中医门诊诊断代码1,
             a.Cm_Clinic_Diag_Name As 中医门诊诊断名称1, a.Main_Disease_Code As 中医出院诊断代码1, a.Main_Disease_Name As 中医出院诊断名称1, a.Main_Disease_Condition As 中医出院诊断入院病情代码1,
             Decode(a.Main_Disease_Condition, '1', '有', '2', '临床未确定', '3', '情况不明', '4', '无') As 主病入院病情, a.Tcmcliniczhcode As 中医门诊证候编码, a.Tcmcliniczh As 中医门诊证候名称,
             a.Zyzzbm As 中医治则编码, a.Zyzz As 中医治则名称, a.Zyzfbm As 中医治法编码1, a.Zyzf As 中医治法名称1, a.Zyzfbm2 As 中医治法编码2, a.Zyzf2 As 中医治法名称2,
             a.Pathology_Diag_Code As 病理诊断编码1, a.Pathology_Diag_Name As 病理诊断名称1, a.Pathology_Number As 病理号, a.Pathologydescribe_Code As 病理结果描述编号,
             Decode(a.Pathologydigsituation, '0', '未做', '1', '符合', '2', '不符合', '3', '不肯定') As 临床与病理诊断
    From Mrs_Base a
    Where a.Hos_Id = '0102' And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss')
    ) a2,
    (
    Select 住院流水号, Sum(金额) As 费用, 1 As 人次,
             --药品
             Decode(Sum(Decode(病案费目, '西药费', 金额, '抗菌药物费用', 金额, 0)), 0, 0, 1) As 西药人次,
             Sum(Decode(病案费目, '西药费', 金额, '抗菌药物费用', 金额, 0)) As 西药费,
             Decode(Sum(Decode(病案费目, '抗菌药物费用', 金额, 0)), 0, 0, 1) As 抗菌药物人次, Sum(Decode(病案费目, '抗菌药物费用', 金额, 0)) As 抗菌药物费用,
             Decode(Sum(Decode(病案费目, '中成药费', 金额, '医疗机构中药制剂费', 金额, 0)), 0, 0, 1) As 中成药人次,
             Sum(Decode(病案费目, '中成药费', 金额, '医疗机构中药制剂费', 金额, 0)) As 中成药费,
             Decode(Sum(Decode(病案费目, '医疗机构中药制剂', 金额, 0)), 0, 0, 1) As 医疗机构中药制剂人次,
             Sum(Decode(病案费目, '医疗机构中药制剂', 金额, 0)) As 医疗机构中药制剂费,
             Decode(Sum(Decode(病案费目, '中草药费', 金额, 0)), 0, 0, 1) As 中草药人次, Sum(Decode(病案费目, '中草药费', 金额, 0)) As 中草药费,
             Decode(Sum(Decode(Nvl(配方颗粒, '0') || 病案费目, '0中草药费', 金额, 0)), 0, 0, 1) As 散装中药人次,
             Sum(Decode(Nvl(配方颗粒, '0') || 病案费目, '0中草药费', 金额, 0)) As 散装中药,
             Decode(Sum(Decode(Nvl(配方颗粒, '0') || 病案费目, '1中草药费', 金额, 0)), 0, 0, 1) As 配方颗粒人次,
             Sum(Decode(Nvl(配方颗粒, '0') || 病案费目, '1中草药费', 金额, 0)) As 配方颗粒,
             -- 中医类
             Decode(Sum(Decode(病案费目, '中医诊断费', 金额, 0)), 0, 0, 1) As 中医诊断人次, Sum(Decode(病案费目, '中医诊断费', 金额, 0)) As 中医诊断费,
             -- 中医治疗41-47
             Decode((Sum(Decode(病案费目, '中医外治费', 金额, 0)) + Sum(Decode(病案费目, '中医骨伤费', 金额, 0)) +
                             Sum(Decode(病案费目, '针刺灸法费', 金额, 0)) + Sum(Decode(病案费目, '中医推拿治疗费', 金额, 0)) +
                             Sum(Decode(病案费目, '中医肛肠治疗费', 金额, 0)) + Sum(Decode(病案费目, '中医特殊治疗费', 金额, 0))), 0, 0, 1) As 中医治疗人次,
             (Sum(Decode(病案费目, '中医外治费', 金额, 0)) + Sum(Decode(病案费目, '中医骨伤费', 金额, 0)) + Sum(Decode(病案费目, '针刺灸法费', 金额, 0)) +
                Sum(Decode(病案费目, '中医推拿治疗费', 金额, 0)) + Sum(Decode(病案费目, '中医肛肠治疗费', 金额, 0)) +
                Sum(Decode(病案费目, '中医特殊治疗费', 金额, 0))) As 中医治疗费用,
             Decode(Sum(Decode(病案费目, '中医外治费', 金额, 0)), 0, 0, 1) As 中医外治人次, Sum(Decode(病案费目, '中医外治费', 金额, 0)) As 中医外治费,
             Decode(Sum(Decode(病案费目, '中医骨伤费', 金额, 0)), 0, 0, 1) As 中医骨伤人次, Sum(Decode(病案费目, '中医骨伤费', 金额, 0)) As 中医骨伤费,
             Decode(Sum(Decode(病案费目, '针刺灸法费', 金额, 0)), 0, 0, 1) As 中医针刺灸法人次,
             Sum(Decode(病案费目, '针刺灸法费', 金额, 0)) As 中医针刺灸法费,
             Decode(Sum(Decode(病案费目, '中医推拿治疗费', 金额, 0)), 0, 0, 1) As 中医推拿人次,
             Sum(Decode(病案费目, '中医推拿治疗费', 金额, 0)) As 中医推拿治疗费,
             Decode(Sum(Decode(病案费目, '中医肛肠治疗费', 金额, 0)), 0, 0, 1) As 中医肛肠人次,
             Sum(Decode(病案费目, '中医肛肠治疗费', 金额, 0)) As 中医肛肠费,
             Decode(Sum(Decode(病案费目, '中医特殊治疗费', 金额, 0)), 0, 0, 1) As 中医特殊治疗人次,
             Sum(Decode(病案费目, '中医特殊治疗费', 金额, 0)) As 中医特殊治疗费,
             Decode(Sum(Decode(病案费目, '中药特殊调配加工费用', 金额, 0)), 0, 0, 1) As 中药特殊调配加工费用人次,
             Sum(Decode(病案费目, '中药特殊调配加工费用', 金额, 0)) As 中药特殊调配加工费用,
             -- 新增列：计算治疗费总和
             Sum(Decode(治疗费, 1, 金额, 0)) As 治疗类费用, Sum(Decode(中医治疗费, 1, 金额, 0)) As 中医类治疗费,
             -- 新增列：中医治疗费占比
             Round(Decode(Sum(Decode(治疗费, 1, 金额, 0)), 0, 0, Sum(Decode(中医治疗费, 1, 金额, 0)) / Sum(Decode(治疗费, 1, 金额, 0))), 4) As 中医类治疗费占比,
             -- 新增列：中医治疗人次
             Case
                 When Sum(Decode(治疗费, 1, 金额, 0)) = 0 Then
                    0
                 When Sum(Decode(中医治疗费, 1, 金额, 0)) / Sum(Decode(治疗费, 1, 金额, 0)) >= 0.6 Then
                    1
                 Else
                    0
             End As 以中医为主人次
    From (Select b.Inpatient_Id As 住院流水号, b.Drug_Id As 收费编码, b.Drug_Id As 项目id, b.Drug_Name As 项目名称, b.Term_Id As 组套id,
                         b.Term_Name As 组套名称, b.Specs As 规格, b.Term_Type As 药品类型, e.Element_Value As 病案编码, e.Element_Name As 病案费目,
                         b.Pack_Qty As 包装数, b.Qty As 数量, b.Days As 付数, b.Tot_Cost As 金额, b.Self_Cost As 自费金额, Nvl(b.Payproportion, 0) As 自费比例,
                         b.Pay_Cost As 自付金额, b.Pub_Cost As 公费金额, b.Eco_Cost As 优惠金额, b.Out_List_Code As 出库单流水号, b.Serial_Code As 序号,
                         b.Balance_State As 结算状态, F1.Dept_Name As 入院科室, F2.Dept_Name As 病区, F3.Dept_Name As 开单科室, F4.Dept_Name As 执行科室,
                         F5.Dept_Name As 发药科室, Decode(b.Term_Type, 'PCC', Decode(F5.Dept_Name, '配方颗粒药房', '1', '医共体中心免煎药房', '1')) As 配方颗粒,
                         Case
                             When e.Element_Name In
                                         ('非手术治疗项目费', '临床物理治疗费', '麻醉费', '手术费', '手术治疗费', '中医外治费', '中医骨伤费', '针刺灸法费', '中医推拿治疗费',
                                            '中医肛肠治疗费', '中医特殊治疗费', '中医其他费用', '西药费', '抗菌药物费用', '中成药费', '医疗机构中药制剂费', '中草药费', '血费',
                                            '白蛋白类制品费', '球蛋白类制品费', '凝血因子类制品费', '细胞因子类制品费', '治疗用一次性医用材料费', '手术用一次性医用材料费') Then
                                 1
                             Else
                                 0
                         End As 治疗费,
                         Case
                             When e.Element_Name In ('中医外治费', '中医骨伤费', '针刺灸法费', '中医推拿治疗费', '中医肛肠治疗费', '中医特殊治疗费', '中医其他费用',
                                            '中成药费', '医疗机构中药制剂费', '中草药费') Then
                                 1
                             Else
                                 0
                         End As 中医治疗费
             From Mrs_Base a, f_Ip_Druglist b, c_Drug_Detail c, c_Drug_Sort d, c_Dictionary e, c_Dept F1, c_Dept F2, c_Dept F3, c_Dept F4, c_Dept F5
             Where a.Inpatient_Id = b.Inpatient_Id And a.Hos_Id = b.Hos_Id And b.Drug_Id = c.Id(+) And c.Drug_Sort_Id = d.Id(+) And
                         d.Mr_Expense_Id = e.Element_Value(+) And e.Type_Code(+) = 'HSP_MR_EXPENSE' And b.Inhos_Dept_Id = F1.Id(+) And
                         b.Nurse_Station_Id = F2.Id(+) And b.Recipe_Dept_Id = F3.Id(+) And b.Execute_Dept_Id = F4.Id(+) And b.Drug_Dept_Id = F5.Id(+) And
                         a.Hos_Id = '0102' And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss') /*And b.Inpatient_Id In ('00066883_0102001_02')*/
             Union All
             Select b.Inpatient_Id, c.National_Code As 收费编码, b.Item_Id As 项目id, b.Term_Name As 项目名称, b.Term_Id As 组套id, b.Term_Name As 组套名称,
                        Null As 规格, c.Term_Type As 类型, e.Element_Value As 病案编码, e.Element_Name As 病案名称, Null As 包装数, b.Qty As 数量, Null As 付数,
                        b.Tot_Cost As 费用金额, b.Self_Cost As 自费金额, Nvl(b.Payproportion, 0) As 自费比例, b.Pay_Cost As 自付金额, b.Pub_Cost As 公费金额,
                        b.Eco_Cost As 优惠金额, Null As 出库单流水号, Null As 序号, b.Balance_State As 结算状态, F1.Dept_Name As 入院科室, F2.Dept_Name As 病区,
                        F3.Dept_Name As 开单科室, F4.Dept_Name As 执行科室, F5.Dept_Name As 发药科室, '0' As 配方颗粒,
                        Case
                             When e.Element_Name In
                                         ('非手术治疗项目费', '临床物理治疗费', '麻醉费', '手术费', '手术治疗费', '中医外治费', '中医骨伤费', '针刺灸法费', '中医推拿治疗费',
                                            '中医肛肠治疗费', '中医特殊治疗费', '中医其他费用', '西药费', '抗菌药物费用', '中成药费', '医疗机构中药制剂费', '中草药费', '血费',
                                            '白蛋白类制品费', '球蛋白类制品费', '凝血因子类制品费', '细胞因子类制品费', '治疗用一次性医用材料费', '手术用一次性医用材料费') Then
                                 1
                             Else
                                 0
                         End As 治疗费,
                         Case
                             When e.Element_Name In ('中医外治费', '中医骨伤费', '针刺灸法费', '中医推拿治疗费', '中医肛肠治疗费', '中医特殊治疗费', '中医其他费用',
                                            '中成药费', '医疗机构中药制剂费', '中草药费') Then
                                 1
                             Else
                                 0
                         End As 中医治疗费
             From Mrs_Base a, f_Ip_Itemlist b, c_Chargeitem c, c_Dictionary e, c_Dept F1, c_Dept F2, c_Dept F3, c_Dept F4, c_Dept F5
             Where a.Inpatient_Id = b.Inpatient_Id And a.Hos_Id = b.Hos_Id And b.Item_Id = c.Id(+) And c.Mr_Expense_Id = e.Element_Value(+) And
                         a.Hos_Id = '0102' And e.Type_Code(+) = 'HSP_MR_EXPENSE' And b.Inhos_Dept_Id = F1.Id(+) And b.Nur_Station_Id = F2.Id(+) And
                         b.Recipe_Dept_Id = F3.Id(+) And b.Execute_Dept_Id = F4.Id(+) And b.Stock_Dept_Id = F5.Id(+) And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss')
             )
    Group By 住院流水号
    )a3,
    (
    --取每个病人的最后执行的有效临床路径
    Select b.Inpatient_No As 住院流水号, Max(b.Id) As 路径执行记录id
    From Mrs_Base a, Cp_Main b
    Where a.Inpatient_Id = b.Inpatient_No And a.Hos_Id = '0102' And b.Cpmainflag = 1 And b.Valid_Flag = 1
    And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And	to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss')
    Group By b.Inpatient_No
    ) a4,
    (--临床路径执行记录表
    Select b.Id As 路径执行记录id, b.Cp_Id As 模版id, b.Inpatient_No As 住院流水号,
             Decode(b.Entrance_Type, '1', '正常入径', '2', '中途入径', b.Entrance_Type) As 入径类型,
             Decode(b.Cp_State, '1', '入径', '2', '执行中', '3', '正常出径', '4', '中途治愈出径', '5', '中途强制出径', '6', '中途好转出径', '7',
                             '中途变异出径', b.Cp_State) As 路径状态,Case WHEN B.CP_STATE IN ('3','4','6') THEN '完成' WHEN B.CP_STATE IN ('5','7') THEN '退出' ELSE '正在执行' END As 路径状态归类,
                b.Oper_Id As 操作员, b.Oper_Date As 操作时间,
             Decode(b.Valid_Flag, '0', '无效', '1', '有效', b.Valid_Flag) As 有效标志, b.Cp_Diagnosecode As 入径诊断编码, b.Cp_Diagnosename As 入径诊断名称,
             Decode(b.Cpmainflag, '0', '否', '1', '是', b.Cpmainflag) As 主路径标志, b.Cp_Name As 路径名称, b.Realindays As 实际入径天数,
             b.Assessinfo As 出径结论, b.Outcp_Date As 出径时间, b.Parent_Tpl_Id As 父模版id, b.Syndrome_Id As 症候id, b.Syndrome_Name As 症候名称,
             b.Hos_Id As 医院id, b.Branch_Hos_Id As 院区id
    From Mrs_Base a, Cp_Main b
    Where a.Inpatient_Id = b.Inpatient_No And a.Hos_Id = '0102' And b.Cpmainflag = 1 And b.Valid_Flag = 1 And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss')
    ) a5,
    (
    Select 住院流水号,
            max(decode(诊断分类,'西医出院诊断1',decode(序号,1,诊断编码,Null),null)） As 西医出院诊断编码1,
            max(decode(诊断分类,'西医出院诊断1',decode(序号,1,诊断名称,Null),null)） As 西医出院诊断名称1,
            max(decode(诊断分类,'西医出院诊断',decode(序号+1,2,诊断编码,Null),null)） As 西医出院诊断编码2,
            max(decode(诊断分类,'西医出院诊断',decode(序号+1,2,诊断名称,Null),null)） As 西医出院诊断名称2,
            max(decode(诊断分类,'西医出院诊断',decode(序号+1,3,诊断编码,Null),null)） As 西医出院诊断编码3,
            max(decode(诊断分类,'西医出院诊断',decode(序号+1,3,诊断名称,Null),null)） As 西医出院诊断名称3,
            max(decode(诊断分类,'西医出院诊断',decode(序号+1,4,诊断编码,Null),null)） As 西医出院诊断编码4,
            max(decode(诊断分类,'西医出院诊断',decode(序号+1,4,诊断名称,Null),null)） As 西医出院诊断名称4,
            max(decode(诊断分类,'中医出院诊断1',decode(序号,1,诊断编码,Null),null)） As 中医出院诊断编码1,
            max(decode(诊断分类,'中医出院诊断1',decode(序号,1,诊断名称,Null),null)） As 中医出院诊断名称1,
            max(decode(诊断分类,'中医出院诊断',decode(序号+1,2,诊断编码,Null),null)） As 中医出院诊断编码2,
            max(decode(诊断分类,'中医出院诊断',decode(序号+1,2,诊断名称,Null),null)） As 中医出院诊断名称2,
            max(decode(诊断分类,'中医出院证候1',decode(序号,1,诊断编码,Null),null)） As 中医出院证候编码1,
            max(decode(诊断分类,'中医出院证候1',decode(序号,1,诊断名称,Null),null)） As 中医出院证候名称1
          from(Select '诊断记录表' 来源, b.Inpatient_Id As 住院流水号, To_Number(b.Diag_Kind) As 诊断类型代码,
               Decode(b.Diag_Kind, '1', '西医出院诊断1', '2', '西医出院诊断', '3', '门诊诊断', '4', '损伤中毒诊断', 5, '病理诊断', '6', '中医出院诊断', '7',
                               '中医出院证候', '8', '门诊中医诊断', '9', '中医出院诊断1', '10', '中医出院证候1') As 诊断分类,
               Decode(b.Diag_Kind, '1', '主要诊断', '2', '其他诊断', '3', '门诊诊断', '4', '损伤中毒诊断', 5, '病理诊断', '6', '主病', '7', '主证', '8',
                               '门诊中医诊断', '9', '主要主病', '10', '主要主证') As 诊断类型,
               Row_Number() Over(Partition By b.Inpatient_Id, b.Diag_Kind Order By b.Seq_Id) As 序号, b.Seq_Id As 顺序号, b.Diag_Code As 诊断编码,
               b.Diag_Name As 诊断名称, b.Diag_Code2 As 诊断编码编码后, b.Diag_Name2 As 诊断名称编码后,
               Decode(b.In_Illness, '1', '有', '2', '临床未确定', '3', '情况不明', '4', '无') 入院病情,
               Decode(b.Outcome_State, '1', '治愈', '2', '好转', '3', '未愈', '4', '死亡', '9', '其他') 出院情况名称,
               Decode(b.Suspected_Flag, '1', '是', '0', '否') 是否疑似诊断,
               Decode(b.In_Illness_Doc, '1', '有', '2', '临床未确定', '3', '情况不明', '4', '无') 入院病情名称_医生,
               Decode(b.Outcome_State_Doc, '1', '治愈', '2', '好转', '3', '未愈', '4', '死亡', '9', '其他') 出院情况_医生
          From Mrs_Base a, Mrs_Base_Diagnose b
          Where a.Inpatient_Id = b.Inpatient_Id And a.Hos_Id = '0102' And a.Out_Time Between to_date('2026-06-01 00:00:00','yyyy/mm/dd hh24:mi:ss') And to_date('2026-06-30 23:59:59','yyyy/mm/dd hh24:mi:ss'))
          Group By 住院流水号
    ) a6
    Where a1.住院流水号=a2.住院流水号(+) And a1.住院流水号=a3.住院流水号(+) And a1.住院流水号=a4.住院流水号(+)
    And a4.路径执行记录id=a5.路径执行记录id(+) And a1.住院流水号=a6.住院流水号(+)
) -- 结束内部查询
Order By 出院科室名称,序号,住院医师