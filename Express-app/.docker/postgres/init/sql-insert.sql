INSERT INTO public.admin_level_bind_trs (admin_level_id,admin_id,admin_level_bind_uuid,created_at,updated_at,deleted_at) VALUES
	 (1,1,'971d348b-7542-4d22-83de-8154b9433b4b','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,2,'05ba00a1-8828-4e3a-b9b9-819857e00bd5','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,3,'a52f4ff3-de3e-44b8-abce-0a6073262799','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.admin_level_lang_lt (admin_level_id,language_id,admin_level_lang_uuid,admin_level_lang_title,created_at,updated_at,deleted_at) VALUES
	 (1,1,'4fbd229e-859c-4a9e-ad45-b7b1262668f0','Admin','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,2,'6e40a5e4-54ea-44ca-a310-b546bd58e9df','Admin','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,1,'fcca9452-5fff-4ed3-b957-1fe47d1c2754','Staff','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,2,'606dcc90-84e6-4477-8b0b-ac85907bd1bc','Staf','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.admin_level_ms (admin_level_uuid,admin_level_code,admin_level_order,admin_level_show,created_at,updated_at,deleted_at) VALUES
	 ('2cf553dc-08e4-46dd-8caf-96cd04f29133','admin',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('09f29f01-8ec8-49c8-ad76-66280a7c4677','staff',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.admin_log_ms (admin_id,admin_log_uuid,admin_log_notes,created_at,updated_at,deleted_at) VALUES
	 (1,'d109d4e4-07a9-4a2d-b8b6-19b74166da86','Admin login','2026-01-13 14:00:04','2026-01-13 14:00:04',NULL),
	 (1,'2243845c-f128-421a-98c9-981c40c0f574','Admin insert farmer. Farmer Name: FarmerA','2026-01-13 14:01:34','2026-01-13 14:01:34',NULL),
	 (1,'1173499b-6e4f-4849-af81-eef043ad05bd','Admin insert farmer. Farmer Name: Farmer B','2026-01-13 14:02:22','2026-01-13 14:02:22',NULL),
	 (1,'a4667a78-92a1-456c-ac60-b5716dec7e5f','Admin insert farmer. Farmer Name: Farmer 3','2026-01-13 14:03:12','2026-01-13 14:03:12',NULL),
	 (1,'f4e80b38-57fb-4059-9c89-90ff50e517a4','Admin insert collector. Collector Name: Collector A','2026-01-13 14:04:32','2026-01-13 14:04:32',NULL),
	 (1,'5b9beeb6-988e-41b7-a76f-3f3406a098f0','Admin insert collector. Collector Name: Collector B','2026-01-13 14:05:25','2026-01-13 14:05:25',NULL),
	 (1,'03a6eb2a-f07a-4098-877a-257cc74b01b8','Admin insert exporter. Exporter Name: Exporter A','2026-01-13 14:06:03','2026-01-13 14:06:03',NULL),
	 (1,'617a9790-4171-41db-8839-8b0a7cf04662','Admin create buyer: 7','2026-01-13 14:07:02','2026-01-13 14:07:02',NULL),
	 (3,'98e99cd4-86e8-4313-89de-f7e8f436ab27','Staff login','2026-01-13 14:22:30','2026-01-13 14:22:30',NULL);
INSERT INTO public.admin_ms (admin_uuid,admin_email,admin_password,admin_name,admin_phone,admin_active,created_at,updated_at,deleted_at) VALUES
	 ('32dab646-7d01-45b5-b8d8-ea60fc00db6b','filbert@onerosolutions.com','$2y$10$/J/2UGC9zrMQVClW4K9GFuxPO2SP7BDraAuz8O.EgaX3ehZY3VNvq','Admin Onero','081234567890',true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('d363856b-9666-4507-831d-cd11ba2030cf','rinaldi@intraniaga.com','$2y$10$8MiRqxM8aiZgAxy1Y70ZDebJVfjwyV2AWZUkBLCn6SY3wn0M7TQ4K','Rinaldi','081234567890',true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('67cac078-9988-4091-b415-e0d2d6d6aa43','filbertlimena@gmail.com','$2y$10$/eQOGtsqT.PnkMMfAfpPXOl4jA3vpMp3FKVHWUQHGnu5dLyGDUIhu','Staff Onero','081234567890',true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.admin_token_trs (admin_id,admin_token_uuid,admin_token_expired,created_at,updated_at,deleted_at) VALUES
	 (1,'7285dbfe-37ab-49ba-bcc7-039cec8105ad',NULL,'2026-01-13 14:00:04','2026-01-13 14:00:04',NULL),
	 (3,'0629e843-00b3-4d6c-81e8-ddf903b1ec76',NULL,'2026-01-13 14:22:30','2026-01-13 14:22:30',NULL);
INSERT INTO public.ctc_mapbox_ms (ctc_id,ctc_mapbox_uuid,ctc_mapbox_longitude,ctc_mapbox_latitude,ctc_mapbox_json,ctc_mapbox_address_name,ctc_mapbox_address_street_name,ctc_mapbox_address_number,ctc_mapbox_street_name,ctc_mapbox_neighborhood_name,ctc_mapbox_postcode,ctc_mapbox_place_name,ctc_mapbox_district_name,ctc_mapbox_region_name,ctc_mapbox_country_name,created_at,updated_at,deleted_at) VALUES
	 (1,'2877b79e-19a4-4ffc-81ed-2573c942faa3',106.62214929084,-6.2962554649139,'','','','','','','15339','Tangerang','','Banten','Indonesia','2026-01-13 14:45:26','2026-01-13 14:45:26',NULL),
	 (1,'f8ba89e3-de1d-4c3a-9888-8ffe8cb811ec',106.62214929084,-6.2962554649139,'','','','','','','15339','Tangerang','','Banten','Indonesia','2026-01-13 14:48:06','2026-01-13 14:48:06',NULL),
	 (1,'aee7effc-9041-49e7-a372-b0577280272d',106.62214929084,-6.2962554649139,'','','','','','','15339','Tangerang','','Banten','Indonesia','2026-01-13 15:28:55','2026-01-13 15:28:55',NULL);
INSERT INTO public.ctc_ms (ctc_uuid,ctc_number,ctc_date,ctc_weight,ctc_longitude,ctc_latitude,ctc_status,ctc_seller_id,ctc_buyer_id,created_at,updated_at,deleted_at,ctc_verification,ctc_original_weight) VALUES
	 ('f8c2d19c-eb3a-4256-98f8-4ae34fcfc9a6',1,'2026-01-13',450.0,106.62214929084,-6.2962554649139,1,4,5,'2026-01-13 14:45:26','2026-01-14 11:55:09',NULL,0,450.0);
INSERT INTO public.ctc_track_trs (ctc_track_uuid,ctc_id,prev_order_id,new_order_id,created_at,updated_at,deleted_at,weight) VALUES
	 ('f18db54d-8fa2-4057-83a6-685d04d2e258',1,1,4,'2026-01-13 14:45:26','2026-01-13 14:45:26',NULL,100.0),
	 ('ae9eadc8-1348-4e4d-9888-f90aa01585bb',1,2,5,'2026-01-13 14:45:26','2026-01-13 14:45:26',NULL,150.0),
	 ('c4768d0f-75be-41de-9ba3-b4359e5d26f2',1,3,6,'2026-01-13 14:45:26','2026-01-13 14:45:26',NULL,200.0);
INSERT INTO public.gender_lang_lt (gender_id,language_id,gender_lang_uuid,gender_lang_title,created_at,updated_at,deleted_at) VALUES
	 (1,1,'5fc32eb6-9ab7-4cb8-9c9b-0399d2eeed01','Male','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,2,'6ffa496b-d7d4-4af1-8469-e945dd92f737','Laki-laki','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,1,'3be71e22-ecad-40fc-9ae7-a7a0f6023f71','Female','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,2,'d1a2eb7b-52d7-41ec-960e-e2acf9f574f1','Perempuan','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.gender_ms (gender_uuid,gender_code,created_at,updated_at,deleted_at) VALUES
	 ('9a54e56c-1c05-41f5-8b9e-60ce9cacbb90','male','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('e674ff3e-53fe-47ec-ad81-c1e12f6d02fd','female','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.grade_template_ms (grade_template_uuid,grade_template_type,grade_template_name,grade_template_black,grade_template_half_black,grade_template_brown,grade_template_broken,grade_template_hole_more_than_2,grade_template_fm,grade_template_triage,grade_template_show,created_at,updated_at,deleted_at) VALUES
	 ('cacb5cf4-d521-4536-aa06-a8aa6cc79ac5',0,'G1',0.2,0.2,0.3,0.2,0.3,0.0,1.2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('bbe781a7-9d55-4e88-b930-20969bdecc6f',0,'G2',0.6,0.6,0.6,0.0,0.6,0.1,2.5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('d0d61619-d44a-4abc-ab1d-52899ce737ce',0,'G3',1.0,1.0,1.0,0.3,1.0,0.2,4.5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('1122a640-4865-4e49-ace9-6d65b24d66e3',0,'D60',1.2,1.2,1.2,1.2,1.2,0.3,6.3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('6cc690ef-4013-4a0b-9d59-bcacbfd784a9',0,'D80',1.5,1.5,1.5,1.5,1.5,0.4,7.9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('303c6ef3-0074-4d66-81b0-793d68a742d5',0,'D120',2.0,2.0,2.0,2.0,2.0,0.5,10.5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('78c5c523-29fe-4031-a431-d53204f727e6',0,'D150',3.0,3.0,3.0,3.0,3.0,0.7,15.7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('e0103d86-5b89-47dd-88cd-c6bcd8acda7d',0,'20/25',5.0,5.0,5.0,5.0,4.0,1.0,25.0,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('e954199d-9c36-48b9-9756-ad29725d21ac',0,'30/35',6.0,7.0,7.0,6.5,7.0,1.5,35.0,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('051826cf-6424-4cd2-9fdf-3c5e9ef9bc59',0,'40/45',8.0,9.0,9.0,8.5,8.0,2.5,45.0,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.grade_template_ms (grade_template_uuid,grade_template_type,grade_template_name,grade_template_black,grade_template_half_black,grade_template_brown,grade_template_broken,grade_template_hole_more_than_2,grade_template_fm,grade_template_triage,grade_template_show,created_at,updated_at,deleted_at) VALUES
	 ('a66ad505-5cf9-45bc-9aa4-c7b9284ab54f',0,'50/55',9.0,9.0,9.0,15.0,9.0,4.0,55.0,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('1b81b852-30c1-4c55-872d-766c6fc578e8',0,'60/65',10.0,10.0,10.0,19.0,10.0,6.0,65.0,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('85821029-67c8-428d-aa04-1f32244649c9',0,'70/75',11.0,11.0,11.0,21.0,11.0,10.0,75.0,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('899d2908-5e43-4333-97b3-184b98aef315',0,'80/85',12.0,12.0,12.0,25.0,11.0,13.0,85.0,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('3049937b-652e-44b7-bdb5-1223acf0ea1b',1,'LBR',16.0,16.0,17.0,17.0,17.0,17.0,100.0,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.inventory_ms (member_id,inventory_uuid,inventory_weight,created_at,updated_at,deleted_at) VALUES
	 (6,'e1838082-396e-42d5-8d5e-e1c997cfa427',0.0,'2026-01-13 14:06:03','2026-01-13 14:06:03',NULL),
	 (7,'b76005ee-7471-47d9-80ce-1938f29d4de0',0.0,'2026-01-13 14:07:02','2026-01-13 14:07:02',NULL);
INSERT INTO public.language_ms (language_uuid,language_title,language_code,language_order,language_show,created_at,updated_at,deleted_at) VALUES
	 ('bf7a98dd-bac6-4b1c-baee-4c8d599450bd','English','en',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('1e9f8c5f-b8a7-45fa-9f54-5da601a8046f','Bahasa Indonesia','id',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.member_grade_ms (member_id,member_grade_uuid,member_grade_type,member_grade_name,member_grade_black,member_grade_half_black,member_grade_brown,member_grade_broken,member_grade_hole_more_than_2,member_grade_fm,member_grade_triage,created_at,updated_at,deleted_at) VALUES
	 (6,'c3a21e0f-d3ef-44f5-bd99-28f45bc01c1e',0,'20/25',5.0,5.0,5.0,5.0,4.0,1.0,25.0,'2026-01-13 14:06:03','2026-01-13 14:06:03',NULL),
	 (6,'af0ca36d-722d-4afb-8008-981fa9608e2b',0,'30/35',6.0,7.0,7.0,6.5,7.0,1.5,35.0,'2026-01-13 14:06:03','2026-01-13 14:06:03',NULL),
	 (6,'d55d7baa-a580-439b-843c-a6d0f69021d9',0,'40/45',8.0,9.0,9.0,8.5,8.0,2.5,45.0,'2026-01-13 14:06:03','2026-01-13 14:06:03',NULL),
	 (6,'333bd438-24cc-4f38-90a8-37cb1fdde595',0,'50/55',9.0,9.0,9.0,15.0,9.0,4.0,55.0,'2026-01-13 14:06:03','2026-01-13 14:06:03',NULL),
	 (6,'2d936333-30a2-4ab2-9f8f-579938725043',0,'60/65',10.0,10.0,10.0,19.0,10.0,6.0,65.0,'2026-01-13 14:06:03','2026-01-13 14:06:03',NULL),
	 (6,'f62d248d-9075-4c2c-948f-7f8c71d526ce',0,'70/75',11.0,11.0,11.0,21.0,11.0,10.0,75.0,'2026-01-13 14:06:03','2026-01-13 14:06:03',NULL),
	 (6,'7c32076a-8a2a-4b43-a580-89278c9c7c2b',0,'80/85',12.0,12.0,12.0,25.0,11.0,13.0,85.0,'2026-01-13 14:06:03','2026-01-13 14:06:03',NULL),
	 (6,'c7167216-cc84-4be9-aa3c-2b08b50dfad1',0,'D120',2.0,2.0,2.0,2.0,2.0,0.5,10.5,'2026-01-13 14:06:03','2026-01-13 14:06:03',NULL),
	 (6,'6beb98f4-6ce7-476d-bb8b-88743034ee96',0,'D150',3.0,3.0,3.0,3.0,3.0,0.7,15.7,'2026-01-13 14:06:03','2026-01-13 14:06:03',NULL),
	 (6,'00d40346-ad65-4c93-bc54-c085fe03376d',0,'D60',1.2,1.2,1.2,1.2,1.2,0.3,6.3,'2026-01-13 14:06:03','2026-01-13 14:06:03',NULL);
INSERT INTO public.member_grade_ms (member_id,member_grade_uuid,member_grade_type,member_grade_name,member_grade_black,member_grade_half_black,member_grade_brown,member_grade_broken,member_grade_hole_more_than_2,member_grade_fm,member_grade_triage,created_at,updated_at,deleted_at) VALUES
	 (6,'701572b0-259c-49b9-9625-0e480669188f',0,'D80',1.5,1.5,1.5,1.5,1.5,0.4,7.9,'2026-01-13 14:06:03','2026-01-13 14:06:03',NULL),
	 (6,'a1dd3328-80a9-4f38-a6a5-96f81de76cd4',0,'G1',0.2,0.2,0.3,0.2,0.3,0.0,1.2,'2026-01-13 14:06:03','2026-01-13 14:06:03',NULL),
	 (6,'5ce4ee72-4918-4488-9f48-b01afcba75da',0,'G2',0.6,0.6,0.6,0.0,0.6,0.1,2.5,'2026-01-13 14:06:03','2026-01-13 14:06:03',NULL),
	 (6,'28d69d95-cc3d-4775-b32a-7383f92cba78',0,'G3',1.0,1.0,1.0,0.3,1.0,0.2,4.5,'2026-01-13 14:06:03','2026-01-13 14:06:03',NULL),
	 (6,'88261c3a-856e-4954-a496-eb4452d9c8d1',1,'LBR',16.0,16.0,17.0,17.0,17.0,17.0,100.0,'2026-01-13 14:06:03','2026-01-13 14:06:03',NULL),
	 (7,'54c6a2ca-2aaa-4f8a-9852-22fdbc5a6fa3',0,'20/25',5.0,5.0,5.0,5.0,4.0,1.0,25.0,'2026-01-13 14:07:02','2026-01-13 14:07:02',NULL),
	 (7,'67d01bb7-c7c0-4dbc-ad73-2001f63c95b9',0,'30/35',6.0,7.0,7.0,6.5,7.0,1.5,35.0,'2026-01-13 14:07:02','2026-01-13 14:07:02',NULL),
	 (7,'3c099689-1d98-4f4d-97f7-6e1910c648fa',0,'40/45',8.0,9.0,9.0,8.5,8.0,2.5,45.0,'2026-01-13 14:07:02','2026-01-13 14:07:02',NULL),
	 (7,'e2029f35-335b-4c1e-85b3-86a5eb9e07ce',0,'50/55',9.0,9.0,9.0,15.0,9.0,4.0,55.0,'2026-01-13 14:07:02','2026-01-13 14:07:02',NULL),
	 (7,'78307d1d-7eff-4e14-b152-c678cb90f543',0,'60/65',10.0,10.0,10.0,19.0,10.0,6.0,65.0,'2026-01-13 14:07:02','2026-01-13 14:07:02',NULL);
INSERT INTO public.member_grade_ms (member_id,member_grade_uuid,member_grade_type,member_grade_name,member_grade_black,member_grade_half_black,member_grade_brown,member_grade_broken,member_grade_hole_more_than_2,member_grade_fm,member_grade_triage,created_at,updated_at,deleted_at) VALUES
	 (7,'35924f9d-0d77-4b58-82c9-cb48c367d939',0,'70/75',11.0,11.0,11.0,21.0,11.0,10.0,75.0,'2026-01-13 14:07:02','2026-01-13 14:07:02',NULL),
	 (7,'718be9c3-f920-4480-97f1-7adcffc880a9',0,'80/85',12.0,12.0,12.0,25.0,11.0,13.0,85.0,'2026-01-13 14:07:02','2026-01-13 14:07:02',NULL),
	 (7,'b862f71b-fec1-4fb5-be0c-a9d9581fd15e',0,'D120',2.0,2.0,2.0,2.0,2.0,0.5,10.5,'2026-01-13 14:07:02','2026-01-13 14:07:02',NULL),
	 (7,'1d65a3c6-119c-44ea-9055-c9eebf013abe',0,'D150',3.0,3.0,3.0,3.0,3.0,0.7,15.7,'2026-01-13 14:07:02','2026-01-13 14:07:02',NULL),
	 (7,'f6cc3300-a002-4875-b2ca-b88f441f013e',0,'D60',1.2,1.2,1.2,1.2,1.2,0.3,6.3,'2026-01-13 14:07:02','2026-01-13 14:07:02',NULL),
	 (7,'6d198539-89cf-4c36-ab15-a0f15e6c85e6',0,'D80',1.5,1.5,1.5,1.5,1.5,0.4,7.9,'2026-01-13 14:07:02','2026-01-13 14:07:02',NULL),
	 (7,'fd312208-44f7-4ab2-9c67-83c44530efa5',0,'G1',0.2,0.2,0.3,0.2,0.3,0.0,1.2,'2026-01-13 14:07:02','2026-01-13 14:07:02',NULL),
	 (7,'2c39f5e9-73f1-44c1-aa3b-3dd1c9473b9c',0,'G2',0.6,0.6,0.6,0.0,0.6,0.1,2.5,'2026-01-13 14:07:02','2026-01-13 14:07:02',NULL),
	 (7,'29e04399-42de-4913-a3d9-b64bc0ff5c43',0,'G3',1.0,1.0,1.0,0.3,1.0,0.2,4.5,'2026-01-13 14:07:02','2026-01-13 14:07:02',NULL),
	 (7,'8468ba79-81a9-4299-b5c7-b73606cda374',1,'LBR',16.0,16.0,17.0,17.0,17.0,17.0,100.0,'2026-01-13 14:07:02','2026-01-13 14:07:02',NULL);
INSERT INTO public.member_info_ms (member_id,member_info_uuid,member_info_location,member_info_address,member_info_longitude,member_info_latitude,member_info_plot,member_info_area_total,member_info_production_total,member_info_seller_total,member_info_buyer_total,member_info_success_order_total,created_at,updated_at,deleted_at,regency_id) VALUES
	 (7,'1252edad-5e94-4e23-8b3d-dbc1fec8dccd','Pangkal PInang','Address Buyer A',0.0,0.0,0,0.0,0.0,0,0,0,'2026-01-13 14:07:02','2026-01-13 14:07:02',NULL,147),
	 (1,'14192ac4-f7e5-446d-b0c2-4f6b15d839a7','SumBar','Address Farmer 1',0.0,0.0,0,0.0,0.0,0,1,1,'2026-01-13 14:01:34','2026-01-13 14:16:34',NULL,58),
	 (2,'45870693-7ae6-4e16-bce5-1a63e4f877cc','Jatim','Address Farmer 2',0.0,0.0,0,0.0,0.0,0,1,1,'2026-01-13 14:02:22','2026-01-13 14:16:47',NULL,235),
	 (3,'433b5817-a230-46f0-8822-c95039c30f4e','Bangka','Address Farmer 3',0.0,0.0,0,0.0,0.0,0,1,1,'2026-01-13 14:03:12','2026-01-13 14:16:56',NULL,143),
	 (5,'1bdf1f6c-a315-431d-af60-fbb0baffc4ab','Riau','Address Collector B',34.0,12.0,0,0.0,0.0,1,0,2,'2026-01-13 14:05:25','2026-01-14 11:55:09',NULL,149),
	 (6,'e8d29d86-4ad4-45dd-89a5-2ea6b98da171','Lenong','Address Exporter A',0.0,0.0,0,0.0,0.0,1,0,2,'2026-01-13 14:06:03','2026-01-14 16:26:26',NULL,122),
	 (4,'fd7086b5-03e6-4c8a-ae91-865be7a46bed','KalUt','Address Collector A',12.0,321.0,0,0.0,0.0,1,1,7,'2026-01-13 14:04:32','2026-01-14 16:26:26',NULL,367);
INSERT INTO public.member_log_ms (member_id,member_log_uuid,member_log_notes,created_at,updated_at,deleted_at) VALUES
	 (4,'332886e7-62e6-4764-84c4-a27d01eb336e','Login successful','2026-01-13 14:07:23','2026-01-13 14:07:23',NULL),
	 (4,'a0b215ab-9b0b-4919-9f02-ad0a2601f278','Collector create new order: 1  from Farmer: FarmerA, Weight: 1000.00 kg','2026-01-13 14:11:17','2026-01-13 14:11:17',NULL),
	 (4,'ce2d2ff5-58b3-47a9-87f2-042c84547ce3','Collector create new order: 2  from Farmer: Farmer B, Weight: 1100.00 kg','2026-01-13 14:13:07','2026-01-13 14:13:07',NULL),
	 (4,'c31f2cb3-b47f-46df-94ef-5364e9644cd4','Collector create new order: 3  from Farmer: Farmer 3, Weight: 1200.00 kg','2026-01-13 14:13:59','2026-01-13 14:13:59',NULL),
	 (4,'92ddc67b-ed14-44be-b888-29725c394ab2','Collector logout successful','2026-01-13 14:14:23','2026-01-13 14:14:23',NULL),
	 (1,'0a82c98f-4188-4577-a150-19f0eb837d03','Login successful','2026-01-13 14:14:38','2026-01-13 14:14:38',NULL),
	 (1,'85cb4533-1b42-48eb-8847-d231366e649b','Generate QR code for order acceptance: 1707a3cb-c717-4bc6-b2ed-b1b38f756bb1','2026-01-13 14:14:43','2026-01-13 14:14:43',NULL),
	 (1,'78652cf6-e56f-45eb-a879-51b3fee6ea08','Farmer Logout successful','2026-01-13 14:14:54','2026-01-13 14:14:54',NULL),
	 (2,'1e00fbf4-b491-461f-a264-a259389d1b25','Login successful','2026-01-13 14:15:04','2026-01-13 14:15:04',NULL),
	 (2,'a3cdfbac-51eb-4ab8-afd8-d3e5115b9efc','Generate QR code for order acceptance: 2ecfb857-ecc5-4d67-9667-533254ab2b94','2026-01-13 14:15:10','2026-01-13 14:15:10',NULL);
INSERT INTO public.member_log_ms (member_id,member_log_uuid,member_log_notes,created_at,updated_at,deleted_at) VALUES
	 (2,'1ed785a4-5e51-4316-a7d3-5f1334194e85','Farmer Logout successful','2026-01-13 14:15:16','2026-01-13 14:15:16',NULL),
	 (3,'17dee1eb-bba1-404d-b1af-8d16e2842709','Login successful','2026-01-13 14:15:25','2026-01-13 14:15:25',NULL),
	 (3,'ab1a005d-ceb8-49ae-9a37-35a034255df4','Generate QR code for order acceptance: 47820e2e-9945-44c2-8b43-6afbaeeda38c','2026-01-13 14:15:29','2026-01-13 14:15:29',NULL),
	 (3,'9111388e-58ed-43eb-9896-bbbc9255133c','Farmer Logout successful','2026-01-13 14:15:45','2026-01-13 14:15:45',NULL),
	 (4,'9c963616-8dd4-4f1b-b3e5-ab269b67bbaa','Login successful','2026-01-13 14:16:13','2026-01-13 14:16:13',NULL),
	 (4,'2e84b283-76f0-464d-8a79-f6a5419ca6e0','QR code validated for order: 1 (Buyer: Collector A, Seller: FarmerA)','2026-01-13 14:16:34','2026-01-13 14:16:34',NULL),
	 (4,'9711f02e-1527-4dcb-b250-83764a8cfb29','QR code validated for order: 2 (Buyer: Collector A, Seller: Farmer B)','2026-01-13 14:16:47','2026-01-13 14:16:47',NULL),
	 (4,'ee0d1101-4318-4042-9da5-7499ceb28999','QR code validated for order: 3 (Buyer: Collector A, Seller: Farmer 3)','2026-01-13 14:16:56','2026-01-13 14:16:56',NULL),
	 (4,'bd0c3d59-b438-4614-be7d-b71f11817754','Sell to collector: Collector B, CTC ID: 1, Order Ids: 4, 5, 6, Weight: 450 kg','2026-01-13 14:45:28','2026-01-13 14:45:28',NULL),
	 (4,'3effd47b-6312-4063-ba0b-0d7da96d8772','Collector logout successful','2026-01-13 14:45:49','2026-01-13 14:45:49',NULL);
INSERT INTO public.member_log_ms (member_id,member_log_uuid,member_log_notes,created_at,updated_at,deleted_at) VALUES
	 (5,'c6b603f1-195f-4774-b193-31e59397c68a','Login successful','2026-01-13 14:46:03','2026-01-13 14:46:03',NULL),
	 (5,'9ec05e7e-379a-4dbd-afc3-41be1dc28ae3','Collector insert truck in proof, ctc id: 1','2026-01-13 14:48:17','2026-01-13 14:48:17',NULL),
	 (5,'62a9ecca-f855-47d1-be58-81b1b3444a47','Collector insert truck out proof, ctc id: 1','2026-01-13 15:28:56','2026-01-13 15:28:56',NULL),
	 (5,'35654583-1522-4f38-be8d-2c126d62f4c4','Login successful','2026-01-13 15:40:11','2026-01-13 15:40:11',NULL),
	 (5,'21e5653d-2631-482d-baf9-3eb286c1b741','Collector update truck out proof, ctc id: 1','2026-01-13 16:45:32','2026-01-13 16:45:32',NULL),
	 (5,'a902ee1a-8030-4a73-bc44-7869e319781f','Collector update truck out proof, ctc id: 1','2026-01-13 16:45:50','2026-01-13 16:45:50',NULL),
	 (5,'0a3723fc-1d58-491d-8e01-70044031a6ad','Collector update truck out proof, ctc id: 1','2026-01-13 16:55:32','2026-01-13 16:55:32',NULL),
	 (5,'6e6c3fc6-1311-4920-9a88-73d4cc4c4a3f','Collector update truck out proof, ctc id: 1','2026-01-14 11:01:05','2026-01-14 11:01:05',NULL),
	 (5,'627358a0-2f16-4c27-b902-b04b60e73a31','Collector update truck out proof, ctc id: 1','2026-01-14 11:01:36','2026-01-14 11:01:36',NULL),
	 (5,'bf250f36-b4d3-401e-a768-4c7362fdf5fc','Collector update truck out proof, ctc id: 1','2026-01-14 11:03:44','2026-01-14 11:03:44',NULL);
INSERT INTO public.member_log_ms (member_id,member_log_uuid,member_log_notes,created_at,updated_at,deleted_at) VALUES
	 (5,'fa2ce1e3-a8a8-46f2-b407-aca89d5510b1','Collector update truck out proof, ctc id: 1','2026-01-14 11:04:02','2026-01-14 11:04:02',NULL),
	 (5,'e0d56e96-07d4-48f0-99a0-56193c28503e','Collector update truck out proof, ctc id: 1','2026-01-14 11:04:52','2026-01-14 11:04:52',NULL),
	 (5,'510d1b9d-8882-4343-b2ed-e31ee009131b','Collector update truck out proof, ctc id: 1','2026-01-14 11:04:57','2026-01-14 11:04:57',NULL),
	 (5,'30619d68-015f-4be4-a8db-9ae1c699e9f0','Collector update truck out proof, ctc id: 1','2026-01-14 11:05:04','2026-01-14 11:05:04',NULL),
	 (5,'88b1e75a-fd21-4fdf-8446-7d8277e95df9','Collector update truck out proof, ctc id: 1','2026-01-14 11:08:22','2026-01-14 11:08:22',NULL),
	 (5,'98f82035-7537-48a9-b33c-986b9a618e6a','Collector update truck out proof, ctc id: 1','2026-01-14 11:08:57','2026-01-14 11:08:57',NULL),
	 (5,'e56eb668-4162-4225-aff4-a97f7281e476','Collector update truck out proof, ctc id: 1','2026-01-14 11:10:48','2026-01-14 11:10:48',NULL),
	 (5,'f33f98a0-f121-4a7a-a328-9b2f9d3117ff','Collector update truck out proof, ctc id: 1','2026-01-14 11:10:54','2026-01-14 11:10:54',NULL),
	 (5,'0372cbb1-99fe-4635-b7c6-328df5d23013','Collector update truck out proof, ctc id: 1','2026-01-14 11:12:48','2026-01-14 11:12:48',NULL),
	 (5,'7338a138-2468-44aa-9453-f7177fa62c64','Collector update truck out proof, ctc id: 1','2026-01-14 11:13:37','2026-01-14 11:13:37',NULL);
INSERT INTO public.member_log_ms (member_id,member_log_uuid,member_log_notes,created_at,updated_at,deleted_at) VALUES
	 (5,'4ea6a235-25fd-4c61-9e7d-e1aa5e16f461','Collector update truck out proof, ctc id: 1','2026-01-14 11:13:51','2026-01-14 11:13:51',NULL),
	 (4,'78b95d77-47b2-4ab6-84b8-aa807aed6ffc','Login successful','2026-01-14 11:53:28','2026-01-14 11:53:28',NULL),
	 (4,'67f39830-8e31-422a-9da4-5746374921c5','Generate QR code for order acceptance: 588eeff4-fde9-4c45-bc98-ea2a463ad323 for ctc : 1','2026-01-14 11:53:37','2026-01-14 11:53:37',NULL),
	 (4,'33d0eb17-a534-4a0e-82ab-a637dfb54fdd','Collector logout successful','2026-01-14 11:54:29','2026-01-14 11:54:29',NULL),
	 (5,'a56cbd18-6b36-41d3-acac-40e5c0ca94cf','Login successful','2026-01-14 11:54:42','2026-01-14 11:54:42',NULL),
	 (5,'09d7cbbc-925c-4ada-b5e3-3c07deff3e69','QR code validated for ctc: 1 (Buyer: Collector B, Seller: Collector A)','2026-01-14 11:55:09','2026-01-14 11:55:09',NULL),
	 (5,'f9c32215-1590-4b27-a012-4a3ad0bbbe0a','Collector logout successful','2026-01-14 15:14:51','2026-01-14 15:14:51',NULL),
	 (4,'179c9484-7807-4738-b200-e8555b66c248','Login successful','2026-01-14 15:15:06','2026-01-14 15:15:06',NULL),
	 (4,'89873360-600b-4d64-bf11-f14e2ab86979','Sell to exporter: Exporter A, Order ID: 7, Weight: 150 kg','2026-01-14 15:16:33','2026-01-14 15:16:33',NULL),
	 (4,'8838ccb4-a910-4e3b-bb82-cedae9f96c42','Collector logout successful','2026-01-14 15:16:53','2026-01-14 15:16:53',NULL);
INSERT INTO public.member_log_ms (member_id,member_log_uuid,member_log_notes,created_at,updated_at,deleted_at) VALUES
	 (6,'36c8897f-ca97-4b89-ac01-1f88e0459cca','Login successful','2026-01-14 15:17:01','2026-01-14 15:17:01',NULL),
	 (6,'42ec47ae-d96e-4542-b04e-975ea41c8192','Exporter insert truck in proof, order id: 7','2026-01-14 15:40:11','2026-01-14 15:40:11',NULL),
	 (6,'8cef34e3-60e4-42eb-861e-01b516b6be85','Exporter insert truck out proof, order id: 7','2026-01-14 15:43:53','2026-01-14 15:43:53',NULL),
	 (6,'81ec355f-f6b3-41be-908f-180de8d98090','Exporter update truck out proof, order id: 7','2026-01-14 15:46:27','2026-01-14 15:46:27',NULL),
	 (6,'048f968e-4228-4c4b-8a4c-0ccaf8e9a1e0','Exporter update truck out proof, order id: 7','2026-01-14 15:47:06','2026-01-14 15:47:06',NULL),
	 (6,'7f25818a-2c14-4e05-b139-387e5c3f2526','Exporter update truck out proof, order id: 7','2026-01-14 15:47:36','2026-01-14 15:47:36',NULL),
	 (6,'f50604de-b64d-4667-a24c-c6df8b2c76a2','Exporter update truck out proof, order id: 7','2026-01-14 15:48:47','2026-01-14 15:48:47',NULL),
	 (6,'8a428772-91be-4de0-9173-e4741d52c991','Exporter update truck out proof, order id: 7','2026-01-14 15:55:49','2026-01-14 15:55:49',NULL),
	 (6,'1eaebf90-f30d-4e86-9534-f79b191c48c3','Exporter update truck out proof, order id: 7','2026-01-14 15:56:04','2026-01-14 15:56:04',NULL),
	 (6,'0bcac618-866b-4085-8ec1-5d6b6d83a126','Exporter update truck out proof, order id: 7','2026-01-14 15:57:16','2026-01-14 15:57:16',NULL);
INSERT INTO public.member_log_ms (member_id,member_log_uuid,member_log_notes,created_at,updated_at,deleted_at) VALUES
	 (6,'fd054776-ec13-470f-9235-9b638ab8034a','Exporter update truck out proof, order id: 7','2026-01-14 15:57:50','2026-01-14 15:57:50',NULL),
	 (6,'605fcadd-8959-4157-9836-b5c7f59f9121','Exporter update truck out proof, order id: 7','2026-01-14 15:59:55','2026-01-14 15:59:55',NULL),
	 (6,'19d7fd1d-7b54-4337-80ec-514462e12911','Exporter update truck out proof, order id: 7','2026-01-14 16:00:24','2026-01-14 16:00:24',NULL),
	 (6,'fdee569c-c023-47da-a2d0-b44f693446c2','Exporter update truck out proof, order id: 7','2026-01-14 16:01:27','2026-01-14 16:01:27',NULL),
	 (6,'ac7ee3d6-7e62-4331-8894-afaf967171b0','Exporter update truck out proof, order id: 7','2026-01-14 16:02:57','2026-01-14 16:02:57',NULL),
	 (6,'2ba842dc-e757-478d-b9af-219427ed06ed','Exporter update truck out proof, order id: 7','2026-01-14 16:03:52','2026-01-14 16:03:52',NULL),
	 (6,'e063653a-8c68-49a2-80ac-63ac86bdcbeb','Exporter update truck out proof, order id: 7','2026-01-14 16:04:04','2026-01-14 16:04:04',NULL),
	 (6,'1b192c3b-8342-40b5-af56-6595e8e00d13','Exporter update truck out proof, order id: 7','2026-01-14 16:08:58','2026-01-14 16:08:58',NULL),
	 (6,'44c28cb8-f3b2-4b71-a485-23cd74518976','Exporter Logout successful','2026-01-14 16:25:29','2026-01-14 16:25:29',NULL),
	 (4,'2d1ecc59-4bed-4670-a591-c8638cf95ee3','Login successful','2026-01-14 16:25:41','2026-01-14 16:25:41',NULL);
INSERT INTO public.member_log_ms (member_id,member_log_uuid,member_log_notes,created_at,updated_at,deleted_at) VALUES
	 (4,'a6c95b6c-6f5d-43ca-866b-b885f9971b47','Generate QR code for order acceptance: 91ddbd24-68ff-40ac-8fd7-1ca5dae267e9 for order: 7','2026-01-14 16:25:48','2026-01-14 16:25:48',NULL),
	 (4,'5d60baf2-8e00-42f7-a57c-4e3d0ed0bc44','Collector logout successful','2026-01-14 16:25:59','2026-01-14 16:25:59',NULL),
	 (6,'cb3824e6-9420-4b16-b735-e08dab172014','Login successful','2026-01-14 16:26:22','2026-01-14 16:26:22',NULL),
	 (6,'6f314514-c880-4668-9a6e-75981dae70e2','Exporter scan QR code with order id: 7','2026-01-14 16:26:26','2026-01-14 16:26:26',NULL);
INSERT INTO public.member_ms (member_role_id,gender_id,member_uuid,member_email,member_password,member_name,member_nik,member_phone,member_active,created_at,updated_at,deleted_at,member_has_phone,member_type_id) VALUES
	 (1,1,'6312f6f5-9bdf-49ec-8d77-c0ff7620050c','f1@mail.com','$2y$10$pQsyA2tyNU8AzMT1eY46lOWX.jl6s26xo0YvUDbFnP2BMi8HJykni','FarmerA','3201014509010001','084123978432',true,'2026-01-13 14:01:34','2026-01-13 14:01:34',NULL,true,0),
	 (1,2,'dc7b0363-5a77-4131-a9ee-64f5026e6d73','f2@mail.com','$2y$10$DG6WTIMWLSK9gcgNAE7FU.wpUFd5XzxyJVIu4FcktEioH1Ce0pgBC','Farmer B','3273055209020002','089231782112',true,'2026-01-13 14:02:22','2026-01-13 14:02:22',NULL,true,0),
	 (1,1,'08235c2d-359a-4514-9b0f-ac57102dc137','f3@mail.com','$2y$10$rt49Zf6FfU/Le4euIE14E.ONKyVsm7sHqhIpz0OR4AOfvLDWWdBBK','Farmer 3','3174016109030003','085637241232',true,'2026-01-13 14:03:12','2026-01-13 14:03:12',NULL,true,0),
	 (2,2,'ac2ed835-d96b-4bcf-b3fc-7ef330731797','c1@mail.com','$2y$10$6s8QRoBoVtZDpQXUQWgqpuVOUZEFsqTarZ2AqiWDJRGvF6O/vclUG','Collector A','3374065709040004','081236218321',true,'2026-01-13 14:04:32','2026-01-13 14:04:32',NULL,true,0),
	 (2,1,'3771a7b5-dcd2-4212-b772-2b619477df73','c2@mail.com','$2y$10$c9HZ2jssRn5vx/zU2C.uYOO/Pfh665Pm.prAhQEUBGCFA0IJ0HjQW','Collector B','3515124809050005','081437219841',true,'2026-01-13 14:05:25','2026-01-13 14:05:25',NULL,true,0),
	 (3,0,'898abf37-ea60-4a61-acaa-088ad60addf4','e1@mail.com','$2y$10$yD84zwGq5kdiKhOSOb85IeencNabZhc.tpZ81qyDXo8cWi4AvvFR6','Exporter A','','081237892131',true,'2026-01-13 14:06:03','2026-01-13 14:06:03',NULL,true,2),
	 (4,2,'e5ce51e5-4690-42ed-9517-f6479b4c5158','b1@mail.com','$2y$10$zDZ1Y.kDhxD4Wt2WHZaDrOoQoUCEDk21y2yMrW.EBJsV9syXCCxiy','Buyer A','3671085909060006','081263711211',true,'2026-01-13 14:07:02','2026-01-13 14:07:02',NULL,true,3);
INSERT INTO public.member_role_lang_lt (member_role_id,language_id,member_role_lang_uuid,member_role_lang_title,created_at,updated_at,deleted_at) VALUES
	 (1,1,'110e313d-43a2-4c42-adda-4cc6970aba94','Farmer','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,2,'0afdd350-fec6-441e-969a-e877eee112ec','Petani','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,1,'49de4393-6cba-4da7-a83e-308f6696d953','Collector','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,2,'23b5503a-99d2-4fa4-8194-613737402713','Pengepul','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,1,'2bdefe3d-e169-4f36-b8cd-a1e4b8dbaeb7','Exporter','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,2,'cc90d9a2-45da-44cb-9621-1531e86f9c92','Exportir','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (4,1,'b3d73c8d-d7c6-4859-8ada-cff75ea686ed','Buyer','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (4,2,'b37edb1d-dab9-4f6d-9376-54b7873b48e2','Pembeli','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.member_role_ms (member_role_uuid,member_role_code,member_role_order,member_role_show,created_at,updated_at,deleted_at) VALUES
	 ('51d28381-ead2-44cd-ae42-8b32bd8d5cd0','farmer',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('553e9cff-f2f0-4dc6-b4a5-7e877e55652d','collector',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('0d24b336-13b2-47f5-8244-56ab5004c5a9','exporter',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('868fff1b-5a75-4b38-adde-d0cdd16622d6','buyer',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.member_token_trs (member_id,member_token_uuid,member_token_expired,created_at,updated_at,deleted_at) VALUES
	 (5,'91ce47f6-ce46-4b58-965d-42d33fa3919b','2026-01-14 14:46:03','2026-01-13 14:46:03','2026-01-13 14:46:03',NULL),
	 (5,'69c667f9-6bec-46c3-b53d-1a5a913d4b52','2026-01-15 11:54:42','2026-01-14 11:54:42','2026-01-14 11:54:42',NULL),
	 (6,'40e41e0c-e8fc-4f5e-8565-32865e7a9777','2026-01-15 16:26:22','2026-01-14 16:26:22','2026-01-14 16:26:22',NULL);
INSERT INTO public.member_type_lang_lt (member_type_id,language_id,member_type_lang_uuid,member_type_lang_title,created_at,updated_at,deleted_at) VALUES
	 (1,1,'93da6780-5356-4e4c-a9d5-0bfc025e3b18','Individual','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,2,'78ec56f2-4cfa-4e3b-b4f4-99480e5600db','Individu','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,1,'d3b30fca-e9ab-44e9-9904-36f2dda998b1','Company','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,2,'47ece52b-342f-4e6f-9acc-0c4b17e7271c','Perusahaan','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,1,'512b7f8f-ba7a-448a-aadf-7904388a9bb5','Trader','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,2,'55780c47-2add-43b6-884c-70098dce4d9b','Pedagang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.member_type_ms (member_role_id,member_type_uuid,member_type_code,member_type_order,member_type_show,created_at,updated_at,deleted_at) VALUES
	 (3,'602ab447-44b4-4ecc-8b3b-1070e32209d2','individual',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,'fb7cdf03-6841-4382-be55-2ec809fe8b68','company',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (4,'d00e7f5b-1578-44cd-a057-21efbe18c1f1','trader',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.migrations ("version","class","group","namespace","time",batch) VALUES
	 ('2024-07-22-102743','App\\Database\\Migrations\\InitialDatabase','default','App',1768287449,1),
	 ('2025-08-19-071727','App\\Database\\Migrations\\Phase2','default','App',1768287449,1),
	 ('2025-08-19-080851','App\\Database\\Migrations\\UpdateAdminLevelMs','default','App',1768287449,1),
	 ('2025-08-19-080935','App\\Database\\Migrations\\UpdateMemberRoleMs','default','App',1768287449,1),
	 ('2025-08-19-080948','App\\Database\\Migrations\\UpdateGenderMs','default','App',1768287449,1),
	 ('2025-08-19-081304','App\\Database\\Migrations\\UpdateMemberMs','default','App',1768287449,1),
	 ('2025-08-22-100231','App\\Database\\Migrations\\AddRegencyId','default','App',1768287449,1),
	 ('2025-08-25-121215','App\\Database\\Migrations\\UpdateOrderMs','default','App',1768287449,1),
	 ('2025-10-01-081043','App\\Database\\Migrations\\UpdateProofTitle','default','App',1768287449,1),
	 ('2025-10-27-083137','App\\Database\\Migrations\\CtcMs','default','App',1768287449,1);
INSERT INTO public.migrations ("version","class","group","namespace","time",batch) VALUES
	 ('2025-10-30-082835','App\\Database\\Migrations\\UpdateOrderLogMs','default','App',1768287449,1),
	 ('2025-11-03-045104','App\\Database\\Migrations\\AddCtcTrackTrs','default','App',1768287449,1),
	 ('2025-12-19-043720','App\\Database\\Migrations\\OrderVerification','default','App',1768287449,1),
	 ('2025-12-22-084021','App\\Database\\Migrations\\CtcTrackWeight','default','App',1768287449,1),
	 ('2025-12-24-064103','App\\Database\\Migrations\\AddOrderTrackTrs','default','App',1768287449,1),
	 ('2026-01-13-060756','App\\Database\\Migrations\\AddOriginalWeight','default','App',1768287449,1);
INSERT INTO public.order_approval_ms (order_id,order_approval_uuid,order_approval_status,order_approval_expired,created_at,updated_at,deleted_at,ctc_id) VALUES
	 (1,'1707a3cb-c717-4bc6-b2ed-b1b38f756bb1',1,'2026-01-13 14:29:43','2026-01-13 14:14:43','2026-01-13 14:16:34',NULL,0),
	 (2,'2ecfb857-ecc5-4d67-9667-533254ab2b94',1,'2026-01-13 14:30:10','2026-01-13 14:15:10','2026-01-13 14:16:47',NULL,0),
	 (3,'47820e2e-9945-44c2-8b43-6afbaeeda38c',1,'2026-01-13 14:30:29','2026-01-13 14:15:29','2026-01-13 14:16:56',NULL,0),
	 (0,'588eeff4-fde9-4c45-bc98-ea2a463ad323',1,'2026-01-14 12:08:37','2026-01-14 11:53:37','2026-01-14 11:55:09',NULL,1),
	 (7,'91ddbd24-68ff-40ac-8fd7-1ca5dae267e9',1,'2026-01-14 16:40:48','2026-01-14 16:25:48','2026-01-14 16:26:26',NULL,0);
INSERT INTO public.order_buyer_ms (order_id,member_id,order_buyer_uuid,created_at,updated_at,deleted_at) VALUES
	 (1,4,'91884e7f-c8cd-49a7-87c1-95b2a29c4641','2026-01-13 14:11:17','2026-01-13 14:11:17',NULL),
	 (2,4,'c9c1e20e-2641-45fa-a4a5-9f3d273a04f4','2026-01-13 14:13:07','2026-01-13 14:13:07',NULL),
	 (3,4,'8032b37e-516e-4215-9aac-18e7defe8e67','2026-01-13 14:13:59','2026-01-13 14:13:59',NULL),
	 (4,5,'282a4675-ec49-4ba0-8444-ae1d24dd726d','2026-01-13 14:45:26','2026-01-13 14:45:26',NULL),
	 (5,5,'14edd5ea-d982-438a-ab2e-64b24948df10','2026-01-13 14:45:26','2026-01-13 14:45:26',NULL),
	 (6,5,'706f9b4f-cb77-4553-9b3f-63e5becbea84','2026-01-13 14:45:26','2026-01-13 14:45:26',NULL),
	 (7,6,'7fa4709b-9ca9-4b9f-8ce4-56db3e780ce9','2026-01-14 15:16:23','2026-01-14 15:16:23',NULL);
INSERT INTO public.order_composition_ms (order_id,member_id,order_composition_uuid,order_composition_weight,created_at,updated_at,deleted_at,order_composition_original_weight) VALUES
	 (7,1,'466dfa05-725e-42a1-a320-2504e96ab769',100.0,'2026-01-14 15:16:23','2026-01-14 16:04:04',NULL,100.0),
	 (7,2,'45928035-2fa4-415b-a4e0-04a7c9c0aac9',50.0,'2026-01-14 15:16:23','2026-01-14 16:04:04',NULL,50.0);
INSERT INTO public.order_log_ms (order_id,order_log_uuid,order_log_writer,order_log_writer_type,order_log_text,created_at,updated_at,deleted_at,ctc_id) VALUES
	 (1,'1ef3d701-ed84-4ffb-bc37-78899acb2c37','Collector A','collector','Collector create new order from Farmer: FarmerA, Weight: 1000.00 kg','2026-01-13 14:11:17','2026-01-13 14:11:17',NULL,0),
	 (2,'e570decc-bea6-4003-98b2-f4149622b480','Collector A','collector','Collector create new order from Farmer: Farmer B, Weight: 1100.00 kg','2026-01-13 14:13:07','2026-01-13 14:13:07',NULL,0),
	 (3,'bd1da805-6ea4-48fa-9b6a-e9033eafd5b5','Collector A','collector','Collector create new order from Farmer: Farmer 3, Weight: 1200.00 kg','2026-01-13 14:13:59','2026-01-13 14:13:59',NULL,0),
	 (1,'4c8cac14-84fb-4a7e-b9d6-88d2612b553d','FarmerA','farmer','Generate QR code for order acceptance: 1707a3cb-c717-4bc6-b2ed-b1b38f756bb1','2026-01-13 14:14:43','2026-01-13 14:14:43',NULL,0),
	 (2,'84f85f18-bec7-4bca-9bf4-c9441aec08a7','Farmer B','farmer','Generate QR code for order acceptance: 2ecfb857-ecc5-4d67-9667-533254ab2b94','2026-01-13 14:15:10','2026-01-13 14:15:10',NULL,0),
	 (3,'0bd684ef-eaa7-421d-8385-8075ff257262','Farmer 3','farmer','Generate QR code for order acceptance: 47820e2e-9945-44c2-8b43-6afbaeeda38c','2026-01-13 14:15:29','2026-01-13 14:15:29',NULL,0),
	 (1,'eddfcb68-4021-4edb-b38a-37c5c92f3116','Collector A','collector','QR code validated for order acceptance. Buyer: Collector A, Seller: FarmerA','2026-01-13 14:16:34','2026-01-13 14:16:34',NULL,0),
	 (2,'4a79ef5b-7ca3-482c-a860-d1fd85584920','Collector A','collector','QR code validated for order acceptance. Buyer: Collector A, Seller: Farmer B','2026-01-13 14:16:47','2026-01-13 14:16:47',NULL,0),
	 (3,'5e015594-c882-407e-91d4-b8edc52c90d5','Collector A','collector','QR code validated for order acceptance. Buyer: Collector A, Seller: Farmer 3','2026-01-13 14:16:56','2026-01-13 14:16:56',NULL,0),
	 (0,'c397ac40-8311-4074-8077-7a2ad57ba031','Collector A','collector','Collector sell to collector, buyer: Collector B','2026-01-13 14:45:28','2026-01-13 14:45:28',NULL,1);
INSERT INTO public.order_log_ms (order_id,order_log_uuid,order_log_writer,order_log_writer_type,order_log_text,created_at,updated_at,deleted_at,ctc_id) VALUES
	 (0,'800d143c-7d59-4f35-8915-6658ca0e2f0f','Collector B','collector','Collector insert truck in proof','2026-01-13 14:48:17','2026-01-13 14:48:17',NULL,1),
	 (0,'a78febf5-831a-4684-95d5-2fdc08e6e5bb','Collector B','collector','Collector insert truck out proof','2026-01-13 15:28:56','2026-01-13 15:28:56',NULL,1),
	 (0,'038f7cf2-35db-4579-8e2e-3a10c4aba8a1','Collector B','collector','Collector Update truck out proof','2026-01-13 16:45:32','2026-01-13 16:45:32',NULL,1),
	 (0,'7311ecaa-2869-4ac9-b255-abdf49fa2077','Collector B','collector','Collector Update truck out proof','2026-01-13 16:45:50','2026-01-13 16:45:50',NULL,1),
	 (0,'a7a47b28-bfd8-40de-91d9-32503afb0e62','Collector B','collector','Collector Update truck out proof','2026-01-13 16:55:32','2026-01-13 16:55:32',NULL,1),
	 (0,'516a3cf3-9568-465e-a8ea-e8815c47d75c','Collector B','collector','Collector Update truck out proof','2026-01-14 11:01:05','2026-01-14 11:01:05',NULL,1),
	 (0,'be25bbb8-4f88-4659-b99c-5d270010499b','Collector B','collector','Collector Update truck out proof','2026-01-14 11:01:36','2026-01-14 11:01:36',NULL,1),
	 (0,'15ab521b-9db0-4184-a5de-663e106fea8e','Collector B','collector','Collector Update truck out proof','2026-01-14 11:03:44','2026-01-14 11:03:44',NULL,1),
	 (0,'593a08cb-a338-4d0e-ac96-035e7c139235','Collector B','collector','Collector Update truck out proof','2026-01-14 11:04:02','2026-01-14 11:04:02',NULL,1),
	 (0,'572927a7-4981-4345-9cc5-b7dbc86833bc','Collector B','collector','Collector Update truck out proof','2026-01-14 11:04:52','2026-01-14 11:04:52',NULL,1);
INSERT INTO public.order_log_ms (order_id,order_log_uuid,order_log_writer,order_log_writer_type,order_log_text,created_at,updated_at,deleted_at,ctc_id) VALUES
	 (0,'b1fa4730-3223-467d-af18-94ade4326ea2','Collector B','collector','Collector Update truck out proof','2026-01-14 11:04:57','2026-01-14 11:04:57',NULL,1),
	 (0,'b38a3b57-1718-4558-b541-3f12c3606866','Collector B','collector','Collector Update truck out proof','2026-01-14 11:05:04','2026-01-14 11:05:04',NULL,1),
	 (0,'1b87a7de-a29a-4a9d-9d60-65c797893a97','Collector B','collector','Collector Update truck out proof','2026-01-14 11:08:22','2026-01-14 11:08:22',NULL,1),
	 (0,'bcca9e8e-39ea-444b-a48b-9e655818bcf0','Collector B','collector','Collector Update truck out proof','2026-01-14 11:08:57','2026-01-14 11:08:57',NULL,1),
	 (0,'2cc27fde-bc10-4b50-93bf-6373f9b16031','Collector B','collector','Collector Update truck out proof','2026-01-14 11:10:48','2026-01-14 11:10:48',NULL,1),
	 (0,'f9bf5803-48e3-4826-b3d6-9709103ca2c0','Collector B','collector','Collector Update truck out proof','2026-01-14 11:10:54','2026-01-14 11:10:54',NULL,1),
	 (0,'ee042ede-6f4a-4279-976e-3255e673a0a2','Collector B','collector','Collector Update truck out proof','2026-01-14 11:12:48','2026-01-14 11:12:48',NULL,1),
	 (0,'24ba9b53-a54f-45dd-bd1e-bc9ad5cad4fd','Collector B','collector','Collector Update truck out proof','2026-01-14 11:13:37','2026-01-14 11:13:37',NULL,1),
	 (0,'c84af749-a9d2-4f58-9432-e91fafa09669','Collector B','collector','Collector Update truck out proof','2026-01-14 11:13:51','2026-01-14 11:13:51',NULL,1),
	 (0,'e9744015-cbb0-40f4-9e3b-8c356dc973e3','Collector A','collector','Generate QR code for order acceptance for collector: 588eeff4-fde9-4c45-bc98-ea2a463ad323','2026-01-14 11:53:37','2026-01-14 11:53:37',NULL,1);
INSERT INTO public.order_log_ms (order_id,order_log_uuid,order_log_writer,order_log_writer_type,order_log_text,created_at,updated_at,deleted_at,ctc_id) VALUES
	 (0,'d1242268-3a81-4cdd-9369-3b399fa1f28c','Collector B','collector','Collector validated QR code for order acceptance. Buyer: Collector B, Seller: Collector A','2026-01-14 11:55:09','2026-01-14 11:55:09',NULL,1),
	 (7,'1752e09d-b19f-4c27-ad2d-cdcde18869fb','Collector A','collector','Collector sell to exporter, buyer: Exporter A','2026-01-14 15:16:33','2026-01-14 15:16:33',NULL,0),
	 (7,'811c263e-879a-4237-8b00-03f891a9fbc2','Exporter A','exporter','Exporter insert truck in proof','2026-01-14 15:40:11','2026-01-14 15:40:11',NULL,0),
	 (7,'05595dad-1858-497f-8f35-9115cc52270b','Exporter A','exporter','Exporter insert truck out proof','2026-01-14 15:43:53','2026-01-14 15:43:53',NULL,0),
	 (7,'8c65883d-5396-49f4-8b7a-25a4cd28eace','Exporter A','exporter','Exporter update truck out proof','2026-01-14 15:46:27','2026-01-14 15:46:27',NULL,0),
	 (7,'33a875b0-4e8d-46b0-b357-5653faa14fe7','Exporter A','exporter','Exporter update truck out proof','2026-01-14 15:47:06','2026-01-14 15:47:06',NULL,0),
	 (7,'b003a7b2-039e-4ffb-af4a-1c1abca176e8','Exporter A','exporter','Exporter update truck out proof','2026-01-14 15:47:36','2026-01-14 15:47:36',NULL,0),
	 (7,'83e0dff0-17a0-4e19-9532-4f47c3925181','Exporter A','exporter','Exporter update truck out proof','2026-01-14 15:48:47','2026-01-14 15:48:47',NULL,0),
	 (7,'53c1ac67-4f8c-4713-ab1c-ce78e2f8a8ec','Exporter A','exporter','Exporter update truck out proof','2026-01-14 15:55:49','2026-01-14 15:55:49',NULL,0),
	 (7,'af27dde9-2097-4912-93d9-f3b85080d8a8','Exporter A','exporter','Exporter update truck out proof','2026-01-14 15:56:04','2026-01-14 15:56:04',NULL,0);
INSERT INTO public.order_log_ms (order_id,order_log_uuid,order_log_writer,order_log_writer_type,order_log_text,created_at,updated_at,deleted_at,ctc_id) VALUES
	 (7,'a74ebfd6-3b99-4e39-a69d-128d17bb8db8','Exporter A','exporter','Exporter update truck out proof','2026-01-14 15:57:16','2026-01-14 15:57:16',NULL,0),
	 (7,'d00086ea-8921-4019-a414-2b5fcf50c9c0','Exporter A','exporter','Exporter update truck out proof','2026-01-14 15:57:50','2026-01-14 15:57:50',NULL,0),
	 (7,'ea59dcea-ee19-4f59-b2ed-e785625c9690','Exporter A','exporter','Exporter update truck out proof','2026-01-14 15:59:55','2026-01-14 15:59:55',NULL,0),
	 (7,'d84cf68d-0886-42f3-8183-a5005ef84279','Exporter A','exporter','Exporter update truck out proof','2026-01-14 16:00:24','2026-01-14 16:00:24',NULL,0),
	 (7,'bf36b591-797c-488e-9aa9-39bfd26dc991','Exporter A','exporter','Exporter update truck out proof','2026-01-14 16:01:27','2026-01-14 16:01:27',NULL,0),
	 (7,'8e02e0e9-2f25-469a-abbc-43b979d74b9d','Exporter A','exporter','Exporter update truck out proof','2026-01-14 16:02:57','2026-01-14 16:02:57',NULL,0),
	 (7,'4b61914e-e320-478a-86de-aeecca3bf25d','Exporter A','exporter','Exporter update truck out proof','2026-01-14 16:03:52','2026-01-14 16:03:52',NULL,0),
	 (7,'c684f93c-53c0-4f00-be36-77243895e6b3','Exporter A','exporter','Exporter update truck out proof','2026-01-14 16:04:04','2026-01-14 16:04:04',NULL,0),
	 (7,'ec36e8ed-52c7-46a3-acfb-1523010ac9fd','Exporter A','exporter','Exporter update truck out proof','2026-01-14 16:08:58','2026-01-14 16:08:58',NULL,0),
	 (7,'e678731a-c773-4fd2-9280-cff010ceb331','Collector A','collector','Generate QR code for order acceptance for exporter: 91ddbd24-68ff-40ac-8fd7-1ca5dae267e9','2026-01-14 16:25:48','2026-01-14 16:25:48',NULL,0);
INSERT INTO public.order_log_ms (order_id,order_log_uuid,order_log_writer,order_log_writer_type,order_log_text,created_at,updated_at,deleted_at,ctc_id) VALUES
	 (7,'82f6745b-5023-4fdd-96f6-27589d3d9cd6','Exporter A','exporter','Exporter validated QR code for order acceptance. Buyer: Exporter A, seller: Collector A','2026-01-14 16:26:26','2026-01-14 16:26:26',NULL,0);
INSERT INTO public.order_mapbox_ms (order_id,order_mapbox_uuid,order_mapbox_longitude,order_mapbox_latitude,order_mapbox_json,order_mapbox_address_name,order_mapbox_address_street_name,order_mapbox_address_number,order_mapbox_street_name,order_mapbox_neighborhood_name,order_mapbox_postcode,order_mapbox_place_name,order_mapbox_district_name,order_mapbox_region_name,order_mapbox_country_name,created_at,updated_at,deleted_at) VALUES
	 (1,'acf3bbf6-e1a8-473c-8274-aae185ff9b89',106.62214929084,-6.2962554649139,'{"type":"FeatureCollection","features":[{"type":"Feature","id":"dXJuOm1ieHBsYzpKMjVu","geometry":{"type":"Point","coordinates":[106.633417,-6.29847]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpKMjVu","feature_type":"postcode","full_address":"15339, Tangerang, Banten, Indonesia","name":"15339","name_preferred":"15339","coordinates":{"longitude":106.633417,"latitude":-6.29847},"place_formatted":"Tangerang, Banten, Indonesia","bbox":[106.620222,-6.30777,106.646638,-6.28916],"context":{"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBZXlLWnc","name":"Pagedangan"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpOa2hu","name":"Tangerang","wikidata_id":"Q10127"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBWVJu","name":"Banten","wikidata_id":"Q3540","region_code":"BT","region_code_full":"ID-BT"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"postcode":{"mapbox_id":"dXJuOm1ieHBsYzpKMjVu","name":"15339"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBZXlLWnc","geometry":{"type":"Point","coordinates":[106.633415,-6.29847]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBZXlLWnc","feature_type":"locality","full_address":"Pagedangan, Tangerang, Banten, Indonesia","name":"Pagedangan","name_preferred":"Pagedangan","coordinates":{"longitude":106.633415,"latitude":-6.29847},"place_formatted":"Tangerang, Banten, Indonesia","bbox":[106.574036,-6.348234,106.65752,-6.246047],"context":{"place":{"mapbox_id":"dXJuOm1ieHBsYzpOa2hu","name":"Tangerang","wikidata_id":"Q10127"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBWVJu","name":"Banten","wikidata_id":"Q3540","region_code":"BT","region_code_full":"ID-BT"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBZXlLWnc","name":"Pagedangan"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpOa2hu","geometry":{"type":"Point","coordinates":[106.63821,-6.177955]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpOa2hu","feature_type":"place","full_address":"Tangerang, Banten, Indonesia","name":"Tangerang","name_preferred":"Tangerang","coordinates":{"longitude":106.63821,"latitude":-6.177955},"place_formatted":"Banten, Indonesia","bbox":[106.339279,-6.362826,106.748612,-5.973096],"context":{"region":{"mapbox_id":"dXJuOm1ieHBsYzpBWVJu","name":"Banten","wikidata_id":"Q3540","region_code":"BT","region_code_full":"ID-BT"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpOa2hu","name":"Tangerang","wikidata_id":"Q10127"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBWVJu","geometry":{"type":"Point","coordinates":[106.151808,-6.116966]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBWVJu","feature_type":"region","full_address":"Banten, Indonesia","name":"Banten","name_preferred":"Banten","coordinates":{"longitude":106.151808,"latitude":-6.116966},"place_formatted":"Indonesia","bbox":[105.004454,-7.10254,106.7799,-5.707169],"context":{"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBWVJu","name":"Banten","region_code":"BT","region_code_full":"ID-BT","wikidata_id":"Q3540"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpJbWM","geometry":{"type":"Point","coordinates":[106.827216,-6.175554]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","feature_type":"country","full_address":"Indonesia","name":"Indonesia","name_preferred":"Indonesia","coordinates":{"longitude":106.827216,"latitude":-6.175554},"bbox":[94.915567,-11.092338,141.022151,6.160877],"context":{"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","country_code":"ID","country_code_alpha_3":"IDN","wikidata_id":"Q252"}}}}],"attribution":"NOTICE: © 2026 Mapbox and its suppliers. All rights reserved. Use of this data is subject to the Mapbox Terms of Service (https://www.mapbox.com/about/maps/). This response and the information it contains may not be retained."}','','','','','','15339','Tangerang','','Banten','Indonesia','2026-01-13 14:11:17','2026-01-13 14:11:17',NULL),
	 (2,'c4b237a5-a533-43bc-bd39-7d3dc68975bd',106.62214929084,-6.2962554649139,'','','','','','','15339','Tangerang','','Banten','Indonesia','2026-01-13 14:13:07','2026-01-13 14:13:07',NULL),
	 (3,'fc24fbb4-3499-4c7a-acd6-8931d0fe740a',106.62214929084,-6.2962554649139,'','','','','','','15339','Tangerang','','Banten','Indonesia','2026-01-13 14:13:59','2026-01-13 14:13:59',NULL),
	 (7,'111efabe-b195-4200-ba55-9ede7e054f9d',106.62215002573,-6.2962601163372,'{"type":"FeatureCollection","features":[{"type":"Feature","id":"dXJuOm1ieHBsYzpKMjVu","geometry":{"type":"Point","coordinates":[106.633417,-6.29847]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpKMjVu","feature_type":"postcode","full_address":"15339, Tangerang, Banten, Indonesia","name":"15339","name_preferred":"15339","coordinates":{"longitude":106.633417,"latitude":-6.29847},"place_formatted":"Tangerang, Banten, Indonesia","bbox":[106.620222,-6.30777,106.646638,-6.28916],"context":{"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBZXlLWnc","name":"Pagedangan"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpOa2hu","name":"Tangerang","wikidata_id":"Q10127"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBWVJu","name":"Banten","wikidata_id":"Q3540","region_code":"BT","region_code_full":"ID-BT"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"postcode":{"mapbox_id":"dXJuOm1ieHBsYzpKMjVu","name":"15339"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBZXlLWnc","geometry":{"type":"Point","coordinates":[106.633415,-6.29847]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBZXlLWnc","feature_type":"locality","full_address":"Pagedangan, Tangerang, Banten, Indonesia","name":"Pagedangan","name_preferred":"Pagedangan","coordinates":{"longitude":106.633415,"latitude":-6.29847},"place_formatted":"Tangerang, Banten, Indonesia","bbox":[106.574036,-6.348234,106.65752,-6.246047],"context":{"place":{"mapbox_id":"dXJuOm1ieHBsYzpOa2hu","name":"Tangerang","wikidata_id":"Q10127"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBWVJu","name":"Banten","wikidata_id":"Q3540","region_code":"BT","region_code_full":"ID-BT"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBZXlLWnc","name":"Pagedangan"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpOa2hu","geometry":{"type":"Point","coordinates":[106.63821,-6.177955]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpOa2hu","feature_type":"place","full_address":"Tangerang, Banten, Indonesia","name":"Tangerang","name_preferred":"Tangerang","coordinates":{"longitude":106.63821,"latitude":-6.177955},"place_formatted":"Banten, Indonesia","bbox":[106.339279,-6.362826,106.748612,-5.973096],"context":{"region":{"mapbox_id":"dXJuOm1ieHBsYzpBWVJu","name":"Banten","wikidata_id":"Q3540","region_code":"BT","region_code_full":"ID-BT"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpOa2hu","name":"Tangerang","wikidata_id":"Q10127"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBWVJu","geometry":{"type":"Point","coordinates":[106.151808,-6.116966]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBWVJu","feature_type":"region","full_address":"Banten, Indonesia","name":"Banten","name_preferred":"Banten","coordinates":{"longitude":106.151808,"latitude":-6.116966},"place_formatted":"Indonesia","bbox":[105.004454,-7.10254,106.7799,-5.707169],"context":{"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBWVJu","name":"Banten","region_code":"BT","region_code_full":"ID-BT","wikidata_id":"Q3540"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpJbWM","geometry":{"type":"Point","coordinates":[106.827216,-6.175554]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","feature_type":"country","full_address":"Indonesia","name":"Indonesia","name_preferred":"Indonesia","coordinates":{"longitude":106.827216,"latitude":-6.175554},"bbox":[94.915567,-11.092338,141.022151,6.160877],"context":{"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","country_code":"ID","country_code_alpha_3":"IDN","wikidata_id":"Q252"}}}}],"attribution":"NOTICE: © 2026 Mapbox and its suppliers. All rights reserved. Use of this data is subject to the Mapbox Terms of Service (https://www.mapbox.com/about/maps/). This response and the information it contains may not be retained."}','','','','','','15339','Tangerang','','Banten','Indonesia','2026-01-14 15:16:23','2026-01-14 15:16:23',NULL),
	 (7,'5118468e-f0f3-429a-a568-07ac1ae71df2',106.62215002573,-6.2962601163372,'','','','','','','15339','Tangerang','','Banten','Indonesia','2026-01-14 15:40:10','2026-01-14 15:40:10',NULL),
	 (7,'a53340d6-671c-42b8-8c73-45cb55f6dfd3',106.62215002573,-6.2962601163372,'','','','','','','15339','Tangerang','','Banten','Indonesia','2026-01-14 15:43:46','2026-01-14 15:43:46',NULL);
INSERT INTO public.order_ms (order_uuid,order_number,order_date,order_weight,order_weight_proof,order_item_proof,order_seller_proof,order_longitude,order_latitude,order_place_name,order_type,order_status,created_at,updated_at,deleted_at,order_remaining_weight,order_grade,order_triage,ctc_id,order_verification,order_original_weight) VALUES
	 ('330a761d-5186-4f28-a25b-0cff56b0122d',3,'2026-01-13',1200.0,'1768288434_4817f3be144cda6da07d.jpg','1768288434_a32b67c310c09bd6898f.jpg','1768288434_239890ec0a3e5a968e0f.jpg',106.62214929084,-6.2962554649139,'Tangerang',0,1,'2026-01-13 14:13:59','2026-01-13 14:45:26',NULL,1000.0,'',0.0,0,1,1200.0),
	 ('ec930cb4-d390-462c-bc6e-880a92cca271',1,'2026-01-14',150.0,'','','',106.62215002573,-6.2962601163372,'',0,1,'2026-01-14 15:16:23','2026-01-14 16:26:26',NULL,0.0,'',0.0,0,0,150.0),
	 ('60103038-fad4-4e49-b252-1b120bfd12f6',4,'2026-01-13',100.0,'','','',106.62214929084,-6.2962554649139,'',0,1,'2026-01-13 14:45:26','2026-01-14 11:55:09',NULL,100.0,'',0.0,1,0,100.0),
	 ('91f42aea-2646-459e-941e-27aa7d443edc',5,'2026-01-13',150.0,'','','',106.62214929084,-6.2962554649139,'',0,1,'2026-01-13 14:45:26','2026-01-14 11:55:09',NULL,150.0,'',0.0,1,0,150.0),
	 ('a23ea282-adf3-4868-9fac-6a6009aa11ac',6,'2026-01-13',200.0,'','','',106.62214929084,-6.2962554649139,'',0,1,'2026-01-13 14:45:26','2026-01-14 11:55:09',NULL,200.0,'',0.0,1,0,200.0),
	 ('67bcfa2a-5fdb-4106-9cdd-3558e535d622',1,'2026-01-13',1000.0,'1768288271_61409359530a97b3d009.jpg','1768288271_cf74bffb96063a406d1e.jpg','1768288271_3118ff614b6570cfa75a.jpg',106.62214929084,-6.2962554649139,'Tangerang',0,1,'2026-01-13 14:11:17','2026-01-14 15:16:23',NULL,800.0,'',0.0,0,1,1000.0),
	 ('e7821b99-10a4-4628-8af5-cafe68f62ea8',2,'2026-01-13',1100.0,'1768288382_635a63625d7a4ed71be0.jpg','1768288382_da7e0aa39dcff52a0573.jpg','1768288382_ab4c712fbec296b27490.jpg',106.62214929084,-6.2962554649139,'Tangerang',0,1,'2026-01-13 14:13:07','2026-01-14 15:16:23',NULL,900.0,'',0.0,0,1,1100.0);
INSERT INTO public.order_proof_ms (member_id,order_id,proof_id,order_proof_uuid,order_proof_image,created_at,updated_at,deleted_at,ctc_id) VALUES
	 (4,0,14,'77c5bd42-74ff-48d6-918f-b4d628f82acd','1768290326_0ce66da85101cb66bc66.jpg','2026-01-13 14:45:26','2026-01-13 14:45:26',NULL,1),
	 (4,0,15,'d1e63781-c038-427d-89ff-e112ffec8d14','1768290326_88dcfb32f06dcfec2f6e.jpg','2026-01-13 14:45:26','2026-01-13 14:45:26',NULL,1),
	 (4,0,16,'f241e856-e51d-4b6c-813f-8eb9c96f336d','1768290326_f96faf7c92095eaa79e0.jpg','2026-01-13 14:45:26','2026-01-13 14:45:26',NULL,1),
	 (5,0,17,'57caa23c-2e0e-4af3-aba8-75f158d51ad8','1768290486_3766b1840ce446a2c1b9.jpg','2026-01-13 14:48:06','2026-01-13 14:48:06',NULL,1),
	 (5,0,18,'c0ad3c6a-ba6c-4db5-8874-1e62c436c794','1768290486_027cddb6d2baa6331471.jpg','2026-01-13 14:48:06','2026-01-13 14:48:06',NULL,1),
	 (5,0,19,'3c21c869-1518-4c8e-8697-8af652f9852f','1768298131_002fa9162cc7353e4e0d.jpg','2026-01-13 15:28:55','2026-01-13 16:55:31',NULL,1),
	 (5,0,20,'582b68f9-10c9-48a3-b53a-b734bb62c0f8','1768364031_9034b1abd9445f0a4656.jpg','2026-01-13 15:28:55','2026-01-14 11:13:51',NULL,1),
	 (4,7,1,'63129c84-073d-4375-ab74-e5391840c081','1768378583_0d8454eee4486ebf83b2.jpg','2026-01-14 15:16:23','2026-01-14 15:16:23',NULL,0),
	 (4,7,2,'f01153f2-c13c-4749-bd46-1a943575125f','1768378583_1fc20ab52b19723a7518.jpg','2026-01-14 15:16:23','2026-01-14 15:16:23',NULL,0),
	 (4,7,3,'b771ad1d-cc05-4767-bd3e-8639248cf968','1768378583_32854998e30ed52e30a1.jpg','2026-01-14 15:16:23','2026-01-14 15:16:23',NULL,0);
INSERT INTO public.order_proof_ms (member_id,order_id,proof_id,order_proof_uuid,order_proof_image,created_at,updated_at,deleted_at,ctc_id) VALUES
	 (6,7,4,'06505e27-6af7-4c59-8f67-ac842787ded3','1768380010_c94d8e1069c84017dd4a.jpg','2026-01-14 15:40:10','2026-01-14 15:40:10',NULL,0),
	 (6,7,5,'4ba858fa-9857-4af3-80ef-f104dfb7c96b','1768380010_b8b18b11f546490a8971.jpg','2026-01-14 15:40:10','2026-01-14 15:40:10',NULL,0),
	 (6,7,7,'635885d8-3fe1-4997-82c3-d10fc150855d','1768380226_1ea1113995b3b32f0427.jpg','2026-01-14 15:43:46','2026-01-14 15:43:46',NULL,0),
	 (6,7,6,'bf605250-b070-4b19-82ab-ed81f5eabedd','1768381736_67c7b37664c616ca78a8.jpg','2026-01-14 15:43:46','2026-01-14 16:08:56',NULL,0);
INSERT INTO public.order_seller_ms (order_id,member_id,order_seller_uuid,created_at,updated_at,deleted_at) VALUES
	 (1,1,'a05719ad-3b15-42df-96c7-8bdd77cf5cce','2026-01-13 14:11:17','2026-01-13 14:11:17',NULL),
	 (2,2,'75275c6f-f90b-4107-8f4f-8a9a95b3b772','2026-01-13 14:13:07','2026-01-13 14:13:07',NULL),
	 (3,3,'a1faf65f-c6d8-40c8-8ef4-fd97e5cd81e5','2026-01-13 14:13:59','2026-01-13 14:13:59',NULL),
	 (4,1,'c4004d9f-0541-4f8b-9fde-9ca5527bf54a','2026-01-13 14:45:26','2026-01-13 14:45:26',NULL),
	 (5,2,'1c0f22fb-0436-448d-8f1d-f10b0a4cf8a5','2026-01-13 14:45:26','2026-01-13 14:45:26',NULL),
	 (6,3,'afd39911-98ab-45b9-933b-46a3ce53d5dd','2026-01-13 14:45:26','2026-01-13 14:45:26',NULL),
	 (7,4,'8657e6d9-3bee-49a4-8fa2-1acc5fb4d50a','2026-01-14 15:16:23','2026-01-14 15:16:23',NULL);
INSERT INTO public.order_track_trs (order_track_uuid,prev_order_id,new_order_id,weight,created_at,updated_at,deleted_at) VALUES
	 ('ed2a3e01-59fd-4903-a981-3d685c2ee1eb',1,7,100.0,'2026-01-14 15:16:23','2026-01-14 15:16:23',NULL),
	 ('f69f9542-9ff3-4f0d-b85d-800240caed5e',2,7,50.0,'2026-01-14 15:16:23','2026-01-14 15:16:23',NULL);
INSERT INTO public.proof_flow_ms (proof_flow_uuid,proof_flow,created_at,updated_at,deleted_at) VALUES
	 ('95caf758-1352-4b76-807d-dab02a0ab402','collector_to_exporter','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('37c845b3-519a-48f0-aa16-1e57d73cf7c2','collector_to_collector','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('3d166db0-d8f4-4b08-ad94-9b0c72c2120c','exporter_truck_in','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('f7f9d2a0-fead-428c-ad02-2fdbd8c79085','exporter_truck_out','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('d4f0e08d-6a56-4157-b36a-1f7100783349','exporter_to_buyer','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('fed025ca-f0b2-46e8-9d8c-4510fd195366','buyer_receive','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('da7f720b-c6d6-4c5e-bdf8-f23613a3ab3c','collector_truck_in','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('a88dbcfd-61ea-40be-98d8-dc5e865398e2','collector_truck_out','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.proof_lang_lt (proof_id,language_id,proof_lang_uuid,proof_lang_title,created_at,updated_at,deleted_at) VALUES
	 (1,2,'c6cd4ae5-6a61-46b9-b2e0-cf73162de19d','Gambar bukti berat barang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,1,'8c4522df-e718-4456-8542-70eb3d1f8f56','Photo of item weight proof','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,2,'ca84dd31-0e68-447a-82f7-b0b14a39212c','Gambar bukti truk tampak depan','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,1,'b5241b1d-4b59-4d88-bc93-f612e3edcce8','Photo of front view of truck','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,2,'f45f1cb0-c9ba-4388-b882-81db9a7a1674','Gambar bukti truk tampak belakang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,1,'d0af1d31-aab3-4303-b0de-01a22a1c1987','Photo of rear view of truck','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (4,2,'cad98db3-efd9-4ee5-bcf8-157e44c88685','Gambar bukti berat barang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (4,1,'1659cde4-5769-4cd5-b438-56ef46bec5ea','Photo of item weight proof','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (5,2,'98de18a1-c660-4794-a096-ab9cc0bcd065','Gambar bukti truk datang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (5,1,'cb7f1521-d354-497a-b88d-a08735a89568','Photo of truck arrival','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.proof_lang_lt (proof_id,language_id,proof_lang_uuid,proof_lang_title,created_at,updated_at,deleted_at) VALUES
	 (6,2,'fe9d2e0c-537c-47ab-8e7a-63883e128d26','Gambar bukti berat barang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (6,1,'a859e5de-c404-4763-9a5f-37c96672beb8','Photo of item weight proof','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (7,2,'55cdca87-5297-4700-8333-c11987227f8a','Gambar bukti truk keluar','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (7,1,'c1b7a20e-7172-4a96-ba4c-5b589f157d02','Photo of truck departure','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (8,2,'7c1fbf01-43e4-4746-8bd1-35c4db112fa7','Gambar bukti container timbang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (8,1,'c89c1b4e-62e7-4c0f-8eb1-07ed24885ecf','Photo of container weighing','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (9,2,'9fb79d95-3e43-4407-9ff2-2c3d2cc6e391','Gambar bukti nomor container','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (9,1,'bf05be72-2d95-49bb-b087-d841262dc475','Photo of container number','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (10,2,'f40cc7c3-dd89-4b5e-9ec9-5bd63fa112a3','Gambar bukti packing list','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (10,1,'15986863-9fda-4e49-866d-948f20671807','Photo of packing list','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.proof_lang_lt (proof_id,language_id,proof_lang_uuid,proof_lang_title,created_at,updated_at,deleted_at) VALUES
	 (11,2,'298919e7-a68b-4a5a-ba9b-824c9ebe3ac5','Gambar bukti container timbang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (11,1,'198b4671-161c-4e6d-a043-22b296c77d7d','Photo of container weighing','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,2,'a34a3f0a-3769-458b-b68f-532808917ced','Gambar bukti nomor container','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,1,'e1c82ac9-2359-44b0-a62e-8d5f8ef11f5d','Photo of container number','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,2,'47f43c47-0c1e-459c-a7c1-91525f4ce43a','Gambar bukti packing list','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,1,'7a3bd782-6bc2-4d97-9e6b-de59388a480b','Photo of packing list','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (14,2,'e89f98c1-bb0c-4cc0-a55b-8ab36e96253a','Gambar bukti berat barang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (14,1,'ccc92737-b787-4379-bd19-89618393c1ea','Photo of item weight proof','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,2,'0657329b-0def-4f04-85de-2fc7ba7d6691','Gambar bukti truk tampak depan','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,1,'2cb74a79-d1eb-485e-b94d-036f1c64f250','Photo of front view of truck','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.proof_lang_lt (proof_id,language_id,proof_lang_uuid,proof_lang_title,created_at,updated_at,deleted_at) VALUES
	 (16,2,'5a9a0bc2-b9a9-44fa-b8d8-a921f1f6b9f7','Gambar bukti truk tampak belakang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (16,1,'d9017277-c721-4dbb-9712-295825421187','Photo of rear view of truck','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (17,2,'29a77f74-5493-476e-8d38-7a2920cd084c','Gambar bukti berat barang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (17,1,'deff821c-db7b-4f65-8c43-4e7f349adce1','Photo of item weight proof','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (18,2,'63cef15d-4284-4077-9d66-b9e970f69841','Gambar bukti truk datang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (18,1,'b9b0532b-1177-4e31-b505-5bf966f889f8','Photo of truck arrival','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,2,'e6528d62-841a-4048-be59-02486e1407cd','Gambar bukti berat barang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,1,'1a33032c-837b-4065-830a-0e75a5b3e053','Photo of item weight proof','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (20,2,'f5fe3ec6-215f-4897-bbc5-b138940612fa','Gambar bukti truk keluar','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (20,1,'7b18ef67-d50f-4a5c-a565-dfc1a8d86605','Photo of truck departure','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.proof_ms (proof_flow_id,role_id,proof_uuid,proof_code,created_at,updated_at,deleted_at) VALUES
	 (1,2,'a2de04b9-b255-4ff2-8e35-43ff5cedf19a','gambar_bukti_berat_barang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,2,'4cb10b91-3762-48de-95f5-53babae71b61','gambar_bukti_truk_tampak_depan','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,2,'63ce728b-18f7-4e52-bf18-26df551a4bd8','gambar_bukti_truk_tampak_belakang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,3,'e32d416a-d463-4816-99c2-158e47496503','gambar_bukti_berat_barang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,3,'9f33447a-4142-4bd1-92a3-68e209cf4624','gambar_bukti_truk_datang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (4,3,'5f89fe25-e373-4576-8d26-b1db4ebb34ad','gambar_bukti_berat_barang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (4,3,'50220578-bb52-4663-bfaa-6a246f29b492','gambar_bukti_truk_keluar','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (5,3,'8daaf282-a5ae-4811-a865-c721015c51fc','gambar_bukti_container_timbang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (5,3,'dc6529e0-a1bb-450e-9b52-3e28bc0ffc0b','gambar_bukti_nomor_container','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (5,3,'3037ddca-d9bd-459b-b652-7b389271c69e','gambar_bukti_packing_list','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.proof_ms (proof_flow_id,role_id,proof_uuid,proof_code,created_at,updated_at,deleted_at) VALUES
	 (6,4,'5480251d-7611-4246-b0e7-b729880abec4','gambar_bukti_container_timbang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (6,4,'65e3608b-051b-4bb2-865b-5803641a2339','gambar_bukti_nomor_container','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (6,4,'f7348762-307d-4043-aa18-edf19c6c0d44','gambar_bukti_packing_list','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,2,'a5be83ff-56aa-49de-95e7-597b7dbe8e9d','gambar_bukti_berat_barang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,2,'d0c1dbb6-77a5-4723-a98a-738e519ead0e','gambar_bukti_truk_tampak_depan','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,2,'23bbbd85-3594-4100-ac30-c01231266f7e','gambar_bukti_truk_tampak_belakang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (7,2,'292c93eb-4af5-4ec9-a24b-170edec82255','gambar_bukti_berat_barang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (7,2,'e686cf06-221a-4382-b159-6e8dda18c39b','gambar_bukti_truk_datang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (8,2,'b13b2492-e67c-4b14-ae15-9ffbbe08ae26','gambar_bukti_berat_barang','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (8,2,'1f6ad0f8-18d4-4b13-85ae-70b7a7fff0f5','gambar_bukti_truk_keluar','2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.province_ms (province_uuid,province_title,province_code,province_order,province_show,created_at,updated_at,deleted_at) VALUES
	 ('60112a76-352b-4f96-a275-ff959b833935','ACEH','aceh',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('5464dde9-9558-4a77-8ee1-d49555576c29','SUMATERA UTARA','sumatera_utara',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('30f98f96-a990-41a2-adbd-f4c729ebb627','SUMATERA BARAT','sumatera_barat',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('b6ff5ee4-17b6-4b5b-8523-9aecb8df11dc','RIAU','riau',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('494fc375-8107-468c-85fe-8ee7afe1475b','JAMBI','jambi',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('efb12d54-547d-49e1-9729-76561bbbaf99','SUMATERA SELATAN','sumatera_selatan',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('5958b8f1-a084-4fdf-af5d-ec9a99c652d6','BENGKULU','bengkulu',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('1ade8577-fcb0-46b9-8fda-e0bbd0c82ae5','LAMPUNG','lampung',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('77ea60df-094f-4fec-bb4e-9a68b195941a','KEPULAUAN BANGKA BELITUNG','kepulauan_bangka_belitung',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('4f819de9-9b29-4db7-b0f4-44c5e5d9b3a9','KEPULAUAN RIAU','kepulauan_riau',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.province_ms (province_uuid,province_title,province_code,province_order,province_show,created_at,updated_at,deleted_at) VALUES
	 ('c9ac9ac4-e4f1-46b9-bbcc-baa07e878771','DKI JAKARTA','dki_jakarta',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('8af55e95-939e-4dbe-bb74-ab71f1aaac27','JAWA BARAT','jawa_barat',12,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('217b7ba1-b25e-450b-81db-c7ce5ec589b4','JAWA TENGAH','jawa_tengah',13,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('65541866-f989-42ef-8023-6f1bd62c7862','DI YOGYAKARTA','di_yogyakarta',14,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('c4f2adb0-d2a5-42a0-8e03-e19834998f6e','JAWA TIMUR','jawa_timur',15,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('a47b5ad6-ec9e-4fa4-be91-f9d91bf0c8b5','BANTEN','banten',16,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('0c19dd31-0506-4ad2-950d-2874b687769b','BALI','bali',17,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('93d6afa2-2e27-4999-80a4-de9cb1bce036','NUSA TENGGARA BARAT','nusa_tenggara_barat',18,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('a7090f9b-f5b3-430a-8253-4e57ef8b25ed','NUSA TENGGARA TIMUR','nusa_tenggara_timur',19,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('9d1c40c6-4753-4261-9eed-d0502c4b7440','KALIMANTAN BARAT','kalimantan_barat',20,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.province_ms (province_uuid,province_title,province_code,province_order,province_show,created_at,updated_at,deleted_at) VALUES
	 ('78ba09eb-1d03-45f0-9805-2c12bf9480ce','KALIMANTAN TENGAH','kalimantan_tengah',21,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('f43a2b11-5aa4-4cd9-b170-2f79f621f816','KALIMANTAN SELATAN','kalimantan_selatan',22,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('b4d57004-af1b-4814-8158-6192affb2c01','KALIMANTAN TIMUR','kalimantan_timur',23,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('b266112c-4023-44fb-96d8-8f1378a9a937','KALIMANTAN UTARA','kalimantan_utara',24,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('24e4da50-374e-46aa-a049-7d3cb3744b6a','SULAWESI UTARA','sulawesi_utara',25,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('1d73c039-c119-450d-a5a5-8c132dc764b3','SULAWESI TENGAH','sulawesi_tengah',26,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('a0fdf6a4-83c0-4f1e-ae7d-979346eefae4','SULAWESI SELATAN','sulawesi_selatan',27,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('cf996a5a-4e0a-406b-be01-fab70d5ceb7f','SULAWESI TENGGARA','sulawesi_tenggara',28,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('3036771a-9a7d-40df-81fe-ebde220fb279','GORONTALO','gorontalo',29,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('23616137-9045-4185-bb19-5cafc74f4bdf','SULAWESI BARAT','sulawesi_barat',30,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.province_ms (province_uuid,province_title,province_code,province_order,province_show,created_at,updated_at,deleted_at) VALUES
	 ('9dcf34da-7d09-4b72-8de4-7bbfb563b3af','MALUKU','maluku',31,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('3e4debac-5d34-4ece-809f-64179c821a0f','MALUKU UTARA','maluku_utara',32,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('5dbd0418-9ef7-4e7d-80ad-3919d4fd8e1e','PAPUA BARAT','papua_barat',33,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('bc9106e0-ad3c-48c2-abb4-82f91241ae85','PAPUA BARAT DAYA','papua_barat_daya',34,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('fa8ae9b4-72c0-444c-aab1-3853d3f4a42f','PAPUA','papua',35,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('ead2acc2-b49b-49bb-a1f9-d6d8a0f576bb','PAPUA SELATAN','papua_selatan',36,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('129e3bef-4867-4b5c-be98-5cc858c8ef3e','PAPUA TENGAH','papua_tengah',37,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 ('37085824-21d0-4e79-a9e1-2867ead44b89','PAPUA PEGUNUNGAN','papua_pegunungan',38,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (1,'f27452f3-8c6f-4a44-ab9d-c6af820155f3','KAB. SIMEULUE','kab_simeulue',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'18b7e124-3777-4b36-947c-58d9a3f2060e','KAB. ACEH SINGKIL','kab_aceh_singkil',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'4348d19d-f2ae-48af-9b95-ccfe89673317','KAB. ACEH SELATAN','kab_aceh_selatan',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'8d6dffd2-a615-4165-9e78-920b951d02eb','KAB. ACEH TENGGARA','kab_aceh_tenggara',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'1d9c24df-2cf7-4c67-ba71-42b929633438','KAB. ACEH TIMUR','kab_aceh_timur',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'4869075d-a831-4966-82bd-58277fca2973','KAB. ACEH TENGAH','kab_aceh_tengah',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'11ae67f4-6976-49e6-8e92-3366f2d0e9fa','KAB. ACEH BARAT','kab_aceh_barat',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'48c8a6bb-4b02-4a63-907c-91e9d6d751e7','KAB. ACEH BESAR','kab_aceh_besar',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'07953188-9f43-49f5-aa2b-e41f83de0fc7','KAB. PIDIE','kab_pidie',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'4b018258-205f-4f7f-aabd-1bb6cb76f7a2','KAB. BIREUEN','kab_bireuen',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (1,'876b60f6-4f62-44ba-9cd2-a18aa75800c7','KAB. ACEH UTARA','kab_aceh_utara',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'2c7e27e3-172e-4c6a-b2bb-ab6a1e58c0a4','KAB. ACEH BARAT DAYA','kab_aceh_barat_daya',12,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'3805f7db-3db3-4b13-9d24-99fac3535cf7','KAB. GAYO LUES','kab_gayo_lues',13,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'ef1deb82-41d2-4a32-9562-add238bf7b8e','KAB. ACEH TAMIANG','kab_aceh_tamiang',14,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'d3737c40-0f2c-4e27-894e-bfc0909b5783','KAB. NAGAN RAYA','kab_nagan_raya',15,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'46b9b1f4-41af-4ce2-94c8-a581f39bedad','KAB. ACEH JAYA','kab_aceh_jaya',16,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'5fa8aeea-8d4f-4edd-a4d0-964a38974b6d','KAB. BENER MERIAH','kab_bener_meriah',17,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'0355dd46-fef8-4b4d-a108-f6ac8c886da7','KAB. PIDIE JAYA','kab_pidie_jaya',18,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'7e21e796-803e-49ec-aa36-95468531ba7e','KOTA BANDA ACEH','kota_banda_aceh',19,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'7bfd3ea8-9a81-458b-940d-5c0d70938b49','KOTA SABANG','kota_sabang',20,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (1,'3f6c9976-3cca-48d3-b653-46cd17d4c377','KOTA LANGSA','kota_langsa',21,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'8a0cf59f-396a-425b-b7e5-e824e67ac1ad','KOTA LHOKSEUMAWE','kota_lhokseumawe',22,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (1,'2d43cfff-ba4b-4e03-be1d-2a5cd6afef29','KOTA SUBULUSSALAM','kota_subulussalam',23,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'18fc26d7-6f99-462f-af7a-5f311b72e05d','KAB. NIAS','kab_nias',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'9906a1fb-a1ec-4abf-83d5-66de3969d8ba','KAB. MANDAILING NATAL','kab_mandailing_natal',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'fa9e66f8-a01e-4994-8d84-9350e7b8926c','KAB. TAPANULI SELATAN','kab_tapanuli_selatan',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'549f4207-f6da-43a8-9ce6-1b47faf3d9d4','KAB. TAPANULI TENGAH','kab_tapanuli_tengah',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'47b28cb6-0cde-4cd3-a642-c3ca1b2a7809','KAB. TAPANULI UTARA','kab_tapanuli_utara',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'8624c687-4cbf-44d3-83a5-af0131fe4ef5','KAB. TOBA','kab_toba',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'fafb2209-81a9-4b9e-970f-c1a59d873f52','KAB. LABUHANBATU','kab_labuhanbatu',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (2,'10c321bb-b5ab-407a-924f-b135f99bd4f5','KAB. ASAHAN','kab_asahan',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'c1bbcf36-b8fd-420b-8099-db1de0f19f90','KAB. SIMALUNGUN','kab_simalungun',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'2498e60d-d265-4751-b97e-a0cd286bec32','KAB. DAIRI','kab_dairi',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'f8de8f18-ca9f-4ba8-95a5-77428ae4fd41','KAB. KARO','kab_karo',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'5ec1adfd-870b-49d9-ad30-6775378fc2d2','KAB. DELI SERDANG','kab_deli_serdang',12,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'95d0ec0d-5ea4-4d87-b627-6e07ef9ce19c','KAB. LANGKAT','kab_langkat',13,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'eb710234-310e-4e81-aa9e-00839ecd5419','KAB. NIAS SELATAN','kab_nias_selatan',14,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'fc7ab594-1bca-4300-8851-d3301dd91bfb','KAB. HUMBANG HASUNDUTAN','kab_humbang_hasundutan',15,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'a52b2a5e-a0b4-4cc2-9a90-cdb15de908ef','KAB. PAKPAK BHARAT','kab_pakpak_bharat',16,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'aeeef276-f9b4-47b3-b6bd-0a500641842a','KAB. SAMOSIR','kab_samosir',17,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (2,'ea68965e-66fb-40ff-b183-08a60b9cd8cb','KAB. SERDANG BEDAGAI','kab_serdang_bedagai',18,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'574e1485-909c-4b42-ae3d-1af4e32f876b','KAB. BATU BARA','kab_batu_bara',19,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'7065747d-b085-42ac-af49-d7611e9dd7d0','KAB. PADANG LAWAS UTARA','kab_padang_lawas_utara',20,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'b1d90dd9-17cb-4192-9c29-bd085d249171','KAB. PADANG LAWAS','kab_padang_lawas',21,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'c1631c15-1e4e-43c4-8a2c-c2b419f37475','KAB. LABUHANBATU SELATAN','kab_labuhanbatu_selatan',22,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'6e3af113-f93d-43d8-8a79-77db310cd0f8','KAB. LABUHANBATU UTARA','kab_labuhanbatu_utara',23,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'646775d7-a057-48bd-82ff-afac032e2a0b','KAB. NIAS UTARA','kab_nias_utara',24,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'2fff0f05-8830-46dd-958c-466966441f8e','KAB. NIAS BARAT','kab_nias_barat',25,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'bbbea58f-436f-4fb1-acf7-3c09d72b8d03','KOTA SIBOLGA','kota_sibolga',26,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'e7f1aa02-cf63-4931-8b6b-dd3c7adaa80f','KOTA TANJUNG BALAI','kota_tanjung_balai',27,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (2,'922dcd27-5579-481a-a738-2f1e7dea9f76','KOTA PEMATANGSIANTAR','kota_pematangsiantar',28,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'8912f1e2-a35a-4df4-9096-383e7a6fb515','KOTA TEBING TINGGI','kota_tebing_tinggi',29,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'aeb7125c-1a23-4407-8c2e-2075e5eb3689','KOTA MEDAN','kota_medan',30,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'52baa27f-7dd1-4130-afcb-69e585de25d2','KOTA BINJAI','kota_binjai',31,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'db716db4-1fc7-4279-bdc6-e33e7f3d146b','KOTA PADANG SIDEMPUAN','kota_padang_sidempuan',32,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (2,'ee087abc-8e1a-43af-87de-5859d4e50c68','KOTA GUNUNGSITOLI','kota_gunungsitoli',33,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,'0b41d854-82db-4487-99fd-bfee7bb67e01','KAB. KEPULAUAN MENTAWAI','kab_kepulauan_mentawai',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,'b2eba9fb-d87e-4466-9620-da9399fb4087','KAB. PESISIR SELATAN','kab_pesisir_selatan',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,'e28c6f33-96fb-43ff-a1ec-5f5c9199a9f6','KAB. SOLOK','kab_solok',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,'46a16747-c3d6-45de-8d20-7f29fc5ad335','KAB. SIJUNJUNG','kab_sijunjung',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (3,'673abd7c-95a8-41ca-a58f-a12c5ddecd76','KAB. TANAH DATAR','kab_tanah_datar',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,'d3d8472a-035e-4814-a472-11df119c29af','KAB. PADANG PARIAMAN','kab_padang_pariaman',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,'e7c3c4ea-dcae-4249-8a4d-29ee94725af0','KAB. AGAM','kab_agam',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,'b6e3d9a4-b1d8-4163-9a46-dd4139b41d79','KAB. LIMA PULUH KOTA','kab_lima_puluh_kota',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,'e896f4b2-396e-475a-b419-b5d323e6330b','KAB. PASAMAN','kab_pasaman',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,'661c9c25-88be-4620-8c04-3354b3575dc7','KAB. SOLOK SELATAN','kab_solok_selatan',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,'3326087a-2895-4792-a04b-a0fd5c210ba6','KAB. DHARMASRAYA','kab_dharmasraya',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,'1244a970-ae33-47d3-8dcd-d849cb7bf077','KAB. PASAMAN BARAT','kab_pasaman_barat',12,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,'92b5f6df-680a-475b-a92d-91c379de806f','KOTA PADANG','kota_padang',13,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,'0579e87e-02d6-4d60-b33b-129a7b8c0eb2','KOTA SOLOK','kota_solok',14,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (3,'dfa075f9-87fb-4e4d-b6f4-726cafb736c9','KOTA SAWAHLUNTO','kota_sawahlunto',15,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,'4c7a4de4-ad8e-4169-8efe-8ec6a3cd9f3d','KOTA PADANG PANJANG','kota_padang_panjang',16,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,'f7ad16a3-cc8e-4bf9-8c10-81cb8e33bf5e','KOTA BUKITTINGGI','kota_bukittinggi',17,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,'7f85b41d-997f-49ce-90ec-d325c5cfeb79','KOTA PAYAKUMBUH','kota_payakumbuh',18,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (3,'9527bd0e-9882-493b-9fbe-1bfbdd18e9fd','KOTA PARIAMAN','kota_pariaman',19,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (4,'ef94cbee-00e0-4425-97e2-b13198a1775a','KAB. KUANTAN SINGINGI','kab_kuantan_singingi',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (4,'d5f3806f-0335-4a6d-be31-71ca37e8297e','KAB. INDRAGIRI HULU','kab_indragiri_hulu',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (4,'554ab75e-3fbe-4c6b-90f8-e75e8d4153a5','KAB. INDRAGIRI HILIR','kab_indragiri_hilir',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (4,'0d981b1c-048e-4b71-838a-5f7cf5812b3c','KAB. PELALAWAN','kab_pelalawan',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (4,'c9f873ad-ea19-4031-942b-8f246799927b','KAB. SIAK','kab_siak',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (4,'66d98b5b-8613-4fa5-8051-5113e14853c8','KAB. KAMPAR','kab_kampar',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (4,'279446da-23be-4d4f-b33d-0a57dbabb983','KAB. ROKAN HULU','kab_rokan_hulu',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (4,'f50e40f5-10cb-42ea-8717-0a2e288f2adf','KAB. BENGKALIS','kab_bengkalis',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (4,'f4f880b1-9b6f-47c5-94ed-f9303551c52e','KAB. ROKAN HILIR','kab_rokan_hilir',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (4,'fb699977-b671-4365-ad2b-ebb857844ead','KAB. KEPULAUAN MERANTI','kab_kepulauan_meranti',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (4,'0c76dab0-6e94-4ff3-85fb-e113888fe46b','KOTA PEKANBARU','kota_pekanbaru',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (4,'80095844-f266-4339-8ba4-b1f684ac3f33','KOTA DUMAI','kota_dumai',12,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (5,'dbdf7647-9a94-4480-b4c5-bdda1488ce73','KAB. KERINCI','kab_kerinci',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (5,'94927694-926c-4ece-8645-725e6b72a857','KAB. MERANGIN','kab_merangin',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (5,'2b39ec8e-0f94-49a5-a0ae-846cb45b3757','KAB. SAROLANGUN','kab_sarolangun',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (5,'b75f0d11-a1d4-482b-bbdc-952e78aeca61','KAB. BATANGHARI','kab_batanghari',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (5,'94903bb8-3296-4ad4-b9bb-a734b3065238','KAB. MUARO JAMBI','kab_muaro_jambi',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (5,'e93838cb-7dac-4037-9163-dec38f4a37db','KAB. TANJUNG JABUNG TIMUR','kab_tanjung_jabung_timur',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (5,'0c5341c5-a4e9-4a79-ac4e-e1b7a78683f3','KAB. TANJUNG JABUNG BARAT','kab_tanjung_jabung_barat',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (5,'ad8911ae-dbae-4e75-aa8d-f3482126badd','KAB. TEBO','kab_tebo',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (5,'2ec211c7-ce37-4467-b66a-6e7f8824f73d','KAB. BUNGO','kab_bungo',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (5,'427d958e-3b7a-4011-a7d2-f60b69821505','KOTA JAMBI','kota_jambi',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (5,'84cca8d1-123b-47f2-91eb-ce709fa69046','KOTA SUNGAI PENUH','kota_sungai_penuh',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (6,'f931b201-6a40-435a-9c5f-90e6b5376224','KAB. OGAN KOMERING ULU','kab_ogan_komering_ulu',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (6,'f2380459-c3cc-46be-80d3-1a8280d0afc4','KAB. OGAN KOMERING ILIR','kab_ogan_komering_ilir',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (6,'c15afd05-c441-4a9b-b1f8-1ea3e2c3604f','KAB. MUARA ENIM','kab_muara_enim',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (6,'3ff03e51-4e0a-4efc-aa9d-0b4ba6e1c0bc','KAB. LAHAT','kab_lahat',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (6,'f97a0a6f-7e84-4f55-bcbe-53bd010c0c05','KAB. MUSI RAWAS','kab_musi_rawas',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (6,'e394838b-25f3-411c-90a3-0b01b1c226d3','KAB. MUSI BANYUASIN','kab_musi_banyuasin',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (6,'1df70c00-6d54-4962-bf12-e7dcf0480821','KAB. BANYUASIN','kab_banyuasin',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (6,'a5af697e-991a-4825-881f-659f5477e44c','KAB. OGAN KOMERING ULU
SELATAN','kab_ogan_komering_ulu_selatan',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (6,'3929f697-e30d-4886-bc98-9c92a4122678','KAB. OGAN KOMERING ULU TIMUR','kab_ogan_komering_ulu_timur',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (6,'4f3eb833-d641-401a-9758-5115053add26','KAB. OGAN ILIR','kab_ogan_ilir',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (6,'74425534-dff9-499d-bd49-7c3bbf17b3e2','KAB. EMPAT LAWANG','kab_empat_lawang',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (6,'b9192589-ec2f-43da-b3cd-095f2e648c92','KAB. PENUKAL ABAB LEMATANG
ILIR','kab_penukal_abab_lematang_ilir',12,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (6,'dbbcbf74-4319-4b86-8cc3-11eee7a03f7d','KAB. MUSI RAWAS UTARA','kab_musi_rawas_utara',13,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (6,'52835f2d-5505-43b1-afa9-9687af5625ff','KOTA PALEMBANG','kota_palembang',14,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (6,'49e1e7d4-3a21-4c63-b1bd-4a2eb66db27e','KOTA PRABUMULIH','kota_prabumulih',15,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (6,'a615f1ca-3f3e-439e-9ab3-7ed05563b151','KOTA PAGAR ALAM','kota_pagar_alam',16,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (6,'7ca6b928-2c22-42cd-842a-458737cc00a7','KOTA LUBUK LINGGAU','kota_lubuk_linggau',17,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (7,'a3ca9231-0d42-437f-b1cb-e0cc0b93b3ba','KAB. BENGKULU SELATAN','kab_bengkulu_selatan',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (7,'e6d7d93d-a9c9-409c-a2a6-5edb4769d7b1','KAB. REJANG LEBONG','kab_rejang_lebong',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (7,'591bd865-7b46-49eb-8202-82a4e5c9d965','KAB. BENGKULU UTARA','kab_bengkulu_utara',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (7,'e2c73443-2fb0-4e57-a940-8d29d8f45b27','KAB. KAUR','kab_kaur',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (7,'e02e3cc5-2cd8-447e-9dfd-1d617616028b','KAB. SELUMA','kab_seluma',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (7,'e060429c-2290-4b03-8f6a-d2ea2410df45','KAB. MUKO MUKO','kab_muko_muko',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (7,'b68c3f7c-9ada-4c9e-a236-b5f619615d16','KAB. LEBONG','kab_lebong',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (7,'dddb6ff3-1590-404e-b7a7-7f6e4dbf2637','KAB. KEPAHIANG','kab_kepahiang',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (7,'cace061a-763a-4458-bd52-96c634e0bbc3','KAB. BENGKULU TENGAH','kab_bengkulu_tengah',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (7,'735ce279-0bb9-4e65-8209-ed9628a56df5','KOTA BENGKULU','kota_bengkulu',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (8,'eeba331f-e5b3-4bb2-b44f-991992850d24','KAB. LAMPUNG BARAT','kab_lampung_barat',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (8,'0c1dd419-57a8-4906-b6c0-19e4ef8f69af','KAB. TANGGAMUS','kab_tanggamus',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (8,'88998074-6076-4aad-b8e1-028a8222b063','KAB. LAMPUNG SELATAN','kab_lampung_selatan',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (8,'a2df660b-7395-477f-9d7f-cfd376f55ef1','KAB. LAMPUNG TIMUR','kab_lampung_timur',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (8,'e4b81dfe-d1c7-4384-a4d0-91fce753ba8d','KAB. LAMPUNG TENGAH','kab_lampung_tengah',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (8,'f0cc8097-e4c0-4846-ab9c-fbdd0f9ef983','KAB. LAMPUNG UTARA','kab_lampung_utara',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (8,'614006ff-4954-4444-9908-876032f14197','KAB. WAY KANAN','kab_way_kanan',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (8,'2ac6d454-e590-4b34-bc7b-145031e34940','KAB. TULANG BAWANG','kab_tulang_bawang',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (8,'dc11a1cc-8c94-4883-9623-d6c45e64d69b','KAB. PESAWARAN','kab_pesawaran',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (8,'67474adc-2c4a-4a46-9d59-94ea1419b89e','KAB. PRINGSEWU','kab_pringsewu',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (8,'cb7f1b63-6107-4b50-ac9d-0f4b2f7b714c','KAB. MESUJI','kab_mesuji',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (8,'07edbafd-ecbe-4d38-8db3-234f36a33a88','KAB. TULANG BAWANG BARAT','kab_tulang_bawang_barat',12,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (8,'219ad9fd-bdfb-4d4b-b285-a0d89d012974','KAB. PESISIR BARAT','kab_pesisir_barat',13,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (8,'e2653edc-001e-43ad-a6b1-de1b687a60ba','KOTA BANDAR LAMPUNG','kota_bandar_lampung',14,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (8,'8a5f8d88-d3ae-407a-9e4b-5cb28bf4a26c','KOTA METRO','kota_metro',15,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (9,'beb3a997-2b26-4efe-af09-9ff65bae9506','KAB. BANGKA','kab_bangka',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (9,'36c695bd-0809-4660-8874-9eb200874f71','KAB. BELITUNG','kab_belitung',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (9,'73a8971b-09c9-42be-adf4-a622d7838af7','KAB. BANGKA BARAT','kab_bangka_barat',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (9,'73a71cf8-885b-4ab4-9527-a372f390ef08','KAB. BANGKA TENGAH','kab_bangka_tengah',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (9,'19da0882-a840-492c-8d5d-a90f1d8c7dab','KAB. BANGKA SELATAN','kab_bangka_selatan',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (9,'14385b3f-0165-4933-a455-8842815fe024','KAB. BELITUNG TIMUR','kab_belitung_timur',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (9,'a4aa0774-c9c6-46b2-9e84-fe4a3772057b','KOTA PANGKAL PINANG','kota_pangkal_pinang',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (10,'39d1be44-5263-47be-82b3-1345383916c2','KAB. KARIMUN','kab_karimun',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (10,'e7b15020-515f-4b8f-bf06-cc25006fd25e','KAB. BINTAN','kab_bintan',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (10,'f6980bf0-d9a7-408d-9b90-c85f1a36ec09','KAB. NATUNA','kab_natuna',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (10,'6100ef62-2f37-44a8-a1b6-6f4c90877723','KAB. LINGGA','kab_lingga',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (10,'9dcf5182-0e96-449c-87c7-7d4fba9d58f5','KAB. KEPULAUAN ANAMBAS','kab_kepulauan_anambas',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (10,'48dc6c36-4368-44bf-93cb-b8579f831e34','KOTA BATAM','kota_batam',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (10,'f1cb4564-32da-469c-a847-09b548ef7702','KOTA TANJUNG PINANG','kota_tanjung_pinang',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (11,'6933f3bf-b6e9-42cd-8927-c1de1294aa98','KAB. ADM. KEP. SERIBU','kab_adm_kep_seribu',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (11,'87163351-7dc0-4437-8143-94552b5ccc72','KOTA ADM. JAKARTA SELATAN','kota_adm_jakarta_selatan',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (11,'b79eddf2-d5ba-4e6c-8fea-30ec25729709','KOTA ADM. JAKARTA TIMUR','kota_adm_jakarta_timur',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (11,'e47be57f-2736-406f-91f5-0e1d299f0ec1','KOTA ADM. JAKARTA PUSAT','kota_adm_jakarta_pusat',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (11,'07d4f5ac-f903-45b3-aa63-11c1a3a2ba3e','KOTA ADM. JAKARTA BARAT','kota_adm_jakarta_barat',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (11,'60f82831-3ed3-4a14-93bb-bdf9988a906b','KOTA ADM. JAKARTA UTARA','kota_adm_jakarta_utara',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (12,'e2675848-1a4d-4589-9cb8-51ca01574cc5','KAB. BOGOR','kab_bogor',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'e7f49574-3de1-40de-be43-6eb54b2f69a8','KAB. SUKABUMI','kab_sukabumi',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'a5a145b0-e000-403e-95af-58db9b814773','KAB. CIANJUR','kab_cianjur',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'d05f1cef-ef31-446b-a37c-abc94bf7d72f','KAB. BANDUNG','kab_bandung',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'e0f38491-99fe-4a05-8fdc-86b37819f8bd','KAB. GARUT','kab_garut',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'40a79e11-e626-4ffc-8313-e983b5b4408b','KAB. TASIKMALAYA','kab_tasikmalaya',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'a389f37e-2a54-4a05-abc6-13c5c17c6284','KAB. CIAMIS','kab_ciamis',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'886b148e-2ffa-455a-ae19-9688ecade49f','KAB. KUNINGAN','kab_kuningan',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'1d694a53-4693-40c0-8914-2673d0b0272a','KAB. CIREBON','kab_cirebon',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'152e8c76-c6c1-45c5-8532-cd762d80ed69','KAB. MAJALENGKA','kab_majalengka',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (12,'6dd06959-84b1-4fd5-b78d-f284ae2347f1','KAB. SUMEDANG','kab_sumedang',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'d2c37fff-4a81-49d0-8ec4-ca46390b10ae','KAB. INDRAMAYU','kab_indramayu',12,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'eacbe900-161a-4c98-974e-d07fb7d95595','KAB. SUBANG','kab_subang',13,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'3b9efb12-f55b-4a36-856a-d14df3e99bde','KAB. PURWAKARTA','kab_purwakarta',14,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'6c1dc1b2-83fc-4daa-952d-b938747b1df4','KAB. KARAWANG','kab_karawang',15,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'f43fa419-0c84-45c0-8b47-52fa3701cd2d','KAB. BEKASI','kab_bekasi',16,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'62e099a4-f937-404c-a3a1-42400d1400c0','KAB. BANDUNG BARAT','kab_bandung_barat',17,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'a545429a-b585-450e-af6b-a99d5e42ef82','KAB. PANGANDARAN','kab_pangandaran',18,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'f37df0ea-f72d-429a-a53c-d9faaaa89ca0','KOTA BOGOR','kota_bogor',19,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'380444f6-36e9-41b4-a8ed-38f1af0b8df7','KOTA SUKABUMI','kota_sukabumi',20,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (12,'e86bd499-bbda-4f82-a96f-3fa822857cdf','KOTA BANDUNG','kota_bandung',21,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'3aaaf1d0-edf2-435e-b2bb-8c506067ff76','KOTA CIREBON','kota_cirebon',22,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'65167284-aad3-4604-a945-2e1c387a2ac0','KOTA BEKASI','kota_bekasi',23,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'fb37eca6-c080-40a9-a4c7-c45228db3bef','KOTA DEPOK','kota_depok',24,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'f204582f-11ec-4d9b-943b-4d52bfab3e69','KOTA CIMAHI','kota_cimahi',25,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'a81588d8-2427-4198-b959-637e11d91954','KOTA TASIKMALAYA','kota_tasikmalaya',26,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (12,'a21c3ea6-da96-49a7-84d1-c170e8b0cba3','KOTA BANJAR','kota_banjar',27,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'7a5cfec5-3069-4347-a566-2cd5c2551b8a','KAB. CILACAP','kab_cilacap',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'34162375-f453-4f30-974d-cd00e27ec148','KAB. BANYUMAS','kab_banyumas',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'121d4599-c3cd-436e-8786-ee69913fd227','KAB. PURBALINGGA','kab_purbalingga',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (13,'353e3adb-df4f-4e51-9daa-d785985b32d5','KAB. BANJARNEGARA','kab_banjarnegara',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'1ae60f5f-a3d0-4996-adae-7b3199749f66','KAB. KEBUMEN','kab_kebumen',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'7192ee91-d8a8-4d19-8de2-22468b137e83','KAB. PURWOREJO','kab_purworejo',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'798adfae-21ba-4159-abdc-2cb0dc608d9f','KAB. WONOSOBO','kab_wonosobo',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'091e35bf-1780-4099-b1a0-9e2c6adea81c','KAB. MAGELANG','kab_magelang',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'3eb6823d-6b85-48fe-847d-592c088ecc8d','KAB. BOYOLALI','kab_boyolali',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'12fa1839-71c6-481c-a5a6-bdacfa5e814a','KAB. KLATEN','kab_klaten',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'b6f87f1b-017d-466d-8d35-fb2b3440de03','KAB. SUKOHARJO','kab_sukoharjo',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'e839dee3-997c-4399-87b8-0c2a684f4938','KAB. WONOGIRI','kab_wonogiri',12,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'284535c8-97a2-47e6-b73d-698d540053a7','KAB. KARANGANYAR','kab_karanganyar',13,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (13,'f7340a8a-a4bf-4785-88e3-d2cc0d7c3759','KAB. SRAGEN','kab_sragen',14,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'5854c8dc-18e8-41f1-8b59-b2fc6c48a70c','KAB. GROBOGAN','kab_grobogan',15,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'1b3f9b05-bab6-45e0-995b-089adc6f852f','KAB. BLORA','kab_blora',16,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'00ccb223-9a7d-4c57-809d-c1446e3c78c0','KAB. REMBANG','kab_rembang',17,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'6c634ccf-f228-4666-b513-eac9e23e645b','KAB. PATI','kab_pati',18,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'f4ae7f7b-3f20-489e-88d8-eb792f470c7a','KAB. KUDUS','kab_kudus',19,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'e2ba9cde-9b53-4abf-a704-6f325f97c38e','KAB. JEPARA','kab_jepara',20,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'9ec9bce9-a0dd-4e56-ad64-85686f31b008','KAB. DEMAK','kab_demak',21,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'f70698f0-2136-4b7a-aae3-db3476e46079','KAB. SEMARANG','kab_semarang',22,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'fb9b0a51-3980-47f1-8edf-7b110c5c4635','KAB. TEMANGGUNG','kab_temanggung',23,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (13,'08f35f73-e1b6-40b1-a2ba-60db03dab74b','KAB. KENDAL','kab_kendal',24,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'ba8368cf-4b4b-4078-95e0-b10ff8754a4f','KAB. BATANG','kab_batang',25,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'a424f99e-792a-45d9-a2bd-54323d60b41f','KAB. PEKALONGAN','kab_pekalongan',26,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'cd5e774b-1924-4acd-81fb-9c16794fa8af','KAB. PEMALANG','kab_pemalang',27,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'51f69a2f-eb63-408f-930d-21dc19f5f713','KAB. TEGAL','kab_tegal',28,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'93e94c62-3ef0-48a2-9679-e37a3fefdb6c','KAB. BREBES','kab_brebes',29,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'093de30c-c078-41f1-bc6f-eecec33bcb2b','KOTA MAGELANG','kota_magelang',30,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'8c3b193b-2d90-4851-a202-30c1a27f0d4e','KOTA SURAKARTA','kota_surakarta',31,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'694fe403-5bba-4e38-9014-8b15693d09cb','KOTA SALATIGA','kota_salatiga',32,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'a5d7964c-cd51-43da-b080-358b19039593','KOTA SEMARANG','kota_semarang',33,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (13,'2950149f-70ee-4122-9fb0-a30fbf614165','KOTA PEKALONGAN','kota_pekalongan',34,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (13,'38fe2d8d-79fd-47cb-85f2-6768d2ecde9d','KOTA TEGAL','kota_tegal',35,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (14,'a689da2a-81c4-4848-b41e-02b58d307ab5','KAB. KULON PROGO','kab_kulon_progo',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (14,'c77b53cc-bc98-408c-b981-32eecc4e96e0','KAB. BANTUL','kab_bantul',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (14,'ec421801-6508-47a4-b4fb-11f0ad98a1aa','KAB. GUNUNGKIDUL','kab_gunungkidul',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (14,'f37c2411-88fe-4fa0-809c-1a430bf371b2','KAB. SLEMAN','kab_sleman',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (14,'ee09158d-46e5-434b-996c-e437c5201ee4','KOTA YOGYAKARTA','kota_yogyakarta',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'3b9b9a64-25a2-497d-92fb-49ba4e850423','KAB. PACITAN','kab_pacitan',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'6949ec8f-0aa6-4833-8248-8cd8580c81ca','KAB. PONOROGO','kab_ponorogo',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'2f9ec458-c6f5-479c-ba51-56372fffe5ef','KAB. TRENGGALEK','kab_trenggalek',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (15,'950c6b68-37ee-498b-a1d3-fc3c66af5121','KAB. TULUNGAGUNG','kab_tulungagung',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'274df632-289c-4dae-a3dd-20609cf4d5a4','KAB. BLITAR','kab_blitar',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'24198eb7-d102-45eb-84b4-a58c3bb3cf3b','KAB. KEDIRI','kab_kediri',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'36215837-6270-4ffb-a70d-1746db3562df','KAB. MALANG','kab_malang',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'25bfdcbb-696c-4ad6-8b83-4af6657a374a','KAB. LUMAJANG','kab_lumajang',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'ab28b62a-7d8f-4405-8608-9fb920ba71bf','KAB. JEMBER','kab_jember',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'202e4790-6574-4891-9d6c-7e90deef1433','KAB. BANYUWANGI','kab_banyuwangi',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'7858ac0f-d0fe-486f-abff-12fdd48e600e','KAB. BONDOWOSO','kab_bondowoso',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'9a79f709-c3d6-4c0a-b157-a7e6e15d2463','KAB. SITUBONDO','kab_situbondo',12,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'0d04d212-dade-49fd-b9a4-594c7058afa9','KAB. PROBOLINGGO','kab_probolinggo',13,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (15,'45cdccbd-36cd-4005-9c84-1b9498e5c9b9','KAB. PASURUAN','kab_pasuruan',14,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'b4294f20-6639-42d8-bd5a-267fe89515d3','KAB. SIDOARJO','kab_sidoarjo',15,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'48cc144b-9ce4-4038-abbe-ac1d01123025','KAB. MOJOKERTO','kab_mojokerto',16,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'cbb4a66e-678e-4d0f-9089-65d80a67acc9','KAB. JOMBANG','kab_jombang',17,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'46c18af6-b2a8-4390-a896-98e9e1fcc3b3','KAB. NGANJUK','kab_nganjuk',18,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'e8ea60ba-3cf3-42b2-8d14-d8c1bb7b7eeb','KAB. MADIUN','kab_madiun',19,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'d6a8710b-9249-46d1-8710-d2e8b493c064','KAB. MAGETAN','kab_magetan',20,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'7b287ff2-84a2-470d-8ad9-2da2b33ae3b3','KAB. NGAWI','kab_ngawi',21,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'c6d06a92-7014-49b6-a681-ec13fbe904ba','KAB. BOJONEGORO','kab_bojonegoro',22,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'b04348fe-bf33-4ca6-9c6c-0c464fedfe69','KAB. TUBAN','kab_tuban',23,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (15,'fc7c87b9-d94f-45e9-adc2-b9ac8ec7c2c9','KAB. LAMONGAN','kab_lamongan',24,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'3407376b-d8c3-4108-a8ba-5eb8e70fe3bc','KAB. GRESIK','kab_gresik',25,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'44728b87-d61f-4f9f-b26f-b419ed1d5f88','KAB. BANGKALAN','kab_bangkalan',26,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'cf6bf4f5-36a8-477d-832f-28985c481cbf','KAB. SAMPANG','kab_sampang',27,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'6475c94f-17ac-4cd1-a99b-71e46fae78cd','KAB. PAMEKASAN','kab_pamekasan',28,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'87834e27-04a9-4148-8d90-22f7358162ed','KAB. SUMENEP','kab_sumenep',29,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'84addaa5-a27f-4127-9270-4fcda2993ebf','KOTA KEDIRI','kota_kediri',30,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'907d3d98-951d-49f5-b0d0-4cf8752cd8fc','KOTA BLITAR','kota_blitar',31,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'da209179-27a2-467a-a456-94042980ce1a','KOTA MALANG','kota_malang',32,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'50fb1452-167c-4cca-af8a-6ea1e3389d75','KOTA PROBOLINGGO','kota_probolinggo',33,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (15,'92c7ba1e-b955-457d-90e9-d7271ef7f918','KOTA PASURUAN','kota_pasuruan',34,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'018d1031-bf9b-455f-bdbe-557f13923d3f','KOTA MOJOKERTO','kota_mojokerto',35,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'c1fb1339-06e4-4c21-8083-2b616e2fbebc','KOTA MADIUN','kota_madiun',36,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'701f3fa4-613e-48a1-a789-452d58105b74','KOTA SURABAYA','kota_surabaya',37,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (15,'e5a28884-a752-41ff-adc5-3b9591335d60','KOTA BATU','kota_batu',38,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (16,'368047c0-a9b7-4e65-8620-feeb975748d5','KAB. PANDEGLANG','kab_pandeglang',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (16,'de6ce6ac-cef2-464f-8e7d-87200ede7aac','KAB. LEBAK','kab_lebak',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (16,'e3d1d25b-63fb-448b-b1da-8c6eca9bd053','KAB. TANGERANG','kab_tangerang',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (16,'794d56ac-3081-4c53-bf31-9b0672d0e40d','KAB. SERANG','kab_serang',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (16,'ab3a292e-87e3-4d08-8e59-7e9b5209ea6f','KOTA TANGERANG','kota_tangerang',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (16,'8e264a40-8110-4995-af9c-0f05c7a1f7a6','KOTA CILEGON','kota_cilegon',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (16,'7d65b1fa-cf11-4208-a1b9-bd804692ee0e','KOTA SERANG','kota_serang',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (16,'64526a03-6315-4cfc-9ace-df64db3aef74','KOTA TANGERANG SELATAN','kota_tangerang_selatan',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (17,'82b12f84-1d6a-4463-aaee-8d6c90c951b0','KAB. JEMBRANA','kab_jembrana',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (17,'42832d32-43e2-4ae6-a8f5-3229e3aa7340','KAB. TABANAN','kab_tabanan',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (17,'74e19226-7522-4c97-bc3e-a13649f9763c','KAB. BADUNG','kab_badung',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (17,'8caf9464-412b-43d0-ba85-aba6c61addb9','KAB. GIANYAR','kab_gianyar',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (17,'8707be71-6358-4c17-8611-1035be7a56dd','KAB. KLUNGKUNG','kab_klungkung',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (17,'13527619-45f2-4782-bf0f-f49b5aa904ec','KAB. BANGLI','kab_bangli',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (17,'64a5fb48-9e9a-4a06-82d5-41fd8e16f0a3','KAB. KARANGASEM','kab_karangasem',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (17,'2d1c1c5f-f3e9-45e4-b4e0-d1cb9c6b32fd','KAB. BULELENG','kab_buleleng',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (17,'e6f0143e-15b5-4b65-a3da-b051b7dfb8fd','KOTA DENPASAR','kota_denpasar',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (18,'07540c72-3ccf-4596-85bd-793e626f91e9','KAB. LOMBOK BARAT','kab_lombok_barat',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (18,'65cbdd5f-651f-42b8-9699-a3d1c0c961ba','KAB. LOMBOK TENGAH','kab_lombok_tengah',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (18,'8a75f1d0-f451-42ac-8fd6-fca7a996c6de','KAB. LOMBOK TIMUR','kab_lombok_timur',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (18,'c4cd11bd-a180-4be5-b0f6-db80b6279c1f','KAB. SUMBAWA','kab_sumbawa',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (18,'b8ccfebf-ac33-46de-8119-fd0c65c8d3d5','KAB. DOMPU','kab_dompu',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (18,'4efd5ba2-ea41-45fb-b789-c1c63e23ac2c','KAB. BIMA','kab_bima',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (18,'c984ea4e-a29e-43fc-abaa-2fcb4f97fb52','KAB. SUMBAWA BARAT','kab_sumbawa_barat',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (18,'85dd6c14-8123-4427-9d15-d87cd754d84f','KAB. LOMBOK UTARA','kab_lombok_utara',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (18,'9a672a5e-bd7f-46c1-9e2e-888cab04f11c','KOTA MATARAM','kota_mataram',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (18,'b6c386f8-3349-436e-8dca-f0308e2a9f3e','KOTA BIMA','kota_bima',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'b715197f-c09b-4d55-9d80-a742dc2da95a','KAB. SUMBA BARAT','kab_sumba_barat',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'a6868273-0928-46fb-adca-2d469c1793de','KAB. SUMBA TIMUR','kab_sumba_timur',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'d8ef3ee2-7a1b-432e-8f87-25580a6ac979','KAB. KUPANG','kab_kupang',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'d57d1952-63bb-485f-b51e-8098e2dcb104','KAB TIMOR TENGAH SELATAN','kab_timor_tengah_selatan',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'e0a3976a-a7e1-4109-b1ca-cce0f4b68da7','KAB. TIMOR TENGAH UTARA','kab_timor_tengah_utara',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'aac81395-fb53-4f45-a17e-b2f6e74226bc','KAB. BELU','kab_belu',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'3b3599f9-39c1-4029-bfba-197362d09df7','KAB. ALOR','kab_alor',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'021ae32a-3cd4-4934-b38a-9c7b21dc90f2','KAB. LEMBATA','kab_lembata',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (19,'91d20243-28e6-4fa8-b866-e067789576d1','KAB. FLORES TIMUR','kab_flores_timur',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'17e3bf40-edeb-4b19-af7c-ad62b63a07b8','KAB. SIKKA','kab_sikka',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'c2f8aa72-96d9-4a4f-9e50-4c7f99ac2d55','KAB. ENDE','kab_ende',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'3c06267d-affd-4399-8b8e-7ad9299cd024','KAB. NGADA','kab_ngada',12,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'d316bbde-5cbf-473a-b59a-816684fc30a1','KAB. MANGGARAI','kab_manggarai',13,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'f666ee13-c923-49b2-bf88-6f3209fd200d','KAB. ROTE NDAO','kab_rote_ndao',14,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'8ce2a8d9-0582-4ade-99aa-f78c9be43ef0','KAB. MANGGARAI BARAT','kab_manggarai_barat',15,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'989e3b3d-eb50-4911-b629-09531726c485','KAB. SUMBA TENGAH','kab_sumba_tengah',16,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'1fb55a2d-af0e-4d5a-9df2-1d88fb7e47b1','KAB. SUMBA BARAT DAYA','kab_sumba_barat_daya',17,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'f869f4fa-ad3a-4008-ae38-7a9ebc705af5','KAB. NAGEKEO','kab_nagekeo',18,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (19,'096d4eb9-e95e-48f6-9eab-1c060682ef4f','KAB. MANGGARAI TIMUR','kab_manggarai_timur',19,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'87126abf-9ad6-4556-8c6f-5399f6674799','KAB. SABU RAIJUA','kab_sabu_raijua',20,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'7d301585-4372-4c9a-854f-f5e100930b7f','KAB. MALAKA','kab_malaka',21,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (19,'181270e4-a7f4-42ac-b35f-2312eb961eae','KOTA KUPANG','kota_kupang',22,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (20,'4aa23b89-b9df-4dab-8d29-3624d7bbd197','KAB. SAMBAS','kab_sambas',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (20,'97c0a1f9-f458-4653-a23b-be05bcf253b9','KAB. BENGKAYANG','kab_bengkayang',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (20,'d9c8533a-62e9-4254-8b20-d55666efae7b','KAB. LANDAK','kab_landak',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (20,'18dac3ba-2302-46f1-b43e-4bf8dce90783','KAB. MEMPAWAH','kab_mempawah',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (20,'bba100a0-2023-4b21-9b04-bf98369a150e','KAB. SANGGAU','kab_sanggau',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (20,'8f729f97-4d25-4667-a888-6fadf91d2cd8','KAB. KETAPANG','kab_ketapang',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (20,'b9193902-32e7-4018-afa5-a9b15b1b1fa3','KAB. SINTANG','kab_sintang',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (20,'da09b859-7b96-4979-918c-6720b0bd0e01','KAB. KAPUAS HULU','kab_kapuas_hulu',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (20,'e1f3e2f7-4801-417f-bf07-6a419c45dcc9','KAB. SEKADAU','kab_sekadau',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (20,'73a8aaa4-654c-4607-a137-6029d37289a4','KAB. MELAWI','kab_melawi',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (20,'14b7217a-afaf-4101-8274-2ba0f3838a2a','KAB. KAYONG UTARA','kab_kayong_utara',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (20,'ab22441b-9be8-40e2-afe4-023730106ecb','KAB. KUBU RAYA','kab_kubu_raya',12,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (20,'832b447c-5c59-4d8b-9cd8-a03a8170e93b','KOTA PONTIANAK','kota_pontianak',13,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (20,'97361643-c9ac-43b4-ad11-1bafd71938e2','KOTA SINGKAWANG','kota_singkawang',14,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (21,'ef95f693-90bb-4ccc-a536-f027170f402d','KAB. KOTAWARINGIN BARAT','kab_kotawaringin_barat',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (21,'dbbf796b-ab5e-4ef4-97b2-bdd216f7ce08','KAB. KOTAWARINGIN TIMUR','kab_kotawaringin_timur',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (21,'b6023e32-5968-40ff-a9e7-ebdf6b640160','KAB. KAPUAS','kab_kapuas',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (21,'c7c0ca54-bbe8-4c60-869f-0dc3dbcc8769','KAB. BARITO SELATAN','kab_barito_selatan',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (21,'b0e2d2f1-9541-4d43-8cb1-dc4bef390fda','KAB. BARITO UTARA','kab_barito_utara',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (21,'7b26d534-861e-4c46-b65a-55769f257f0e','KAB. SUKAMARA','kab_sukamara',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (21,'afb65e1f-08e0-4c93-8aec-82bade4a10a7','KAB. LAMANDAU','kab_lamandau',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (21,'a8c89758-b2bd-40c8-9c4a-149d8a183769','KAB. SERUYAN','kab_seruyan',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (21,'6243df8b-bbfd-4116-b9ec-4b7940755411','KAB. KATINGAN','kab_katingan',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (21,'86daba54-9ac2-4038-bf73-ec8b7291f20a','KAB. PULANG PISAU','kab_pulang_pisau',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (21,'acc75410-7e9d-4478-8be2-baf737732cd3','KAB. GUNUNG MAS','kab_gunung_mas',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (21,'3c6f3a4b-c829-4275-a444-debb2bba3c93','KAB. BARITO TIMUR','kab_barito_timur',12,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (21,'be2030c4-846d-4d69-b8c7-e7c19e6550f9','KAB. MURUNG RAYA','kab_murung_raya',13,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (21,'b967c495-f879-47b0-80c2-a81591e5e10a','KOTA PALANGKARAYA','kota_palangkaraya',14,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (22,'6ebbab15-4e18-404c-8f40-727381d3fdc0','KAB. TANAH LAUT','kab_tanah_laut',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (22,'743b64e0-268e-4c7b-bf5e-bfc9aa00ce4b','KAB. KOTABARU','kab_kotabaru',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (22,'f6e1551b-d28b-437c-a10c-ac0ad224c061','KAB. BANJAR','kab_banjar',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (22,'75c798a9-9811-438a-a594-07c52e27c11b','KAB. BARITO KUALA','kab_barito_kuala',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (22,'6a120643-06e4-4949-a7bf-c2f7edc0ac9b','KAB. TAPIN','kab_tapin',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (22,'502dd1de-1c53-415e-846c-a880bead153d','KAB. HULU SUNGAI SELATAN','kab_hulu_sungai_selatan',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (22,'1bb592c7-3c92-4ce6-8b98-af667e93ccb1','KAB. HULU SUNGAI TENGAH','kab_hulu_sungai_tengah',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (22,'d6ab9aa9-7af2-457c-9640-aabc730fe89a','KAB. HULU SUNGAI UTARA','kab_hulu_sungai_utara',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (22,'5bb9c258-e422-467a-87e4-3c771e3925fa','KAB. TABALONG','kab_tabalong',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (22,'11a4091c-8194-4021-a7fd-30eb737d5aba','KAB. TANAH BUMBU','kab_tanah_bumbu',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (22,'b7d52e23-2546-488a-a0f8-4ac6e043f7fd','KAB. BALANGAN','kab_balangan',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (22,'201d6be1-4fef-452e-be70-40e74630d34d','KOTA BANJARMASIN','kota_banjarmasin',12,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (22,'824930e3-b56c-4e1f-8972-0ddc5276d595','KOTA BANJARBARU','kota_banjarbaru',13,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (23,'2cff1552-eb99-499d-8b82-8cdcc393358a','KAB. PASER','kab_paser',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (23,'d8d65f50-ea58-4193-b65f-5d8da0da68ce','KAB. KUTAI BARAT','kab_kutai_barat',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (23,'7c7cb671-7925-4cdb-9aec-06e6d6a91c39','KAB. KUTAI KARTANEGARA','kab_kutai_kartanegara',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (23,'93ffad60-1565-4083-95c8-f02d2c0b41f9','KAB. KUTAI TIMUR','kab_kutai_timur',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (23,'d05a83a4-1f8a-4201-830a-a61ef51de57a','KAB. BERAU','kab_berau',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (23,'6453f059-6a3d-4be0-9030-8cacc6ede9b1','KAB. PENAJAM PASER UTARA','kab_penajam_paser_utara',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (23,'35531044-1a8e-46a6-94b6-49f019a498a2','KAB. MAHAKAM ULU','kab_mahakam_ulu',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (23,'c3cad112-47fd-4ec8-9bc6-39e97929bff3','KOTA BALIKPAPAN','kota_balikpapan',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (23,'4345e2b0-1b3e-4acb-a3ec-1f23aee61e2e','KOTA SAMARINDA','kota_samarinda',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (23,'f5b82983-9b8c-4b76-a504-ddf153d569d3','KOTA BONTANG','kota_bontang',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (24,'d58fbcb1-fb37-41e7-9079-c420fedfef1e','KAB. MALINAU','kab_malinau',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (24,'f2e9e600-c9bf-443e-b635-6ef7287049d7','KAB. BULUNGAN','kab_bulungan',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (24,'f86fdac3-0bfc-43c2-b620-d876d78a64fc','KAB. TANA TIDUNG','kab_tana_tidung',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (24,'113c8fd9-511d-4724-afbf-546a2665143d','KAB. NUNUKAN','kab_nunukan',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (24,'f6a58f3d-885d-4603-9acb-09a925259e6d','KOTA TARAKAN','kota_tarakan',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (25,'87f5c72a-8b67-498d-bedf-7647ae9f62b4','KAB. BOLAANG MONGONDOW','kab_bolaang_mongondow',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (25,'d9c21224-d4dd-4e9b-98ac-51059eff6c7e','KAB. MINAHASA','kab_minahasa',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (25,'e309f6e1-8c01-4761-88ec-4b9d1bdb7d76','KAB. KEPULAUAN SANGIHE','kab_kepulauan_sangihe',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (25,'d6d07ed8-8783-4a49-86ee-824682f4c06b','KAB. KEPULAUAN TALAUD','kab_kepulauan_talaud',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (25,'1ea88ec6-0c29-4a37-8005-49e637e2a165','KAB. MINAHASA SELATAN','kab_minahasa_selatan',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (25,'58626eb3-b233-47ea-9856-7de64cd5ff5d','KAB. MINAHASA UTARA','kab_minahasa_utara',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (25,'09894c7d-7b69-47a1-8d2f-32a0c95a7bb1','KAB. BOLAANG MONGONDOW UTARA','kab_bolaang_mongondow_utara',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (25,'5444d345-c209-4f4a-aa02-f155c90fa78c','KAB. KEP. SIAU TAGULANDANG BIARO','kab_kep_siau_tagulandang_biaro',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (25,'fe74c9c6-3919-43a1-8405-6a89606fdeaa','KAB. MINAHASA TENGGARA','kab_minahasa_tenggara',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (25,'3e510147-ce68-4a3a-a2f4-9d825a2cf7f1','KAB. BOLAANG MONGONDOW SELATAN','kab_bolaang_mongondow_selatan',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (25,'8ad3b27f-a49d-4e65-a907-2264fbf15fb0','KAB. BOLAANG MONGONDOW TIMUR','kab_bolaang_mongondow_timur',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (25,'99e0549a-1954-4e9d-8e4a-a2cfad96913c','KOTA MANADO','kota_manado',12,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (25,'89aa9eac-2396-4875-a579-e64f8b78158e','KOTA BITUNG','kota_bitung',13,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (25,'42b93d73-5636-4d6a-a2ae-b6f75fe8e227','KOTA TOMOHON','kota_tomohon',14,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (25,'c46cc4f9-3073-4ace-9ac8-bf1caef94a6a','KOTA KOTAMOBAGU','kota_kotamobagu',15,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (26,'07aae2b9-dda6-494e-9e56-21803bb3e1ae','KAB. BANGGAI KEPULAUAN','kab_banggai_kepulauan',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (26,'04ab6761-f85f-4d4d-b0af-21b4170dcfd7','KAB. BANGGAI','kab_banggai',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (26,'1905e239-3d9d-48ee-b8e5-1ec46612caef','KAB. MOROWALI','kab_morowali',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (26,'cf062129-067b-4fa7-ba7f-1ae12d450a10','KAB. POSO','kab_poso',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (26,'fd05d489-cc54-4954-b079-482ded5e92f8','KAB. DONGGALA','kab_donggala',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (26,'0fded55a-6d4e-40fb-84cb-3e9b77db2868','KAB. TOLI TOLI','kab_toli_toli',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (26,'87c08fb4-d669-4510-8e9d-aa8423b9f796','KAB. BUOL','kab_buol',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (26,'07523942-adbf-44b5-abf2-e89772d10984','KAB. PARIGI MOUTONG','kab_parigi_moutong',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (26,'65e11885-96e2-4106-84dc-4f9a3e847d83','KAB. TOJO UNA UNA','kab_tojo_una_una',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (26,'5d6577e3-18e8-49c0-a375-26641e735f58','KAB. SIGI','kab_sigi',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (26,'54ec2fc6-72df-4bf2-b0d3-e6f9f268bebc','KAB. BANGGAI LAUT','kab_banggai_laut',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (26,'fa21a157-4eee-41d8-b7a3-1139fe9770e9','KAB. MOROWALI UTARA','kab_morowali_utara',12,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (26,'46f0216f-49b7-4e2c-ac59-9efc9b374bb3','KOTA PALU','kota_palu',13,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'543a744a-8499-4240-ad82-3b87fa8391b0','KAB. KEPULAUAN SELAYAR','kab_kepulauan_selayar',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'2c9ca928-5e9f-410d-905d-e0786696d95d','KAB. BULUKUMBA','kab_bulukumba',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (27,'e1e35eb6-37cd-4ca1-bef5-8b2703e89e61','KAB. BANTAENG','kab_bantaeng',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'bf19d3d4-5edc-45da-abe8-7d327cc92d6b','KAB. JENEPONTO','kab_jeneponto',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'be803a9a-10b4-48d3-967d-cdd1c35d99d3','KAB. TAKALAR','kab_takalar',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'c435d87e-82c6-4a71-886d-6b72b82a73fa','KAB. GOWA','kab_gowa',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'6630b59a-fed8-4260-b000-1dc786454cb6','KAB. SINJAI','kab_sinjai',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'16dceefc-ecc8-4a1c-8928-a7537be8d05d','KAB. MAROS','kab_maros',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'ef1087dd-248f-4f1f-b691-ac6af6bb6bed','KAB. PANGKAJENE DAN KEPULAUAN','kab_pangkajene_dan_kepulauan',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'24002bc8-2675-4be8-b89a-65ca3ecb6fa3','KAB. BARRU','kab_barru',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'a9bfb920-f3ca-49f5-a666-ece9ee79ac70','KAB. BONE','kab_bone',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'50872f8a-95b8-4d3f-9405-008b7349428e','KAB. SOPPENG','kab_soppeng',12,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (27,'7092b133-28a8-4b16-bedb-fafb112fd335','KAB. WAJO','kab_wajo',13,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'d701086a-53a6-4c40-a8cb-6619cd7d280e','KAB. SIDENRENG RAPPANG','kab_sidenreng_rappang',14,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'4423343c-da64-424e-a8dd-00654c23dbac','KAB. PINRANG','kab_pinrang',15,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'21bcceb6-0fce-4ee1-a5f2-48e4b112f2da','KAB. ENREKANG','kab_enrekang',16,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'a065295c-fcec-4f93-add2-398c2d4f7144','KAB. LUWU','kab_luwu',17,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'78067b18-cfbe-497a-9a37-ebf0ed1a8380','KAB. TANA TORAJA','kab_tana_toraja',18,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'3a43c4d0-fa2f-4ab1-bedb-8a78ae1200a9','KAB. LUWU UTARA','kab_luwu_utara',19,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'2b5e8165-8bfd-4c19-8fcb-4b58a72abd15','KAB. LUWU TIMUR','kab_luwu_timur',20,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'5e044bb5-9d9b-4bef-9212-b998d4045b7a','KAB. TORAJA UTARA','kab_toraja_utara',21,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'1ea496a6-9366-4c9e-9c3f-aad45e6bb50d','KOTA MAKASSAR','kota_makassar',22,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (27,'fab4e9fa-0517-4995-9833-c0eee8dd161f','KOTA PAREPARE','kota_parepare',23,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (27,'48d89a06-434a-485c-86af-63e32616227a','KOTA PALOPO','kota_palopo',24,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (28,'40a9ff4c-a970-4151-acae-a0b82e9a84c7','KAB. BUTON','kab_buton',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (28,'b543a0bb-f94e-4c91-a430-4349eb49c452','KAB. MUNA','kab_muna',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (28,'0f4ed58d-362b-4359-85a0-6427864141df','KAB. KONAWE','kab_konawe',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (28,'9b10e2e0-70c1-404d-bae9-313cc22d18f5','KAB. KOLAKA','kab_kolaka',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (28,'f765ae7c-11e8-4b0f-877f-2340320758e4','KAB. KONAWE SELATAN','kab_konawe_selatan',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (28,'1fc3b113-36e9-490a-8698-c48e98fd8217','KAB. BOMBANA','kab_bombana',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (28,'45f38801-5db2-4c6f-9649-9146d31656b1','KAB. WAKATOBI','kab_wakatobi',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (28,'69c06025-8eaa-4756-abb1-f90d33e2646d','KAB. KOLAKA UTARA','kab_kolaka_utara',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (28,'8a4a019a-8ec2-4ead-a7d2-19afeee98925','KAB. BUTON UTARA','kab_buton_utara',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (28,'052fd6f3-c13e-4278-9df5-2bb411fcadb4','KAB. KONAWE UTARA','kab_konawe_utara',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (28,'d1bc4b83-f124-428d-b883-2c1ee8c5282c','KAB. KOLAKA TIMUR','kab_kolaka_timur',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (28,'3f995a19-3981-44aa-abad-77826375a488','KAB. KONAWE KEPULAUAN','kab_konawe_kepulauan',12,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (28,'a0dd5420-4d72-4861-855d-91bedb384a0d','KAB. MUNA BARAT','kab_muna_barat',13,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (28,'2f766f5c-c1f1-4628-8a2d-7f1af23936d1','KAB. BUTON TENGAH','kab_buton_tengah',14,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (28,'1a2d5301-ae5a-4ae3-b662-0cfe05c731a3','KAB. BUTON SELATAN','kab_buton_selatan',15,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (28,'a60c944d-5191-44b1-969c-f27f25d9b06e','KOTA KENDARI','kota_kendari',16,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (28,'7bda2ae6-af65-40fe-aec2-909662f6f4d9','KOTA BAU BAU','kota_bau_bau',17,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (29,'50ec5e21-4ea3-44c8-adf8-ba1182b3eaeb','KAB. BOALEMO','kab_boalemo',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (29,'f266bbce-72a7-4771-8b80-b80729e5b74c','KAB. GORONTALO','kab_gorontalo',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (29,'1be89bb5-c0fd-460b-b4d3-58b013f83b52','KAB. POHUWATO','kab_pohuwato',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (29,'9b6c1467-4343-4132-8217-dc1526dde748','KAB. BONE BOLANGO','kab_bone_bolango',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (29,'2b580b72-b3d3-4ee3-9f62-1c0d0955c152','KAB. GORONTALO UTARA','kab_gorontalo_utara',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (29,'b968db8f-65ca-4003-a04e-0a93f198399f','KOTA GORONTALO','kota_gorontalo',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (30,'d26b4bd8-bc58-4508-823b-d605a7cc1cc7','KAB. MAJENE','kab_majene',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (30,'5291e87a-1bb8-41ca-9083-fdae47db8379','KAB. POLEWALI MANDAR','kab_polewali_mandar',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (30,'611bbf66-02e0-4265-99f8-62cb77893037','KAB. MAMASA','kab_mamasa',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (30,'eba6dbc1-41f7-4fc5-a5e7-9af9b3424849','KAB. MAMUJU','kab_mamuju',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (30,'0a19dbac-c6b4-4437-90ac-9dcce96220b9','KAB. PASANGKAYU','kab_pasangkayu',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (30,'ead45103-14f4-4700-96db-824d5d1bd6a8','KAB. MAMUJU TENGAH','kab_mamuju_tengah',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (31,'0f8cc080-588a-460d-9fc5-2cc8c78f019b','KAB. KEPULAUAN TANIMBAR','kab_kepulauan_tanimbar',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (31,'3fe032cd-dc0f-4680-8dae-e7e6c7be2a16','KAB. MALUKU TENGGARA','kab_maluku_tenggara',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (31,'8b6c3bdf-c7e1-4907-9b38-b5d67a8505cc','KAB. MALUKU TENGAH','kab_maluku_tengah',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (31,'61a977d3-12ba-4e05-8712-d799b7480bf7','KAB. BURU','kab_buru',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (31,'1c2fc243-d158-431a-8b3c-9b0fdfa78f6f','KAB. KEPULAUAN ARU','kab_kepulauan_aru',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (31,'3bcf0945-5567-4027-b112-eff2e7d3eabb','KAB. SERAM BAGIAN BARAT','kab_seram_bagian_barat',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (31,'f5c2f5d6-5dcf-41ac-834c-0e5e51a2905c','KAB. SERAM BAGIAN TIMUR','kab_seram_bagian_timur',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (31,'4d5bc09d-755d-4793-8bf4-41de4c8b0dcc','KAB. MALUKU BARAT DAYA','kab_maluku_barat_daya',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (31,'9f84b054-ef68-4f2c-b25d-2e74d80cbb74','KAB. BURU SELATAN','kab_buru_selatan',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (31,'4748c33b-05ca-4db5-aff2-b7dbeae82fb3','KOTA AMBON','kota_ambon',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (31,'a5956648-7870-4c5f-aab5-04de50168218','KOTA TUAL','kota_tual',11,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (32,'7b5e7218-b4fb-478e-9a67-ad4f358d8b4f','KAB. HALMAHERA BARAT','kab_halmahera_barat',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (32,'e7bfb646-69ff-43bd-887f-2b8a47381f20','KAB. HALMAHERA TENGAH','kab_halmahera_tengah',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (32,'b586c44a-add0-459e-afe5-246d8df399ea','KAB. KEPULAUAN SULA','kab_kepulauan_sula',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (32,'0d088c66-621a-407d-806c-125a0c2f0c92','KAB. HALMAHERA SELATAN','kab_halmahera_selatan',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (32,'4cdd8905-05cc-495f-ac26-52b80972795f','KAB. HALMAHERA UTARA','kab_halmahera_utara',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (32,'b01816d8-3e46-4b3f-b698-6471e75b1bb4','KAB. HALMAHERA TIMUR','kab_halmahera_timur',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (32,'70599d55-5bf8-41a4-97f7-371f38a7fccc','KAB. PULAU MOROTAI','kab_pulau_morotai',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (32,'1ecc478f-117d-4167-8d4c-87c6fe4c6624','KAB. PULAU TALIABU','kab_pulau_taliabu',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (32,'61d0b512-63dc-48c5-a5ac-aaa21f77e0c6','KOTA TERNATE','kota_ternate',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (32,'300644ba-0558-4031-a966-47589193e85f','KOTA TIDORE KEPULAUAN','kota_tidore_kepulauan',10,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (33,'d01358d0-5182-4276-b11d-cfb539e29c92','KAB. FAK FAK','kab_fak_fak',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (33,'04dfc587-2520-404b-a97e-ff5b610c3382','KAB. KAIMANA','kab_kaimana',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (33,'71b31bb1-37e6-4cdd-8688-c7f68c69cf47','KAB. TELUK WONDAMA','kab_teluk_wondama',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (33,'657e9ead-1cb3-41f1-9130-a6519e8463f1','KAB. TELUK BINTUNI','kab_teluk_bintuni',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (33,'908fd3a7-1840-4f4b-83b6-e1f71ac16a0f','KAB. MANOKWARI','kab_manokwari',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (33,'63f4f82e-9624-4339-9922-8c860ef78274','KAB. MANOKWARI SELATAN','kab_manokwari_selatan',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (33,'2cacfd64-eabd-4f9d-bb60-338ead2f9121','KAB. PEGUNUNGAN ARFAK','kab_pegunungan_arfak',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (34,'1a1385fb-c71e-4836-ae3b-8b520aceca84','KAB. RAJA AMPAT','kab_raja_ampat',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (34,'940a6a77-40b1-46b2-9a18-9da7d0c65eca','KAB. SORONG','kab_sorong',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (34,'a3eb48fd-b55d-4d74-95b1-6718e62eadc2','KAB. SORONG SELATAN','kab_sorong_selatan',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (34,'73c00e74-ef05-4711-ac86-bc37bb922b4a','KAB. MAYBRAT','kab_maybrat',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (34,'3853aa8f-ef05-454f-b602-40bf50e490bf','KAB. TAMBRAUW','kab_tambrauw',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (34,'676fd274-81f2-4077-a932-f20f9dc8e877','KOTA SORONG','kota_sorong',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (35,'c219de90-338c-40a6-bbf4-d3e6f6f8f2db','KAB. JAYAPURA','kab_jayapura',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (35,'9f493cb9-5e94-4a31-a94a-05e565231fed','KAB. KEPULAUAN YAPEN','kab_kepulauan_yapen',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (35,'dc06c9e9-9971-44dc-a8b9-6ff1c03001d3','KAB. BIAK NUMFOR','kab_biak_numfor',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (35,'0720f00f-3e9e-4dc6-bf9e-7b3bed89a9cb','KAB. SARMI','kab_sarmi',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (35,'0372d059-19cd-4ab7-acce-a85c0cc39311','KAB. KEEROM','kab_keerom',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (35,'e1e1708e-1f0e-49f2-bf81-0b8317d78a8a','KAB. WAROPEN','kab_waropen',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (35,'56037d8d-ae84-4b05-aeac-b85d2a9141a8','KAB. SUPIORI','kab_supiori',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (35,'d966bc16-e1df-4b79-b00a-e8af4ccd3faa','KAB. MAMBERAMO RAYA','kab_mamberamo_raya',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (35,'e18ceeba-e3c7-4fd9-8459-0b1e2eaf2869','KOTA JAYAPURA','kota_jayapura',9,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (36,'47fdfaf3-d79e-4f44-b4f9-6482c1dfd9d9','KAB. MERAUKE','kab_merauke',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (36,'efcf3975-55c4-4e02-97d2-b486ab0038c3','KAB. BOVEN DIGOEL','kab_boven_digoel',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (36,'bfc51118-815b-4f51-acf2-022ac646a587','KAB. MAPPI','kab_mappi',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (36,'dc29e42f-a035-4dc2-ae99-535fbb2b3e07','KAB. ASMAT','kab_asmat',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (37,'274f3f7b-ed9c-43a0-8e31-b8ab0949d2ba','KAB. MIMIKA','kab_mimika',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (37,'7eeb0eef-a611-4818-81cd-d0bfa298f627','KAB. DOGIYAI','kab_dogiyai',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (37,'5303c124-f370-4331-903f-e89a7d1cbf0d','KAB. DEIYAI','kab_deiyai',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (37,'e800f30b-b18c-466d-a157-dd5c4c778059','KAB. NABIRE','kab_nabire',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (37,'06a4ce66-1239-42d8-9802-64cbd06e9cc8','KAB. PANIAI','kab_paniai',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (37,'946fea03-5c5e-4fcf-9d92-073f81b55b42','KAB. INTAN JAYA','kab_intan_jaya',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (37,'713d37c6-9025-4127-90b1-aecae295c68e','KAB. PUNCAK','kab_puncak',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (37,'228a8580-c2c7-4e5e-8a89-76b1aceb1c7b','KAB. PUNCAK JAYA','kab_puncak_jaya',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (38,'ca3d0d72-9aec-42cf-90bb-2d34e4c67cc2','KAB. NDUGA','kab_nduga',1,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (38,'2f78e2e6-0958-4053-ac8f-e8c499f7539d','KAB. JAYAWIJAYA','kab_jayawijaya',2,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (38,'77a93e94-8103-4653-a9ca-38421ed57c76','KAB. LANNY JAYA','kab_lanny_jaya',3,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (38,'2c1dd063-257f-41f1-9099-cec3b5c2bd74','KAB. TOLIKARA','kab_tolikara',4,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
INSERT INTO public.regency_ms (province_id,regency_uuid,regency_title,regency_code,regency_order,regency_show,created_at,updated_at,deleted_at) VALUES
	 (38,'ead36915-0883-44d6-9834-2fe1fb8e9c6a','KAB. MAMBERAMO TENGAH','kab_mamberamo_tengah',5,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (38,'cfefea0d-fc8a-44c8-aac4-80d98361abf2','KAB. YALIMO','kab_yalimo',6,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (38,'e484c51a-682f-4d99-8cd5-fc6a7909fc85','KAB. YAHUKIMO','kab_yahukimo',7,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL),
	 (38,'240b8a98-65b4-42c7-a3db-abc57ab5a27d','KAB. PEGUNUNGAN BINTANG','kab_pegunungan_bintang',8,true,'2026-01-13 13:57:37','2026-01-13 13:57:37',NULL);
