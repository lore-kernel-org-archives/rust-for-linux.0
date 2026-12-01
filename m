Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.101.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796136631;
	b=UZadixhhFcm4sbI1ZL3D2AR9MEgB7ANibhXivVUzBJoQ42g+9QR1xBL4NP6l6nlSNOB6
	 QNcgpZlS++iY3wZrA4QVDi+ENziaC3OrPl5gmrvTCQdaZ6QTgSFKjQSHmKh1Va4NcmzYi
	 pXdssXfFfpZ9FfXDBnv63UN2QGZX+aFPkS1FY8rvQXxg7Ljiefu68RJhvp+vQ/ZrbfYe3
	 aCLEh0DuzeXY2kITXw7eECAn5I4NL/jKrj5qBvaagjohglCQSHwatweLRUmE1JjKWe4oR
	 GjUs0lsKiIPTmy+QXZS9xgGnA5ZEjfH4KQBW70K5xhyrGDQuClJNB1c/8NBrCGNZ3fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136631;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=W2H7YsT+6ryqoFk57nHPXvhTJMGJN16sb103v0FYqwA=;
	b=ovZquaX5gJKBs9EHZpdEZW+bv2rFqsu6bO5O2eaOy7BzcKvIE39753BVo5XT4wek2fve
	 pabGS5FNZnQzyqkHRlp+sfTCiYTwrjQIF4ArfEM+qGkYIjncDtJsnwVHQPsEAjH5vNRNj
	 cU0XOOlcHbLMtB6K03ZUixwaA1u19VvJqsVgiM8ije7asP+ifLvgBjTSZp6M/Q5xeujTB
	 XzCgNPVs/VrDsSGTCNrLPhtgSgDzQyRlEc/HkikzaVHbrNapSCgaDQaWD0U5o5MdbUJ1i
	 PUXEVkSudkfkYoON5pwvKHgY+kpkOzkw9WwpDwa/r/Asz7ToYcoJm6ldfXq/QtL4WqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=rjaCn5xI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.101.137
Received: from CWXP265CU010.outbound.protection.outlook.com (mail-ukwestazon11022137.outbound.protection.outlook.com [52.101.101.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF48606A32D;
	Tue,  1 Dec 2026 14:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF48606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=rjaCn5xI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jlR+FaO1AkI97Ii3Bs/80k0a5W3NXdqjl+9p5uhFVXB0SMUPKRhndGmHC4rzBvo5IL3NTbHCYNBrK8XlkmfUHcoh5noZ8E0kTa3gKOi32KIloWeZGEB6sWwUyYmF9oC6GMBpChNDoe91EClRZUNdt9eogV5Unm9nRV7a1ukkgzDGl4lYhbIP9lGunXzgRdZHBqQlBNXkjSCDoJWJlgyh9fMKh2k/+nEsA4g+DSaaHsV5KSkTXrxdxH4zj4Zq5HMfc3svs8urARiJIUaw34WCRJGVCMwUiuZhBuksxVYPWpyEmdPlo3zbjUrVDCOk0H2bYM5Pq9RUrinOvB9umwsxwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W2H7YsT+6ryqoFk57nHPXvhTJMGJN16sb103v0FYqwA=;
 b=XAAGf4cBmusdh40p7qxvtEPLkKJlbcu4lQOFFh+vU2EfdHVETs9HTgo5qSqcsyl+LFyeVlABOe0DzdoAGRO/UbJTs8rjPiTRxBUTynSj0jSViEReXMDXIdkTUDZ3c3BRuKdDj/qtdyqzYPb/K63wIY86siyeiUkcKZqZEP2exoYF7oIKqFEO3Gf1pl69+sfkHAsXS0jIrMWRfLtwYG6p7vQwbUy/1Sl+7d+LwEoHRKnzhdVXqfjI7/80FUsAaZ6z9BwwPGNho7F/fxGNyYB+5U6KCXYZb2RJP8VTzpdJJJXOzhwkf1pSZPD2C5+/u0A/9VKQsRbS1uY5sUigPwPp8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W2H7YsT+6ryqoFk57nHPXvhTJMGJN16sb103v0FYqwA=;
 b=rjaCn5xIFQwq3lbkOas1FQXkWbQuhwLCJlaoOtz26R2NdVsQs1MBz7lZkXP+I6K6L1S4mqA0AU3nzPyZ7aSzrCyu0C5GXQD4FtrHXZklrxCN9ncTUsKtwQsxPnoV7ESTKefkYxIFuuX185g0A6kmfRjJm7i4MJ7YfHLngccg72M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO8P265MB153540.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:805::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:50:27 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 14:50:27 +0000
From: Gary Guo <gary@garyguo.net>
Date: Tue, 01 Dec 2026 14:50:25 +0000
Subject: [PATCH] rust: pin-init: remove `pin_init_internal` from rustdoc
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dev-init-doc-v1-1-ae25195f7880@garyguo.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMyw6CMBBFf4XM2ol0QjD6K8ZFHxcZF4W0lZAQ/
 t0iy3Nzz9koIykyPZqNEhbNOsUK5tKQH218gzVUJmmlN9IaDlhYoxYOk+fuNvSdvwtEQFWZEwZ
 d/7nn6+T8dR/4cjSOh7MZ7JKNfjymkoDrrPFMRqyF9v0H4kvgpZUAAAA=
X-Change-ID: 20261201-dev-init-doc-47f64c92e22e
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Gary Guo <gary@garyguo.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796136627; l=3216;
 i=gary@garyguo.net; s=20221204; h=from:subject:message-id;
 bh=yS59yUsCREySXTEqD1hEXZmvFRuRyIIOV1i7dy7JPZk=;
 b=QmpnDmGAO2p2NOHgDXSzV8DHSPgAPBw3obFEqYJSLbiqYpjM4mkHgCCUltkFBv1cArs/44WxQ
 jGCpgOpnEdqAX992gl861uJc27zaKkn7QDu6FsOHD1xJCLXlDiiIBss
X-Developer-Key: i=gary@garyguo.net; a=ed25519;
 pk=vB3uIX95SM4eVrIqo1DWNWKDKD2xzB+yLLLr0yOPYMo=
X-ClientProxiedBy: LO4P123CA0492.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1ab::11) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO8P265MB153540:EE_
X-MS-Office365-Filtering-Correlation-Id: 01379855-1986-491b-d855-08df4fba7021
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|10070799003|23010399003|921020|10067099003|56012099006|260925021911599003|260925022911599003|261028144727099003|261021121427099003|261102130727099003|261102123227099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003|260925021311599003|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	IAdi6dPiLTdmK/FZa7b+uEEPH0uRmSz4CsFO5KKPtXzbb4r6lEii9IwZYWWAUKwDuX69BXq6T3Pyp80GnLturqn5JiP9SRhYTyc7JnhV9/TlSuOGf1rRaKxk5bg0Nay5Z1HkS6zB4HGUkxtD9P+eq/1vBIcrw4feVUrxiwzvWT+sH34nxzD3TiD4mpqx7JSbkNOI5qbhTCd/Hii5XjR9wMHZ6sDd0cjr4IYNtw0uZPv3idE4B3nCQm46thg1mP/5p/9UlRHMuELaKbYYHq+e4jNYoxbbdoMv9gJdCufkFgbcviuIzy7BSrPZfN5lowvhhj3b5BmieebIa9qWCQzWSs+zGTF8RAvEgiOkV2cJI1//ybgW6UHHezZAQeDTMcEwQXuqkQLJQwbXmiMEWLweorgjQZRu3StwAauzKUW/NLu8OnTlQM/oYnV9VYrRUmMFLJEIj8f9lTcQZhJpdrEWUHK+fDpx0rTaVV1W+UkNSOcHSt/2FW6vf+ar/eH9tbdkt3gquk8hBN4PaHMCDHdg4bBWQ01HolHJDWgSFtTUf3KHtAj3XDj20vhInxvPVtIZ6ybkSDJSh8avBFCDjLEkWugTNY9deX93rFRCDI4P2SZZOecby3K3kIMk0WhsZRizuPp9/EeuN3gPtWdl9p79/YegLctj/njX4QJzxvOnENV+W6ZALo5tZnrPFFJOEt1TS4JwBnu3q+1R9MsoMc7UfA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(10070799003)(23010399003)(921020)(10067099003)(56012099006)(260925021911599003)(260925022911599003)(261028144727099003)(261021121427099003)(261102130727099003)(261102123227099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(260925021311599003)(261009223027099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cFdYeG5kL3p4ZFhjMTVoRGl6bnBrSHdScko2WmxvY2VvbjR0dzhjcXg5ZFVK?=
 =?utf-8?B?T1FEbUFmOGVaTVRuUkkzQkJta3RNaVFIUGQ2UmdhOXBUaEM0OFFzN3dnRUp0?=
 =?utf-8?B?NkxlMVpqeFFCU1lvbjBGdFpURVpkZlBIQmVVclhqSmExbFBCSjlkTUZ2dm0r?=
 =?utf-8?B?bERKR2IyUTFsQmNRZW1VUW91QUhMQytsd0hPZ3JhK3pWQW5ldEtueC9SaWtB?=
 =?utf-8?B?dTYrYTcyWWpMY3BCenVSUTFvaEl6ZGVKN0s5NUpJNEhKeVNVMjllaW9ZWFZs?=
 =?utf-8?B?SHN0QUlQRGVuNkdTc09mcXdpTkpSSjdzWEsxQ2xYaXJYV1paTVdEL0Y5TW83?=
 =?utf-8?B?YXFzaEwyVDVDWGZXZzFDaFFCRzFwR2RKU0k0T1I1Und5cndrczRrUXdEcTBs?=
 =?utf-8?B?Z2Q5bFVvelY3L1VHbldlQVVDYWN5MGpJaVloam9aS2Y1TGJzSVVMMDVFR3hB?=
 =?utf-8?B?dTd2R1ZydjZrKzRFbVorQ3JtZzFhVWlKZHN4SzlJKzVPZEdlb0tOR2VzQ2tL?=
 =?utf-8?B?TU1zdEtMbTd4Zk4ycHZrY3l3SFZocVAxTmQ4a0txWTdBdlJxYnNwdUdBWHhT?=
 =?utf-8?B?YnJmTUE2Y0VkUndtYVpyS0laQ0VtMEJMeVU0UnFIYkdQWlhreHQrS21qUEQ3?=
 =?utf-8?B?cDBuVzg0a0FFT2tOSWlORUZBeU5ic2pWRHBxQktmbnd4N3UwVWRoYlZueU1F?=
 =?utf-8?B?WnBFTVozZ2Z3N2pBSnJPMUxXK2ZibHJ4RzBPQXNlZTdudStqWk45WXh1Y2hP?=
 =?utf-8?B?ZlpmNXRkQ1JXS2ZiMy9KM1djUk45L3NaS1R5WnVnZElNNXdNZjgzNWVHMnpu?=
 =?utf-8?B?ZWxMWlhWOFlGbkdGYVU5REFWQSthQXBEaXJ6clNmT3lXYzk0dDZRT3ovNUd2?=
 =?utf-8?B?bzEvUzRta3lQeVF6UWJaQnkrU1JRQlBEZGpTVDQ1dFVuR1Ntb042d0dnZENt?=
 =?utf-8?B?SlhrV0VRc3l5OXR5dGtPaElMWnFmRGxRTWE1RWpHdTJjT3B1aWV2RzlqTDhz?=
 =?utf-8?B?Mm5tMGNYNU1xeXAyZExzOU55djhSSllZTHdHek1pRldMTGdvTFlEWHRGaUta?=
 =?utf-8?B?KzEwV3VYMld6R0oxRFdKZSs1SXZ1SitWK3diOCsrZXJBdk41UTN4YUNWdnFk?=
 =?utf-8?B?S25nNzVNUktkVk14eitBZEoxSDJlSG1oeE5hQ2pNemY2OEtRUVRKWlQ2emtX?=
 =?utf-8?B?WHBkU0lzSDI5aTE1SU9EWjQyZHBWb1RKUjhPcUtrZHhpM1BhbnhDYzh2VW5B?=
 =?utf-8?B?QjgzN1g4cHhia0FOM3d5NTZ6NzJnTVNLRHJvZ0NSQlF5QkV2eVF5akE4bGxG?=
 =?utf-8?B?WEx2bFQ5RkVZMm5pbURLZTcrUGRyM29nS2F5RmhIWUY4Vnh6d0ZneG1jcWx4?=
 =?utf-8?B?em1tZE54ekNxTXpGWGlYQVRaZzBZWk1ZVHdaVnVNb1V6bVpNRTZtRnZLRmpm?=
 =?utf-8?B?U2ZQbG9nWElEd0hzZ2k3clJIa3A0TElSWSsyd1FCMzV1WVFQVDNkMHVJQ1h6?=
 =?utf-8?B?THdEa21vTU5WeHBvSFJZYkpMN042UmJCdk82SW5QSURGZ0xteDVhT0VHdUJU?=
 =?utf-8?B?SHFVOWlMc0FQZFRKK2JQbDVVT0xzekxYMDhYbXlzandReWM5LzJhamFzem1j?=
 =?utf-8?B?amZtdEhTQXJEdXFoSXpPdERncS9md3RYUVlRMkp3ZDVmTm9BNlJvVlBYRXY5?=
 =?utf-8?B?eHpQeHRiUkl1WlBTWjM5SVNHRGpRUloyYXdyU1ppSm1JNjdqRjVjelJRc2Iw?=
 =?utf-8?B?M2wxcGYvWmIzT2dGMExhZWcyWEw0OHFMZ1VTSGdPK3RqN3ZpWkRFbVRNMjhG?=
 =?utf-8?B?NnN5dFhpRkh3QWoycnBmZlIzQkVZN0czR05MZXl3dEduaStMWkR1V2xMMHM4?=
 =?utf-8?B?OXBLNm1RRkh5R2ZRMUxlMUhCanMyUlprZWJ3elUzUXEwdWpXVGh0cEp6WU9w?=
 =?utf-8?B?Ulk5MFFabUJtR3FkLzZ3Z29MNGEySS9hRzN1SmRrUmVpcVgzM01QYUhvSGs2?=
 =?utf-8?B?a3Z3WkJKN1c1bTFNZHdKdExqOXRYSjNpZ1FSZlZFUXRLLy9SalM0UUc5aXFp?=
 =?utf-8?B?ZTI2Y3FCUUs4QWpHOUtST0w2MFl1Qkg5SXVUV2s3eXRrUnVJVVRKU214cTNB?=
 =?utf-8?B?YmVIMCs0d04zRHRtNUsxdGdkRjNrdUd0MmNLL0JsYUh0aWt1Y2FIOE9iYkFo?=
 =?utf-8?B?eUkyZEw1Wng3NlFFWXI4OGVCZ2lzWC9vVG1zclBTb21qNnNXWkxETnRiVVJO?=
 =?utf-8?B?ZWIxSTBGRnhKbTBxRVAzOVJ5UmlGMnY2RDgxOG5KenVWRHUvVjliakhKejl3?=
 =?utf-8?B?c1N5ZFdjYTlrUlZRYXlnZDlEc2tEZmNQRldyTi84RTRGOXV6UnowUT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 01379855-1986-491b-d855-08df4fba7021
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:50:27.5627
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nLq/5IwSnPcpPtoAhaxHFMXP8/9+IJdch4+eZp3S9ujXMX1SnJQf+I1W5/xf3zQnjx/6aSo6ecEz7n4XHXSu2A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO8P265MB153540

Currently, `pin_init_internal` is rendered in rustdoc but it contains no
documentation (everything is documented in the `pin-init` crate instead).
Thus remove it.

Due to the way rustc resolves things (which rustdoc inherits), direct
mention of `pin_init::pin_init` is always resolved to the original crate
that defines it (re-exports are transparent), unless the re-export is in
the local crate which is special-cased in rustdoc. Thus update the mentions
of `init.rs` in kernel crate to use relative paths instead, so they
correctly point to the `pin_init` crate and not the `pin_init_internal`
one.

Also note that this change will cause `kernel::prelude` re-export of
pin-init macros to lose their hyperlink (which I think is better than
linking to `pin_init_internal`).

Signed-off-by: Gary Guo <gary@garyguo.net>
---
 rust/Makefile       | 9 +--------
 rust/kernel/init.rs | 6 +++---
 2 files changed, 4 insertions(+), 11 deletions(-)

diff --git a/rust/Makefile b/rust/Makefile
index 0165626decbe..55108ce4dc88 100644
--- a/rust/Makefile
+++ b/rust/Makefile
@@ -263,18 +263,11 @@ rustdoc-ffi: private is-kernel-object := y
 rustdoc-ffi: $(src)/ffi.rs rustdoc-core FORCE
 	+$(call if_changed,rustdoc)
 
-rustdoc-pin_init_internal: private rustdoc_host = yes
-rustdoc-pin_init_internal: private rustc_target_flags = $(pin_init_internal-flags) \
-    --extern proc_macro --crate-type proc-macro
-rustdoc-pin_init_internal: $(src)/pin-init/internal/src/lib.rs \
-    rustdoc-clean rustdoc-proc_macro2 rustdoc-quote rustdoc-syn FORCE
-	+$(call if_changed,rustdoc)
-
 rustdoc-pin_init: private rustdoc_host = yes
 rustdoc-pin_init: private rustc_target_flags = $(pin_init-flags) \
     --extern pin_init_internal=$(objtree)/$(obj)/$(libpin_init_internal_name) \
     --extern alloc --cfg feature=\"alloc\"
-rustdoc-pin_init: $(src)/pin-init/src/lib.rs rustdoc-pin_init_internal \
+rustdoc-pin_init: $(src)/pin-init/src/lib.rs \
     rustdoc-macros FORCE
 	+$(call if_changed,rustdoc)
 
diff --git a/rust/kernel/init.rs b/rust/kernel/init.rs
index a8df7b6a2749..fcd4270542e3 100644
--- a/rust/kernel/init.rs
+++ b/rust/kernel/init.rs
@@ -23,7 +23,7 @@
 //!
 //! [`Opaque<T>`]: crate::types::Opaque
 //! [`Opaque::ffi_init`]: crate::types::Opaque::ffi_init
-//! [`pin_init!`]: pin_init::pin_init
+//! [`pin_init!`]: ../../pin_init/macro.pin_init.html
 //!
 //! # Examples
 //!
@@ -218,7 +218,7 @@ fn init<E>(init: impl Init<T, E>, flags: Flags) -> error::Result<Self>
 /// ```
 ///
 /// [`Infallible`]: core::convert::Infallible
-/// [`init!`]: pin_init::init
+/// [`init!`]: ../pin_init/macro.init.html
 /// [`try_pin_init!`]: crate::try_pin_init!
 /// [`Error`]: crate::error::Error
 #[macro_export]
@@ -271,7 +271,7 @@ macro_rules! try_init {
 /// ```
 ///
 /// [`Infallible`]: core::convert::Infallible
-/// [`pin_init!`]: pin_init::pin_init
+/// [`pin_init!`]: ../pin_init/macro.pin_init.html
 /// [`Error`]: crate::error::Error
 #[macro_export]
 macro_rules! try_pin_init {

---
base-commit: 246f6b0262bae1c4a8145804713c0a338f907bc4
change-id: 20261201-dev-init-doc-47f64c92e22e

Best regards,
--  
Gary Guo <gary@garyguo.net>

