 select v.dept_id,
             v.doc_id,
             v.clinic_id,
             null as recipe_id,
             1 as 门诊挂号人数,
             max(decode(v.ynsee,'1',1,0)) as 门诊接诊人数,
             max(decode(v.item_name,'急诊诊查费',1,0)) as 急诊患者人数,
             max(case when v.reser_way_id in ('08','09') then 1 else 0 end) as 健康体检人数,
             case when sum(v.self_cost) = sum(case when v.item_name like '%新型冠状病毒核酸检测%' then v.self_cost end) then 1 else 0 end as 仅核酸检测者,
             0 as 总处方数, 0 as 药品处方数, 0 as 非药品处方数, 0 as 特慢病处方数, 0 as 急诊处方数,
             0 as 中成药处方数, 0 as 中药饮片处方数, 0 as 配方颗粒处方数, 0 as 院内制剂处方数, 0 as 中药处方数, 0 as 饮片及配方处方数
        from outpatient v
       where  v.reg_date >= :BEG_DATE
         and v.reg_date <= :END_DATE

       group by v.dept_id,v.doc_id,v.clinic_id
       union all

      select v.doc_dept_id as dept_id,
             v.rec_doc_id as doc_id,
             v.clinic_id,
             v.recipe_id,
             0 as 门诊挂号人数,0 as 门诊接诊人数,0 as 急诊患者人数,0 as 健康体检人数,0 as 仅核酸检测者,
             1 as 总处方数,
             case when sum(case when v.term_type in ('P','PCZ','PCC') then v.self_cost end) = sum(v.self_cost) then 1 else 0 end as 药品处方数, 
             case when sum(case when v.term_type not in ('P','PCZ','PCC') then v.self_cost end) = sum(v.self_cost) then 1 else 0 end as 非药品处方数,
             max(case when v.recipe_flag like '%5%' or v.recipe_flag like '%6%' then 1 else 0 end) as 特慢病处方数,
             case when max((select sum(v1.qty) from f_op_feedetail v1 where v1.item_name like  '%急诊诊查费%'  and v1.clinic_id = v.clinic_id)) >0 and sum(case when v.term_type in ('P','PCZ','PCC') then v.self_cost end) = sum(v.self_cost) then 1 else 0 end as 急诊处方数,
             case when sum(case when v.term_type = 'PCZ' then v.self_cost end) = sum(v.self_cost) then 1 else 0 end as 中成药处方数, 
             case when sum(case when v.term_type = 'PCC' and v.fin_class_id = '03' then v.self_cost end) = sum(v.self_cost) then 1 else 0 end as 中药饮片处方数, 
             case when sum(case when v.term_type = 'PCC' and v.fin_class_id = '19' then v.self_cost end) = sum(v.self_cost) then 1 else 0 end as 配方颗粒处方数, 
             max(case when v.drug_quality = '16' then 1 else 0 end) as 院内制剂处方数,
             max(case when v.term_type in ('PCZ','PCC') or v.drug_quality = '16' then 1 else 0 end) as 中药处方数,
             max(case when v.term_type = 'PCC' then 1 else 0 end) as 饮片及配方处方数
        from outpatient v
       where  v.fee_date >= :BEG_DATE
         and v.fee_date <= :END_DATE

       group by v.doc_dept_id,v.rec_doc_id,v.clinic_id,v.recipe_id