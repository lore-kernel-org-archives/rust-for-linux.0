Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738232;
	b=sDP5t0AiBbi/5gEUJkvd0WTARRKEEukf7GhR3jaAg57C4rL4+VgH0mrgy+GRqatCuDp2
	 5DxK+uxuEjELMnCEhVHL3aZqfrACnq+sNUUXIv90PeqZiqYkpeZ4cmodamHRLeFWLP2Z1
	 O2d1PfwzqhMSAvaAaqXNvi8/TwSZw1B3PNCjW5crKpBU5iuymd3L/OdxSoH6PKJYDYsHX
	 Lzm0dcJZgpGSrbvXbtxUskAwRkrmeK0Bn4d3Jf8AixhwjdN4VJzZkwIsyT7PQ8aVnKSEW
	 ywsTXoNIEL9yaYXZQDrL89mq1c9Ao9WJgn6j11qQ35j/e/cQXxuOEGmfNZlz2B8G7OA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738232;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1OMJT87/5wAMeXaQSQfJOvwAL0fIlF0Wv8tZcn6Ux98=;
	b=xgSrtKvedKIX8CpdmtOkSPVrCKKVp+7aRcd261051npWlq8qz1p59DPyDneeqfwUhawJ
	 t9hub0kXt5Vm7iTb2Xkod370C/lQfG3ceSFQOzc1035oV9WoIQEZXDqOZf+Z7TDbYlbz9
	 MKJ00UiF77S9WQTFqvdFD6JVvFmX5WcGp5/dojd/rReBskr2c5YIHnJvsGM+d5RgunYDF
	 HpEg8KPinL78lfUgGhFQVZ2GhVQtjZsS22jahsDIEE2GfDaKTUKQbAywUydOcW2AwRr2+
	 CExFvFt0/8Zb6msWInHShKhkQzmDcj/uIvFXB30iA5NDvoua0mD2o+rD6k5c4kaGK6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dvaIfiNT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.30
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010030.outbound.protection.outlook.com [52.101.61.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E538606A31D;
	Tue,  8 Dec 2026 13:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E538606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dvaIfiNT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CSAcKjwc/PYjxPe18EtipXVK3zm2mW2bbdu5haJC0NSpnMVn28j44msmo/kJz0XR2noWiKxEWnzGiaeimM8tk+hj/kD8wNb5AMxB0Wi1NVMmZzkPdBr22AHRsHgm1RbG/DSdV19esB9IFA1a9Cy9v4htRXvL6y10S/Zyoc955hXk2q6tPCLxAD5nHissIlfZxEoGolCNGHR+H9LS6Sdpibj0a6dKIlcrZbEXYbkoH/lfyp6bydBOTqHU0MhK5p9l5cCenGhQFBctq9kkYgLWkgEZ0Khh8Qd51s/nn53lECY7BIrDE7QabgWzI7AAVUo3bPFay7ZHdhJO+/2cWYYE5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1OMJT87/5wAMeXaQSQfJOvwAL0fIlF0Wv8tZcn6Ux98=;
 b=L5oclZPlva5zYIpvVkk0dKW5jKEm/MCiK5AOOGFpNMtxxqawNTVEB0S/a7JYXzg271+XudjKhI+nnB/rjj0vh9HV/9JhMK902N4Og2ImAVgHFmccL0jnq8jk+iiCQUbdlGWLATEaO65kJPopmu1C8eUFDnBdp0XtWhh6uIcPdrr6yvX4zF92BpYGuFfpbONO+AstgL83hcD8P8yBcy+U7l+C9m2mE87tgXcMJTdYaIFOtqUgmH6g97h5XZt6NljR2fO2krJrJX8WS1CTFi9wJcVm5s6S91gqwGLy3skorYgvYpi7M6ndydl8n+EvJGU2RgjEqBeagZAzBLyPrXShOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1OMJT87/5wAMeXaQSQfJOvwAL0fIlF0Wv8tZcn6Ux98=;
 b=dvaIfiNT3VEjKnCInQbnkrknCIh1D0OoOjvtaOdhwFNtSOlfdjYop7u5i0IodQDi5cIapGKUiDSlODnIuM0za6P0x4m8Tb4A94FczwJI1WUqzMQCqcsChgo5TQQxvXalkT9wEn2d3Zknrk1Q54wCzLCHiQZ2iniTGev88JLnRtJNiPOI08v5UGpbF9pTAfNjn1XThVMTgeqNC1giv9zda8HYS9+QtLckgjpzY2nVbb2a+gBfst42qCDaBZojhQPWD/e6d7O0MnDZ+L6/879BWhh4jKzYXHJgq+wbqq6myf6884C3D+F9cyqLFeYoexeRTLV77lOF1gdQUfMX2gnuFA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4SPRMB0040.namprd12.prod.outlook.com (2603:10b6:303:186::22)
 by PH8PR12MB999321.namprd12.prod.outlook.com (2603:10b6:510:40e::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Tue, 8 Dec
 2026 13:57:09 +0000
Received: from MW4SPRMB0040.namprd12.prod.outlook.com
 ([fe80::c804:9fea:ed28:49ac]) by MW4SPRMB0040.namprd12.prod.outlook.com
 ([fe80::c804:9fea:ed28:49ac%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:57:08 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 22:57:05 +0900
Message-Id: <DNFEJLWDOW20.3341RML0KKYUB@nvidia.com>
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Miguel Ojeda" <ojeda@kernel.org>
Cc: <a.hindborg@kernel.org>, <airlied@gmail.com>, <aliceryhl@google.com>,
 <bjorn3_gh@protonmail.com>, <boqun@kernel.org>, <dakr@kernel.org>,
 <daniel.almeida@collabora.com>, <gary@garyguo.net>,
 <linux-kernel@vger.kernel.org>, <lossin@kernel.org>,
 <rust-for-linux@vger.kernel.org>, <simona@ffwll.ch>, <tamird@kernel.org>,
 <tmgross@umich.edu>, <work@onurozkan.dev>, <yury.norov@gmail.com>
Subject: Re: [PATCH] rust: bitfield: add conversions to Bounded of matching
 width
References: <DNBKVL3QL7XO.3F5PAQD13SCZH@nvidia.com>
 <20261208111242.14077-1-ojeda@kernel.org>
In-Reply-To: <20261208111242.14077-1-ojeda@kernel.org>
X-ClientProxiedBy: TYCPR01CA0140.jpnprd01.prod.outlook.com
 (2603:1096:400:2b7::10) To MW4SPRMB0040.namprd12.prod.outlook.com
 (2603:10b6:303:186::22)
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
X-MS-TrafficTypeDiagnostic: MW4SPRMB0040:EE_|PH8PR12MB999321:EE_
X-MS-Office365-Filtering-Correlation-Id: 3071d339-99aa-4127-3e13-08df55332664
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|1800799024|376014|7416014|4143699003|11063799006|22082099003|18002099003|56012099006|10067099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	msTODM0uuoBN1Mc2lUy9qo7xGhv9LQd+wrFqxNYNVjucyicEsCIjGp4UBTnpEnLQVuK9OrL16gOxrG9xWyRI4Mh5LSirmiwhwPEai0A5mXrFQAr7nnP96hEtwW0Z08fDjnK1GieUVxAkfM31LirHJ2FdeuK/B0yK3BjKO37TD1gnTvVAvUAs97XMXW6hhE85UFAhGC7g4KZg8Iyudg7vOwhGTSivgY1pCZsfFapdllFpV07dsaciBhs9peKirzvdR/K8l+AkhuYx3fVk4aEaeGVwNoKwow251zBLmbb73vF9n1iIljdgYGVtjKcCC0FaOfVR1QOSkd/UKUAK0hHSbrwEPzXJHK/TNZTalrUlLAhAV8oq3HYVuM0/WcYaBFJ7fez2cf66zQHpcaxVEz7nxe6o3IYUl0NNHpI6+VfVvYOJbjxwIGMwvOfOVQwwaXrCRoABkj7luq3LQNbq6/qF7/3pI9xVpuXFyqbMN+26SfJsbSBYhOhlpL8Ap6EXMfSrS1qcRBww4aTD/3imwd8F0hxU3oo82kCGBW33BmZySU+rYceyHkdpyO4W4PANRDUAGOUEN+eKgEupv05kJU0MAaWUj0vLWRqAsCLwUL9sTb/hpH1qbMomGTCbJ18svbTUqcCepus+9l+nU/ghhKzp8xAS+Gb0rVeXP4/L17FLMz4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4SPRMB0040.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(7416014)(4143699003)(11063799006)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Nm01cWFEamZvWi9kWkFtK3hieW5zS0p6cEFoWERBOGtjMnVVTEtnNTgwUGVi?=
 =?utf-8?B?QU5aTlVHcTI2NTdXZlUyTFdZWGRaV01OV1lmUHNTZmFKQ0JRWkNKYThjais0?=
 =?utf-8?B?akd6SktVQmZ1WjYwNytrYTFtWS8ydTFtcUM5M2ZUSmJsR0lZdG1vZ08yNkFk?=
 =?utf-8?B?WmFaeUhoOUtaZ1FOMmptdDZVSEpyRmRyc25ZeVltc29UeDdYNWhFLzJTeEs5?=
 =?utf-8?B?UWVTUk9XY1gwcnRHdCtHclRTQ3R0OVhxWjc3ekUxUjVhZFUrbFdCVmVzUWJQ?=
 =?utf-8?B?dmZDT2JnTCtFTEIzckd5NkxERTNQSGd1RHNkb2JFVW16V01jREtwMnJjdGc1?=
 =?utf-8?B?b3FWc3RIRnJ0azJ6RDNuYWtnNDN0Mmt0RjFkK0oyaDBVcjZwUU9weHdtUzZN?=
 =?utf-8?B?TS9FT296SWZ6UGdMeC9CUjBkR2grZXpvTFBOdU8rdGFEYnB2dzFFMEthQkxj?=
 =?utf-8?B?VDI0QnVpUEpmVitjVlYyTXI3MlYyaUlmMVhuSXpSb0wzMVVIWTJFU1FWNjlN?=
 =?utf-8?B?N0FtaHkzVnZIRW5xdS9BRVY1RU1iaFk4SDlja2FmK1pGcnAxd3pIdXhXRGkr?=
 =?utf-8?B?MUhPbHMvSXUrZWpZd3MwREl4WHNQUmdicVJWd0h2ZVl0SkdnZnVLT3VXbmZF?=
 =?utf-8?B?NlcrQVFTV2kzNjFMWVhVM3R3Unlqb3BVc3ZLU1lXZGlEVmovcW1BMlNJeU9K?=
 =?utf-8?B?Q1k3ajVDc3A0eWIrejhRT3VDZHJZVVR6TnI2VnpxK2E0RE9XYmNRV3V2U3d0?=
 =?utf-8?B?R0E4NFRGc1AxL2t6ek9lU21oT21ZbGc1Unh5ajZBQ2wxYXJXRlE4bGh4bWVH?=
 =?utf-8?B?Z3M3STRqR1VYZkdjdkNNVFZhQmNKVXI2QUczQVZMVGhUd0NSMlp6dlpuRy9x?=
 =?utf-8?B?d3VEMUtVRjBQSC9TUE1sY2dRNWU5VW9yN0VBQ3hNWjVtL085VzhTMmMxQmtM?=
 =?utf-8?B?SENIYlJaMHJhZ21mRzFTaVczVWk4TVg4MUVCRXBZZGZiNzRFcVBHb3QrVTRr?=
 =?utf-8?B?aFluMko3aUF0ZVlFOHVvejFYTE50K0gzeGxqajl5WVN1bEJEdnhjTlVIQm9C?=
 =?utf-8?B?Q0o0bTRBK3lGbFpaQ0w2WHllQnBtekxPQURYNmw5YVJMQm9EdnRBVzNZenEw?=
 =?utf-8?B?ZU1yV3ZTWHBUYTF2VVdUcGNHQ05yeU5MUjFkMnk4dS9GKzVmaEZNM2Z0Q2pa?=
 =?utf-8?B?Z1JzK1ppZ3AzYXRMR2x4QXFUU1R5UzJkbXVpMThQalJrc1VRM1JCSlFGendi?=
 =?utf-8?B?bGdoT2FXM1dkd2gremc0S0NIVm5qOVV4SncrWEV2bStJeW5aNHg2ZlJCNnZo?=
 =?utf-8?B?Q0FZSFhFdkFHb2t0RDV0d2VFNDNSSVZEd3VoR2dSNS9KaTJybnUwMkZDQk1o?=
 =?utf-8?B?QlFRUDhqUU8xRU54NXFobjdXdk9ydkZtZ3Y4bmFYeHVIU2JrblFXa01pd3NC?=
 =?utf-8?B?bzZiRlBtNHFqNFVxVXgzcDlLRXdaeHZTQjl4UmwyZHZRMjBhQks1VTRFNmpq?=
 =?utf-8?B?cUVhNUhNVjhhOE1nNysvNmFSUWFXZGJwYWo4b2tsVDZvb0MvTVdFaytsZVp6?=
 =?utf-8?B?USs1YnY0Z0FEbXBvU0RVOXE1NHM5NkgzQklqZG9xcS9XU09aOElEYWNpWEVO?=
 =?utf-8?B?REJBVGtzN3JMSVNreFcyYm5RelhNNlpxZk1uRWlsQW02UkdrSzVFSmJ2ZFFX?=
 =?utf-8?B?Q3M4dGliWVFvVUV2b0NUeHQxLzNoU01aRnVjT0JVQmdCUldVL3J2Y0ZNVUZ0?=
 =?utf-8?B?R2NmVmgrYjhXTU4yY2ZKK2lNYnpDUWYzNVRocXhkdEVleERaTmJsQWQxanRY?=
 =?utf-8?B?alhoN2RYVlJ1cUcyQVU1elVZSFNWZy81R1pvY2JlVEZKd25zOUFWcjZycnla?=
 =?utf-8?B?S3JFOFpMVHo1Y1ZMNXVpY1FUU0luVC9sMElVeno0enhqT3ZyR2czNmYvY1Zn?=
 =?utf-8?B?Z3R5VHh5Y2VsTXBTUHZVUkFkeXVZVG5aek95WGlaK0hVeDhTVTdiYzdhcmsw?=
 =?utf-8?B?N2x1T1Yrb2V5OUIyMUJ6Ty94SW43MnozUTA2V1ozaVVGNVBiYjJnRVErVngr?=
 =?utf-8?B?aWthQlc5YUw1SVpxU1kxUkhKejQ0bmV6cExmU0x3QlFHM0IwbTh1UWJnY1NS?=
 =?utf-8?B?WVcrcGloYnUySHIxN3l0L3RrR25ibmUyNW92LzNEK2ExM1FnbW9uQ3FjVkty?=
 =?utf-8?B?c1FYeldSdE9uNU1XWnU3N29lYWlpSy9mUzE1U3JGdzlUM0ttRTZGMkU0UmdL?=
 =?utf-8?B?emdJSXFPMzVLRDU0V0FFUFdlUXhNTEprRFoycFAyRG1hSitGSE5MYWRJY3Q2?=
 =?utf-8?B?eVZ2djBNTTVXWkhHME9nTFptNlVwVlIxY3pYSXI4dVliYnpoZnI0bG82TDZR?=
 =?utf-8?Q?UfjYSNfQn9x6D0SNFR/INLB5TdgstI/20+3f/qH/9IaFz?=
X-MS-Exchange-AntiSpam-MessageData-1: 0BA03fTfd1gXzQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3071d339-99aa-4127-3e13-08df55332664
X-MS-Exchange-CrossTenant-AuthSource: MW4SPRMB0040.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:57:08.7391
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GkjAyyRtBm9eAwVAfHHYw5MDIgfyZCU76we22j33wLM04QWgAaR+Vo0yaohRkeTvrJujNPkwvt7zxw7HY+TLaw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB999321

On Tue Dec 8, 2026 at 8:12 PM JST, Miguel Ojeda wrote:
> On Fri, 04 Dec 2026 11:04:11 +0900 Alexandre Courbot <acourbot@nvidia.com=
> wrote:
>>
>> Unexpected features seem to keep getting added, but I cannot predict
>> what the future flow will be. The module is general enough (all things
>> numeric) that we can expect it to grow further imho.
>>
>> My proposal is in the interest of making things more efficient/less time
>> consuming for upstream Rust maintainers, but if the current flow is
>> deemed to be fine then that works for me as well.
>
> Ok, I have set up the `num-next` branch, so if you think it would be
> useful to use it, then please feel free to do so!

Thanks! Since it's up let's use it and see if this works well.

>
> I didn't request it for linux-next, but if you decide to start using it,
> then I am happy to (and in that case please send the `MAINTAINERS` patch
> to add the `T:` field).

Probably a good idea; in the past we had things (like `cv!`) that could
affect other subsystems. I'll send a patch.

>
> (I took one of the `num` patches a moment ago, since it was simple and
> already Acked-by, but if you prefer to take that one yourself, I guess
> we could still do it.)

No that's great, thanks for taking it!
