Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.125
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548279;
	b=5fjoNanhrORBrDLC2Lr5oXFFlbYkA8oiBmp38rdGWKCBIjPDnfi6IGR+nGN+dCwhGk2e
	 mxzGZkMPHe5R+08fgUEZAMEK/VVNqH+BiIPpnmXGM4ZuYkKEAw3eyNlWvfxOm28Ex/yIN
	 r0x+TdtypglUAbgYYMHsLCXPkikel32QJkGxwFpR4ITSZgWUGmi/cojrCQbFrEKySmWVn
	 tPjUJ+AuRukETkXPzZP8AZENHoDlGlUD03xtHCsihju+ra9pI/vO26QqfivrX9yH9/tJ0
	 djv+cdEWsEtrSsdkekSKOktGemXS+9kYLyRYzl2H9NIkRPQYq1tE+29IkRAUUt+8eHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548279;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=nLomYB/oT0l3jVndryhJ+c6ylPsBDSqQV6GOVLMwxvs=;
	b=yda7CcPeLVWvS2vPsQHK7iBl/lizSISEXuoHver2kcG2oCPlwTyQIp5uZ+Z8oAWNCFFe
	 gZUwPFmhCFvqKpNbnaO6Lozw/VfkkfzbN/Q80vtEgQSWdtO+57W1OItTdQMOF0mGJcoJB
	 HiSQMQQUItggsQ9G+s4jgcWOgJ42DxFnfHn1ThBrGPnDH81xSlwOs4mZIFsU/Y+Y39943
	 1cXKMOq8/Xd6M+ihiLhlFoV4jUqf5KtS5vfo2fRKpIi/KILEnu/NOp0RDkrNAZqmcR2lR
	 Juqmq+9I0lIlTXAa0Gir+06/hRD+nQYn/Dafscgd0PM9aDDoAK7NXgD9pRSaFT6V8eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=i0OcfAAo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.125
Received: from LO0P265CU003.outbound.protection.outlook.com (mail-uksouthazon11022125.outbound.protection.outlook.com [52.101.96.125])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A22606A31F
	for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 12:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A22606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=i0OcfAAo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QK8N0OKoPtNn1vykOM1pAtwfRTpJXEOkaSBoWulwFYA53jpE8llGF7Ony6d1Cuq+ttfsDEbk6MpYSjcoRVnlEv+6x/w6Ald3d5ZxCHIIa2KcNbfopjrRqHWG2/hRT86Dz5PX4XFboHmjasyL6nwc8xN4S8FbLicWAiwoFoI5dgV1CsnaMJ7Vsmh2hrFcApIJo3DcBokLueCuCPUw9Sbi8Z+l3nsIrV3gBG1S6yb/2EnoUiAoYkDtF1P+OFDsV8+IGY2KizPFcJygmF+g25AhSBFLXpFE8Rv05inmy1eKB0dcROw5HAjMhIq91n7zJWICfYTL79C62pkFXQ8DsBlVcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nLomYB/oT0l3jVndryhJ+c6ylPsBDSqQV6GOVLMwxvs=;
 b=Xh8oIIM3yFYu2CBLtPb7UZ7b8iVGWYGkco3r5d511vgQkPq+NZ11E6G7ry7qiiWicEn3XwEKsNGpCQw+doxT++hl5hLTRReNpGiFFyQ2xL2wfjeJWuYvpz26xAogsymqPq9BqQR73Jbctmq4mTH4e50ldHINH8lXzrkyAhnVWuwpRAHNYvjqBPQTTvVNT/Od7EqaCSkwqCci+t40RuyhCiDilyBFcjJbLZSFS6jolncazotmEiMw+G+587fhkyztHGn/l6MicN922KFXD5pA5omGxOPy2HtIoOdZM8lCUPm1gp1uLfeasc3/S79lt2+2TS3eXeAdm8hu48tXBhyTww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nLomYB/oT0l3jVndryhJ+c6ylPsBDSqQV6GOVLMwxvs=;
 b=i0OcfAAoJnDik1LUEVA/kOOqgtfbT/U0AaLaomF459JxeSNcNjd2K2ImBk0U3SarAQDN8QMGQvcoWU0Uv/bkKXVg/++RCYDB7lTDVlIldmPhMkeF7uxcLQkp2nAGdsr4AqhgXe9ePNOrOJw/UcZ9pY+hKp7+xdzv7cu4gaX1Hh4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:1dd::12)
 by CWXP265MB3014.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:c2::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 12:44:34 +0000
Received: from LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 ([fe80::2c75:3e95:64e4:65fa]) by LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 ([fe80::2c75:3e95:64e4:65fa%4]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 12:44:34 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 12:44:33 +0000
Message-Id: <DNX85ILJ9FY9.3ORYQ8IUNJ01Q@garyguo.net>
Subject: Re: [PATCH] rust: pin-init: internal: fix MSRV version in
 extract_if FIXME
From: "Gary Guo" <gary@garyguo.net>
To: "Alessio Maroni" <alessiomaroni0@gmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Gary Guo" <gary@garyguo.net>, "Miguel Ojeda"
 <ojeda@kernel.org>
Cc: <rust-for-linux@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261228195515.75956-1-alessiomaroni0@gmail.com>
In-Reply-To: <20261228195515.75956-1-alessiomaroni0@gmail.com>
X-ClientProxiedBy: LO4P123CA0417.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18b::8) To LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:1dd::12)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LO0P265MB4041:EE_|CWXP265MB3014:EE_
X-MS-Office365-Filtering-Correlation-Id: c321a210-ef5b-4a5e-fb12-08df65a97da2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|10070799003|376014|366016|23010399003|1800799024|56012099006|261009223027099003|18002099003|22082099003|261022105027099003|261022115727099003|261022113327099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021130227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	8C7kw4RF7xzddNazGR2W32isDDcMSCYy3m9sjjBR8XpXpZMfySpR22NVq1xCLjFAZSrWhwMSME7xwUy6PDaiJAHJEUCmI288VsiKeW6MR0T9ZnyingLp+eVpRsRsjf/iNlX8c84l+zW0xyZ/2Eqk7HdDnsNQzRpaUhZ9N9jnrcmOnotosDkiJPi57A+3ggU+EKoKDZES/ZtByfrpuqkfbSEwMEg3STkQPP9ANHZW82VVAUJqUQ2ADJ0e5KCJ8vXLwCClVXfOXCypF3+SipQ5pJ13bZoSI8mDXtIry842dwl9r8OeTaI0ngKHVybVY00IPNaryp/PdBGnx1HB+gpJ2ntP3d9SgvuIzYEM12sda4snKH6X6ogpTNgvKYVkhZDGMFl/F+nyyY2hmh5kgoUOJJ3/4ATI80dsZVwHGkXn+oA3d6dfGSF/5VcDQzu0ZwYwFu9zjhSLQwS+iuC1B0ZRoJL1BhfxPiea1A1QWQNqRn2Sz5E20psKdl0/33Zs55MfKSfsqLV8kHfg4QAErPAW98peGMPnSJA4QUww47fC1mIcGCvFyqEqwOTQLsDpRKyItzjxYI7UNb8o5H2cfir+MrTDJ2bwABUqQcxVNsBd35I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(10070799003)(376014)(366016)(23010399003)(1800799024)(56012099006)(261009223027099003)(18002099003)(22082099003)(261022105027099003)(261022115727099003)(261022113327099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021130227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eDg5TmtuRjdrRkorT0xZZHNkdWlGYkpKYVVaY2t0N2Q3b1o2WVd5emNDWUNY?=
 =?utf-8?B?R2dTY1NmVTVTSkhHTkdoR21YN2VObEh4Yng4bURHVU0vMG5hSUNCVlAvL2o3?=
 =?utf-8?B?SmhkaXByZkxWNThya2FITCtUQTFjQjdGWWg5ck5VRCtyQ085RFpKZ3NxYVlB?=
 =?utf-8?B?QWV4ejlxVndCZlk5eEVFa3RHd2w2c0xRT3o2TXQvTzg0OXMrNHI2WHRpdm5J?=
 =?utf-8?B?RWVLaHZpVzhKcUtuNmdSUlBrNktaUWNYMUdaR0twU2RHLzk5Qi90MWkyZDhH?=
 =?utf-8?B?aS9adVE0RmlScWxmNW9ZcStONVUvckQ3ak9nc0QxMXd1T0ZnVE5GbmJnTjIr?=
 =?utf-8?B?ZHd4UTFQSGIxZTVudllSNE1KNTRqYnFLeHpUVEx5aWl2N2Q3SkJ5ZzRLQzFi?=
 =?utf-8?B?cTJ3aEROZGZFcjRlUGF2NFg0SXB0aUxZUXM5VUwyUm15RXl2akhKMHlxWUtJ?=
 =?utf-8?B?T0FtdnR6c0VreFFORWg4T3R4Q2hhRTJGU1hjeFdrVnVuRG9MMUdVZEFqc0ZV?=
 =?utf-8?B?eW4wM0FvdFpucmFlYTkwMU5hM2IwcVlpSGxQTEFqUms3STczSkRGcGtXVUZU?=
 =?utf-8?B?c0hvdnpGMzNwcmpIc1FQK3djMW5zb2tLYWJCZE1xOTdCNXlxVGNJUUxYVWdV?=
 =?utf-8?B?WXhrbzhxa3NJeDJadzgxcDczYlJ0Z1NnTEFKVXV4NFd5RzRETHRsdkVpYXdo?=
 =?utf-8?B?bTVJc2VjYnVValR5LzdRMU9YNXNFZUw3UGFBRmNyaExwRlJtdW9HOUxiQ21q?=
 =?utf-8?B?MmFJQ0FDOFg0ZUl4L1VObDdrVlpJVVUyQVk0S2RvZzNqOGdVek5ZTzdhN2Rm?=
 =?utf-8?B?OTRDZ1BXWWk5QisxTGExdnRXTldoV0p0VmZlUDlTem8yTDBpY24zYjZJbWE2?=
 =?utf-8?B?RGVraUhEVSt2V0pTUFE3My9CSHBxaWQ5OVIxUTZ4SEM2enB5OXM5WVZVZzIz?=
 =?utf-8?B?VWE0eFNFQTBueUk4bkJOdE9KdDdnMU1JZ1F3dk9XWHZOQ051ZXI2VllKcE5Y?=
 =?utf-8?B?NnBCNWtKZEtuaWl1dVlua3MvVkZWMWw2bmZSelMwb1MwY3JlMEV4RENSTzAx?=
 =?utf-8?B?WXZMZFhEbGZDM3JuMTFwUWJkdW9ZRGlEMlRUaW5mTTZYNnhxVGRFQ3NLODBw?=
 =?utf-8?B?YXFYa01zbTBTSE92Y3d4MkVCRVY4RVBhNlNlaHhIaWZPUzR0VXN6NURWYXpW?=
 =?utf-8?B?Y2lQaEUvWVFkSVdEcjlBUlByVEZvMGxYOFo4LzZHWlFjWDA4Y21YSFhtV3FV?=
 =?utf-8?B?K3REUjZiVkdTbFNNNWpCTkh2b1BaSGJsM2daOEVYU1RDcURnVnlzemQyQ2Ez?=
 =?utf-8?B?cGx0SG9zSU1oaGRRNFNYdTdGT1JUeTNTSEYvS0tyYlI3S3BCSUNFWWVaK2lX?=
 =?utf-8?B?OW9uYUVVU2N4dmtmMW1IU05NMWRSS24wMk1wSUQ3VE9KWEdCR3c2aVFSeTNG?=
 =?utf-8?B?c01wRm1FaklKQ3hUTXNNTHFrWEo1RlVJS0Z3cGNmazRoU1pmZlFzMithR2tp?=
 =?utf-8?B?b1lXK3ZrRUMwSlVES0owV1FzbjgvMWhsbDhsMjg3d29iNGtUUU9DWkp6YndF?=
 =?utf-8?B?YmFWcUpxaXE4cDNXQ0d1QnhVaTdiWmkvUXlwN3M1WmduQzVkd1RiOW8wSGdN?=
 =?utf-8?B?eFA4Vi9rUWpGa1J4ZWxTVU0wWTR3S1ZNMTlCQi9nUHN2a0lPOUlQMnJuTzNy?=
 =?utf-8?B?d0s1K20xeHhRWnY5dFRiU0dqYmRoWHBmdmdXMjV2L3RYRDlSN2hwQlc5R1R1?=
 =?utf-8?B?L012L2VNeFpQR0w0cVJUWVVCaDdPRE5QMmVCaWIva2JrZjNTUC85L2JuT0Jx?=
 =?utf-8?B?alhQbE9SRVc3ZmpIU2ZOa2tRN2tQTDFJQ0lZNUZFOUZLQUZIOXFybWZxSmNz?=
 =?utf-8?B?eDdzbDI5cElCaXdQTEtVc0gwSVh6UjVocVJDVkp3TzYwMmFHdklTZEhrbHp1?=
 =?utf-8?B?a2c1VlZLU1JqcjczemdOMlVPN09kT1RTVlJXL0VaVVZ3YnlmNGlrYXFpQ2I0?=
 =?utf-8?B?aDZSS2lPbDNOaXF0VDczN2RtdE1CSjh4dHBsNlNteTlZQkNqUFNnWCs3Mkow?=
 =?utf-8?B?ZDZOcFF1R0RxaUlvL09iWGtUaEVlM0V5cUcwWE1vaGxvMVpMUW9xY0p1Qkox?=
 =?utf-8?B?VnlDSXltQkJGN1ZBZzExb0JiV2FQSFNoNWVjazR4bEJMZjM2M3diQjdTcTlV?=
 =?utf-8?B?Vkd2Q0FuV1dneWc2K1pIZjNibWlwb2JzdENaODc4NFJXVEp0aTZJbzR4UnJu?=
 =?utf-8?B?QjhpeklzTThBSWRtZmVFVjBVc0kvMFExblJzek4ycEFINGNXNmcrSFNPTVhR?=
 =?utf-8?B?NUVtc05oN0hCeTNQUHA5dGFKbjI4L0UycGd3R083b1g5WlhJVDNQa3dTaTl1?=
 =?utf-8?Q?M7vLWCMtqqHqri3O9DFWtMi4FwR3KKNRI/4gd?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: c321a210-ef5b-4a5e-fb12-08df65a97da2
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 12:44:34.3694
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jJH435tDsCssBsuVG2IUJ38cvDUZrLKMbk6JHxmAYT7h/pw/L5QCJH8i8NKaWJPPXd7Uw8BqPUvaVm0wgTh5YQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWXP265MB3014

On Mon Dec 28, 2026 at 7:55 PM GMT, Alessio Maroni wrote:
> Vec::extract_if was stabilized in Rust 1.87.0, not 1.85.0. Update the
> FIXME comment accordingly.
>
> Link: https://doc.rust-lang.org/src/alloc/vec/extract_if.rs.html
> Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
> ---
>  rust/pin-init/internal/src/util.rs | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/rust/pin-init/internal/src/util.rs b/rust/pin-init/internal/=
src/util.rs
> index 785b07fc8dd6..5b7998767a58 100644
> --- a/rust/pin-init/internal/src/util.rs
> +++ b/rust/pin-init/internal/src/util.rs
> @@ -40,7 +40,7 @@ fn extract_cfg_attrs(&mut self) -> Vec<TokenStream> {
>      }
> =20
>      fn extract_single_attr(&mut self, dcx: &DiagCtxt, path: &str) -> Opt=
ion<Attribute> {
> -        // FIXME: Replace with `extract_if` when MSRV >=3D 1.85.
> +        // FIXME: Replace with `extract_if` when MSRV >=3D 1.87.

MSRV here is correct. The is the first nightly cgqversion with same API sha=
pe as the
eventually stable version.

Thus NACK.

Best,
Gary

>          let attr_pos =3D self.iter().position(|attr| attr.path().is_iden=
t(path))?;
>          let attr =3D self.remove(attr_pos);
>          self.retain(|attr| {


