Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798915095;
	b=BlnzXHIFIMBECN34VRdHTIuvZ/s6aiHnTbDEtn4x8+HYQGUkTZ28h/iXAyRjBYRYCF3Y
	 O3E5RhBxu8olu1eseLH2PYSTWPtPto/ODkftUOvi4XQO7sxqJKRPwz0xiuJHOunJ1J7Vp
	 2E/E9TtAE4giz7kizuzTRxVnZkUB4GnP/7Ixx/AD1ucBSgbOue7TaG7iUSOTqOUC4EFZR
	 ITSgIBqP3wWyZX2/8MADTz+R1JO4WAEBIrNU04eo2RWcwKjxGfhNnmuT2d1ZumAoK1xbS
	 POHC8VNJdurrqWofd31Ca7JBmAxE/4+Rkg/khCTyQFuQtUW3M/Gwu6kIl/THpL9s15g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798915095;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=bZ7SsA0ieeUGWJ4ZGyJwATNCAZRKA6VlarfSJH5wE3g=;
	b=u+Se9ojyrTYmdyvELcex8iB0Nr00FPdDdYvN2kGLsZAAUCBL3o8fp0PnsGHvo2l6ZTbX
	 doEi1ZJmvPNTcMBwbLOQcY1jJ2A+514dslZKZ4tFfsPRNCF3fHJo7ihdZ1v8OaA652Z0J
	 uJuDl+UiAILO7aF5fx1tDl6KQ+cYrWhjwmDB6EuB20r1z1ZWandP0fH1zQh1L9BanAn6r
	 DZSPWk2o+MChERxacp1PJKjOeWCJ/ix8u9LEbndWFoM/L9ua5lF6BsEmbDpRYuqvowCHA
	 x/Tdo+SbRT5j2M00xSV80j7Ieve74YqkTu/BMz4dTOYQuku1sgDWIxRXj7H03pyk+Yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arescorporation.com;
	spf=pass smtp.mailfrom=arescorporation.com;
	dkim=pass header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=qBfLtYXA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.59
Received: from USG02-CY1-obe.outbound.protection.office365.us (mail-cy1usg02on0059.outbound.protection.office365.us [23.103.209.59])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13EF0606A31F;
	Sat,  2 Jan 2027 18:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13EF0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=qBfLtYXA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=E6Lp/da+IAdf0KRGjrTEtpgyEinEPplmHiwOMkzuVARrDu52SROjrKB9kO65FI1CQTqLiypBqiKF9K6nQQYvWm3zSzxZcgdLsesIP2qmO2xIU7IVCj1r7nZm0n02I2RC1RvVm4WtenAuylmwISwKDA3MAz+6zbd40WzdYQqZk/p0WWqztc0Kl0CyZivVUxGgFRSPqjChMoyfg6lTMldfQXYsT4JTVg0J1Qbg2i91esZGSOxkTS7iUZ1b5I9p9GVwRKMMfAq8KxO3ZbXQApmgigagc1kUf4xEsIL6CPzcGXX2/FBZdTEtyTS3w76GP/qIZyAG6a5xXaBB6Rdl9Cz41Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bZ7SsA0ieeUGWJ4ZGyJwATNCAZRKA6VlarfSJH5wE3g=;
 b=W6Tm3sxAFvskM/x6E6YHhjUuGKLmGPmh3ENcH+c1xAErY8kQh+TavscN29F5sT5AT7u4BMYVojk85cgL8xrgWC1W8G/zFgW3a57OSaKxuSrrgIuEB6Hl/cRItCPb9IVOVf8jTMTvSjNjsFLCjJNRsm9UmUpl7b3Is/e2JLkXQp/DUWOSDsGnTnfGdnk2r/12Le/C87Ks9i6MFlzYQ5ET6npSuEP5VtiljHNpr017sq3Odq90tEJOAwOC5MEszck2MuusjcetrIa6qD+/k5cGtdHC0IE2VF6jRvGXKwUReapLJDD+dsKwgddH2hq+6b4mPUYGVxoKmbmypkA71uP2lQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bZ7SsA0ieeUGWJ4ZGyJwATNCAZRKA6VlarfSJH5wE3g=;
 b=qBfLtYXAF+AVce7rbouYxkVcNW39+PrFht0C9zdCpoeNHWye8NwdHdH1JWOola+BK5i681NyvYZl1/bzFdPAv/OXbt9/GDTwpCN5pzaXy8oSmVOWjDSdwOYvy4m1mZHOUVNC6XCNc2kvn5GfCdccRwUxNiGy2g0NLqpDvzk35kffGMK+mW65AipDzfcfhtyb1/YxLQOEIwxzvsgJwQR9diBHoUTBtQqoKj8LGlGq+r6DrAlSaFZH/tmn5y3kPUBO4L+b4NGXROax4RUZLvr3HXqBjcWq9vwmMSVKu9wprHPUAn/RwjExGwb3FQZbGHOFA13AVhdBBtuc3p2vvrpyTg==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by SA1P110MB2268.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:198::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Sat, 2 Jan 2027
 18:38:13 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Sat, 2 Jan 2027
 18:38:13 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: "a.hindborg@kernel.org" <a.hindborg@kernel.org>, "axboe@kernel.dk"
	<axboe@kernel.dk>
CC: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
	"boqun@kernel.org" <boqun@kernel.org>, "rust-for-linux@vger.kernel.org"
	<rust-for-linux@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 1/2] rnull: reject capacities that cannot be converted to
 sectors
Thread-Topic: [PATCH 1/2] rnull: reject capacities that cannot be converted to
 sectors
Thread-Index: Ad2a6EjOdJod7JIURZaKJ/vUExc9KQ==
Date: Sat, 2 Jan 2027 18:38:12 +0000
Message-ID:
 <PH1P110MB13637E99765D2F9A5C82C49ADA2DA@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|SA1P110MB2268:EE_
x-ms-office365-filtering-correlation-id: b89c3600-d330-4747-b5ec-08df68ff8eb0
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|366016|41320700013|1800799024|23010399003|5023799004|56012099006|6133799003|38070700021|18002099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 LhECy6QWPISMqDKSRT8la+I7l7WhcOa+qD4FEcR7dUseZqpp0goyG1FiVsl5pP6g/jPRarYd/SK+uJSsQ/6kRRO4MPIBWXgHnKgYEU8Lb8GNOMilpH3gOADvIoX85SdF/kgrGn3li/yglJm/CIkbaq9SjaiT8XK3P276DFRsrnv0rvKu7r1ES1DP35ObcvIAH8CpZUw25Huu5XH4hB/fSzP3QZJKMHrdOBsy6nOaFvHPOSfxGdv7H6wckkAnAjWlE6OHxhryV9TKtRPlhZB0jGdDoR0aMcNDcqNE32bMQXRAThf+YxVSFEG4Ru/h5kCKPVTioHCBSgz8Cw/gpWzoo16IBCMPRt5+2mudhgflK+KtFVoYoHwRSDOlWbRO3m9NBbUSTOBzy6UQuY9XmvKEx8wc9Wg4PRoaDBWdMkipbJ2r0pCrVqQN0oYj7pTL6oUNG/fNSkX8/y36QipXsLN0ReRnxeuwuGDGXE+/uJjdGVmte4M5a5RfIAtgDeAbPfxq27qs2qF5ymSROi4co43tcQmnIM8/+tgV+XxVVt60yaA5k7s5rBlpejtspFI0A/nWWW2gP2ajoDxNa+y1M3GHKp7Aj4FHAjkZrVrnJBJWgU5EcAQ4VBt8bY5TfDfsfpYeIMjkUdngR2lY6vWeKny4TzTuMdSH4f3zTQsWcqRLgSPvV4/Q+C15HpdU6vCLr+V568S34nQSfoSCxsMKZ9cdCuAPim6intrdZ0cvUW6aRkA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(41320700013)(1800799024)(23010399003)(5023799004)(56012099006)(6133799003)(38070700021)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?1PseN/Km5Qefcqza7O/URS7xa0RC1BZHoBIqwzs8VL5wBzpCLKG0u0npRLvc?=
 =?us-ascii?Q?1ScfdEnrn/TYqqPiCLoBz/YN22UhXRWUrIFR5PwjEV7HsN577AFxn3/3XsVf?=
 =?us-ascii?Q?yM/9aREHNkY3kcQnk6zXerO7hB6+TrQvPV0i6Y9tEHZ+XpJAs6RjbEW13y1B?=
 =?us-ascii?Q?l73QHs29yNm8jP3sIbqAWhRh/yAYiFTaWYo6j+WHyK+zb7ED7Okny1TJ8v8k?=
 =?us-ascii?Q?2CvU7Kh0YJvqsbdoNtCzMKrTCu61Y2eF+Vrtatg7MXCtH5wLJiO3ohEBRPwt?=
 =?us-ascii?Q?5RF2GHGiYR6ds5YyMcoJeXtCKkQqrlXu0ozm/O4C878AYnFmpB7lURttqp+S?=
 =?us-ascii?Q?dxlN1nSncoIOvfvhkZDF0BOyz7yeQe4XDCG4Cz3xkbxSZd//xlmAqRpKGVsM?=
 =?us-ascii?Q?tmUjaB0zWKN6KGUQQ71UYFq1GsXJQBi32eGHPPI8L99iAf4YqZgvxo+Rr7k3?=
 =?us-ascii?Q?6Qj9f94YKxKQQedovlKRSpfpQif5XunWJM2hSTdo7k/FXQQgPP37u4Wght3b?=
 =?us-ascii?Q?wGuy3djjwYnmj8hStmxXWXb1s/l7o/zTZ5eiqNRe3zrAAuYtaNhS4v/Iiasu?=
 =?us-ascii?Q?zoa7uySinWQj6FdTbMsRfpWEJt95SUuvq5a5PDjQ48duake/xUKQVsHYpZGi?=
 =?us-ascii?Q?ChM+teYJjO88JCsK+aDGAgAIZnuh5iQmz1JWxPUU8FXppE2pqIjWA9p0WvLk?=
 =?us-ascii?Q?Fh4gu3h7vpYRDOopoFUL6N3HW3Aaxmz7utRDS9NHFxjIsROYO4R3XmVPYJdj?=
 =?us-ascii?Q?FfGcO+jJ1aPC3a1Z82rPZ2HeW0wW4dJo//VqNbqm8CO/JOCbdJslo86grukP?=
 =?us-ascii?Q?0uigym4QDV9vC0+dcB5XylSoZAUu6G33QAGsnDEnzq6F9lTU5SMrtI1Hz3G0?=
 =?us-ascii?Q?LdNq/EG6QCwvcQ35tugE8oQ1ZhGgpYDrmpP6GkN+kFVkZd2OVAiCYvqkfQtd?=
 =?us-ascii?Q?iOrGVm3y7kmjxujbGVyF5XepSHHkmQkl5Wly6jEUT4NI6kr2HyIcUnWT92TV?=
 =?us-ascii?Q?3zVRHTfnFmTIogziB4HOX8EWK60MArkvn8UvyPwO9hezQ/9+5kQHKtnyN8iS?=
 =?us-ascii?Q?WfIBvckw23eNwitXhXy8i47AZtIWhl3WX2vozzE+hF+Zc9jXiCkNAFdXP+SJ?=
 =?us-ascii?Q?N86DwOKux4to1X2KQHKJkPLQ8bGG3qriO6fPbo3vykA08vLdjRsTrFHudbXP?=
 =?us-ascii?Q?WeYiQpXlsUIICgVCbPbkKYV/Cpn1YLQ+DXXAeruwl66Yhjov6Tx43fHaxp05?=
 =?us-ascii?Q?s82O7CZZB5Ck9oEuT8yf+hurMh8eOXTfrtcHkvGBOutb4Wvhlo7Sf3Bs7n4L?=
 =?us-ascii?Q?wcTbC8I9mWnz5vXwoJsyWU+ZFsTljjV/GCtQ9wKOyJGtJYuYris7MSeMKK0s?=
 =?us-ascii?Q?o+LGbNwqxqLJfn5yp6SWc8LE+7Rm4wBwTcjnPMvBOz657q4kmLu9XHhPcWsh?=
 =?us-ascii?Q?/XpC1+qlkw+58jXx+rbtlM+m+IecrQy3hD4fhMvjbxAux97Qwm+3oOzCF6/7?=
 =?us-ascii?Q?ylNaIc8kAsP5ja+YrLaTVGia15vGGSxHJh3R3OMmE3hJkAGtDZ6ACDVzT3PN?=
 =?us-ascii?Q?nsfWT+3kwrqQckydEQDmX1xHyPHrw/z1FL5afwNhld51r5rfHxi71/huzAjN?=
 =?us-ascii?Q?8gHL05Q20BQH8cF5vjpGmEvEFuKj1+pNCgWP3gVJhObVP/Xc5MogAghCzym+?=
 =?us-ascii?Q?0HDafg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: arescorporation.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: b89c3600-d330-4747-b5ec-08df68ff8eb0
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Jan 2027 18:38:12.9645
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1P110MB2268

NullBlkDevice::new() converts the configured capacity, in MiB, into the
sector count it hands to GenDiskBuilder::capacity_sectors() with a bare
shift:

	.capacity_sectors(capacity_mib << (20 - block::SECTOR_SHIFT))

block::SECTOR_SHIFT is 9, so the shift amount is a compile-time 11 and
is always in range for a u64.  Rust's overflow checks therefore never
fire here: they guard the shift amount alone, and the loss of the
value's own high order bits is ordinary defined behaviour of '<<' in
every build configuration, CONFIG_RUST_OVERFLOW_CHECKS included.

A capacity of 2^53 MiB or more consequently produces a sector count
that has nothing to do with the capacity configured, and 2^53 MiB
produces exactly zero, so the device is created with no capacity at
all.  The capacity comes from the configfs size attribute, which
accepts any u64, so no hardware or firmware is involved.

Name the shift MIB_TO_SECTOR_SHIFT so that the bound and the shift
cannot drift apart, and add validate_capacity_mib(), which rejects with
EINVAL any capacity above u64::MAX >> MIB_TO_SECTOR_SHIFT, that is
exactly those capacities whose conversion would not round trip.  Call
it from new() so that the shift at the conversion site is locally
justified for every caller.

The bound is exact rather than conservative: u64::MAX >> 11 is
2^53 - 1 MiB, just under 8 ZiB, so every capacity a real device could
want is still accepted and the valid path is unchanged.

Fixes: d969d504bc13 ("rnull: enable configuration via `configfs`")
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: Daniel Owens <dowens@arescorporation.com>
---
diff --git a/drivers/block/rnull/rnull.rs b/drivers/block/rnull/rnull.rs
--- a/drivers/block/rnull/rnull.rs
+++ b/drivers/block/rnull/rnull.rs
@@ -51,7 +51,21 @@
=20
 struct NullBlkDevice;
=20
+/// Number of bits to shift a capacity in MiB by to obtain a capacity in
+/// sectors.
+const MIB_TO_SECTOR_SHIFT: u32 =3D 20 - block::SECTOR_SHIFT;
+
 impl NullBlkDevice {
+    /// Validate a capacity in MiB by verifying that it can be converted t=
o a
+    /// sector count without discarding high order bits.
+    fn validate_capacity_mib(capacity_mib: u64) -> Result {
+        if capacity_mib > u64::MAX >> MIB_TO_SECTOR_SHIFT {
+            Err(EINVAL)
+        } else {
+            Ok(())
+        }
+    }
+
     fn new(
         name: &CStr,
         block_size: u32,
@@ -59,12 +73,14 @@
         capacity_mib: u64,
         irq_mode: IRQMode,
     ) -> Result<GenDisk<Self>> {
+        Self::validate_capacity_mib(capacity_mib)?;
+
         let tagset =3D Arc::pin_init(TagSet::new(1, 256, 1), GFP_KERNEL)?;
=20
         let queue_data =3D Box::new(QueueData { irq_mode }, GFP_KERNEL)?;
=20
         gen_disk::GenDiskBuilder::new()
-            .capacity_sectors(capacity_mib << (20 - block::SECTOR_SHIFT))
+            .capacity_sectors(capacity_mib << MIB_TO_SECTOR_SHIFT)
             .logical_block_size(block_size)?
             .physical_block_size(block_size)?
             .rotational(rotational)
