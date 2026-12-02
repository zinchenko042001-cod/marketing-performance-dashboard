with facebook_ads as (
select
	fabd.ad_date,
	fc.campaign_name,
	fa.adset_name,
	fabd.spend,
	fabd.impressions,
	fabd.reach,
	fabd.clicks,
	fabd.leads,
	fabd.value,
	case
		when substring(lower(fabd.url_parameters)
from 'utm_campaign=([^&]*)') is null
		or substring(lower(fabd.url_parameters)
from 'utm_campaign=([^&]*)') in ('', 'nan')
then null
		else pg_temp.decode_url_part(substring(lower(fabd.url_parameters)
from 'utm_campaign=([^&]*)'))
	end as utm_campaign,
	'Facebook' as source
from
	facebook_ads_basic_daily fabd
left join facebook_campaign fc
on
	fabd.campaign_id = fc.campaign_id
left join facebook_adset fa
on
	fabd.adset_id = fa.adset_id), 
google_ads as (
select
	gabd.ad_date,
	gabd.campaign_name,
	gabd.adset_name,
	gabd.spend,
	gabd.impressions,
	gabd.reach,
	gabd.clicks,
	gabd.leads,
	gabd.value,
	case
		when substring(lower(gabd.url_parameters)
from 'utm_campaign=([^&]*)') is null
		or substring(lower(gabd.url_parameters)
from 'utm_campaign=([^&]*)') in ('', 'nan')
then null
		else pg_temp.decode_url_part(substring(lower(gabd.url_parameters)
from 'utm_campaign=([^&]*)'))
	end as utm_campaign,
	'Google' as source
from
	google_ads_basic_daily gabd),
all_ads as (
select
	*
from
	facebook_ads
union all
select
	*
from
	google_ads)
select
	ad_date,
	campaign_name,
	adset_name,
	utm_campaign,
	source,
	SUM(coalesce(spend, 0)) as total_spend,
	SUM(coalesce(clicks, 0)) as total_clicks,
	SUM(coalesce(impressions, 0)) as total_impressions,
	SUM(coalesce(reach, 0)) as total_reach,
	SUM(coalesce(leads, 0)) as total_leads,
	SUM(coalesce(value, 0)) as total_value
from
	all_ads
group by
	ad_date,
	campaign_name,
	adset_name,
	utm_campaign,
	source;