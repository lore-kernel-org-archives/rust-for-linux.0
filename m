Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798915103;
	b=U7dOSZT0qVizOvQiUfkA6OxonvUYkDTFA46BmfHjWmzAxnYtygWXU5hzLP1UFMnJkc0V
	 lNE2tSXLzYWmzGqDYYGI1QOfNQb0CZdM4CDw4sUPduiqbYZtaR4LKL0zmmAWUGBieZjqc
	 vf6PA8A1re7eGa/bKGnEy/98f2PoqeFO6VXHpdKznqBAr4X8AocCN2iRKY+RDFWk+FFR9
	 2/Mwsv7zsZDO9/spQVmxGgyNPt5t+H0fPZ4ejPXyiF2CiC5mq/eF91EWcyoSF+Zpjx2++
	 gBnDw+2DDll1rVBaOuInTBTyvFLidNXbVHIKKbiPm/aOMt3K5P4TE0lEIb35GSMsIxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798915103;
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
	bh=DRKf7Nf24hp16ZEbvDpOW1W6AQif4jFfRb+hQxixCLo=;
	b=JjtrPeWRMKhH70mU8EF/EYZLLEsSQD1KVmpo8uiA7VYMON+jiHkqg7HAad1LpJf8KxdM
	 PmMnXL5at8UqAJK6MyFGHDQ0cmUaC7nn5oboQTfcYOVjIpw+2wr+ux/cjMCyyQc0EHCKZ
	 kOF+2nLlWvIiuoqn8/GU9LajknkVuF6Sk9zU99WF8HZ+EAp8WlOGLV2o43tF4bzdy+gCr
	 3cMAIG/iYAQlUnvjQa/wpl1s0wCS8t0Yi2VPu7FGqLRTDP/JzkTk75hTPQkAGlgXyuWNm
	 WJB2HpMx4oBFAroEljk9B2vXcyVmcQGxu+3g9TzadtCGvnQ/SuONC+0OeHLRpfHOIgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arescorporation.com;
	spf=pass smtp.mailfrom=arescorporation.com;
	dkim=pass header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=FoUnRarP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.48
Received: from USG02-CY1-obe.outbound.protection.office365.us (mail-cy1usg02on0048.outbound.protection.office365.us [23.103.209.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF8F0606A693;
	Sat,  2 Jan 2027 18:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF8F0606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=FoUnRarP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=osyCLuf0QDBLeHk4vWErztJS1jRnShpEfIO10kuDVuw8iJnK4j+9ZUPN2pwfpzuKFqRaNCgx3l6Dt3Ec7Fw9R0mUpkvjCc0yPdoLusKc6MhWvcpY9zcUBYGzMPbWwJ6JXw+WoSB7HruD4iwe5k/5kWrrbBt5Ixtjgr7U/smXBDmLOvMthRzZKmLRbNkQOXoomoHA4kYvH2LvC+Oq0LV6lxeOIeWx1hAH51Uk7EUZEnLAhaGKZeoj09+sThH7Ct6DsX1Ngi5WktIovcJ8RM4OyBp6BvKSuLyqCRRyrmWI2vlI3pEvUy4EcI98FHyHZmQUXR2DD7cDUrJ77SuakdN3bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DRKf7Nf24hp16ZEbvDpOW1W6AQif4jFfRb+hQxixCLo=;
 b=CYs0atSUnxLSm4ODe0d2LUpBZVK/FT89GSmVN+bNTk+gBqSsJx+vN6+RoGMzTHk9zovoogiXU5fyol1EK6yVBcTg25v/YN8UA64vBmTmH3j6sODeICpM03jzoMIXcMSHIXa3k27PSo6+rOBGPzEq6aeZbHdByupnsvGvwE/j5BB8bNJWausRwFFMH4WYR/Zo7MbGrryF2BGTRTRwyr0bBhzJCgYWkuvdaGuKOH0TA5l8QnuF6IrElzxRTxmRs9nSjLody8eI/t/SlVMh3GXJ2wMqxQmwaaUul6apAxtBKZSEe+CAEOHEQzxjJQnoy77Yqd6+z5iqifvaBCVxWYsMnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DRKf7Nf24hp16ZEbvDpOW1W6AQif4jFfRb+hQxixCLo=;
 b=FoUnRarP7S2so3Qwm2cW1KFx3eG4gyHSFrzg6NbxCT15kh3BkBHsdKOhmWw2zuqKdEcuP/jk3Vejm1Xe0FswLaIsSorKSeD0QZMmxXQoudjWeVP8DMAnewSpiUtGkEy4nfeQfnqmMDf3SydsG5jOFuJ7cTaExsE7QyNhBjcEaMRRdO1UrD7UsmaWH/tuZuyQf2swEGhIVgT+dFjBz0qJLyNxZNYH5Xo1dodPk00TXKfrQiCP4M3Ms9CrHIumgA6rS1CjXCl8nqbaG91EeNzObKovZcHd1vNHxdJlTydCl1zvVTT6CrGETdyaF74X+8j3Nmr85+LVDOAcDFuHJIjPVg==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by SA1P110MB2268.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:198::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Sat, 2 Jan 2027
 18:38:15 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Sat, 2 Jan 2027
 18:38:15 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: "a.hindborg@kernel.org" <a.hindborg@kernel.org>, "axboe@kernel.dk"
	<axboe@kernel.dk>
CC: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
	"boqun@kernel.org" <boqun@kernel.org>, "rust-for-linux@vger.kernel.org"
	<rust-for-linux@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 2/2] rnull: validate the configfs size attribute
Thread-Topic: [PATCH 2/2] rnull: validate the configfs size attribute
Thread-Index: Ad2a6DRXn1TK2gOTR2u+SATKe+ZIOA==
Date: Sat, 2 Jan 2027 18:38:15 +0000
Message-ID:
 <PH1P110MB13634F856822886C9F1E9679DA2DA@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|SA1P110MB2268:EE_
x-ms-office365-filtering-correlation-id: 253b6b58-cd7c-4240-7237-08df68ff906d
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|366016|41320700013|1800799024|23010399003|56012099006|6133799003|3023799007|38070700021|18002099003|261026121527099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 muTgX6y4Fd6qm1a9BMGLxw1P5N71hJfS+tAyze9SVxWuRlDHO7+kNUichrR6bVCVqZdtgRFmo1WxBwPg5OzGGZdAb4g2x1AXM+ijx4ieAtMt9roLWbliAXsE4r3mIXNrjo6lBTFaIjF5kd0IElivx6iJhWY7Qj8K5udNyJuRcYxTfzwFel2BzpBiD9O7DBC8Qyo8NF+vhBsLqV4xOX8qithUmcagUcw8a4s/OvlcdceA2Byb/qwC3QxPLRVIjqAWraKROVl3fnKyUpqXuzoP6gtWBN7N+9aRQBW6PcN60JXvH9HUWZVQ0yynz9eTqKVOpaxdqBovr4z1hCYSQiAmvT2w7swo4PQ9a/3ML7HyES63vWcPYvvjOG16HwsY+lekjUjRwRmVFuGEnH5m70pA+gP8qrw4m4DE9R84P4asRSOEzvJjTE7woDweiiJUNJgLOFriZyjh7iujQnOfrXyIurBJMsXwySvv3rk4CznaGD+fDwIXKi/CBHdAQw3jvxKwpaLO/YoYKs1EicFJeNsD4WCYUIjTGFWe26AXA+iNrYbpF4JtwZMiFAhp0xFJhkhJv4FyEI2q348hITkZ7FnlFopPQciwTrYF2G+EuG5vqm/A7ZYWEoinQkQNb3WH5mHGooxIDf0n9OAZQ15ftfAOl3w6qlRX9i6SBtgw1LSw/gHEKQY3GCmq+Piplrlokrlqmdlz+RkWWRk20GPhWWfnZpA3HySuOiQIpfFJmSyNk8c=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(41320700013)(1800799024)(23010399003)(56012099006)(6133799003)(3023799007)(38070700021)(18002099003)(261026121527099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?cGhMwHUrUTkmboNQ3aqI/A3B0PTvWr70vUisX7BwugRcmlNqSvLNeCsA3nga?=
 =?us-ascii?Q?ES+k8XF55PtOj+ryIraxRD2jnvDQMkdzbV8iEn9shyMk7FbkYrFJbLCrl22Z?=
 =?us-ascii?Q?DuM08O5KMaFvJsylpCzvtIGtdNqatsPttsa2UK4ink+IfFdiHC1Pc8ZWpQTj?=
 =?us-ascii?Q?nCApVogCf7FdsKNt44yI4SrtjVXbaB+3JfDGSGeZisFebQSUH/ShBFk9tJeJ?=
 =?us-ascii?Q?kk1y0Fjhe4ID7ReT6uwDQZydsaQbThVuYqR1vIKchThiog2Vyly0Wm31Vry9?=
 =?us-ascii?Q?2S7LdoqN2efDxS7EWwJ2JDtK4I5wLmg/LN6scvRDpMpx4WlUVSILPlkK66rd?=
 =?us-ascii?Q?6KM4TT6GojtlMYkzgy4UttSum+HUI3CRwBl49MzV4Rzq9Y3d3NYMkXf6CZb0?=
 =?us-ascii?Q?ix1/ftwubjXu0KmrJ90wSqPTOdrJpEw9FjTUuz+JmvrtfogCX6vFKPJFmViP?=
 =?us-ascii?Q?NQw4hHqn0sXmAf9JaA5tqhLkCxwoTPcXus4GF9U8KlaxLU5YTHXMhKBKnmn3?=
 =?us-ascii?Q?7mC3Wb2Xk8eKsDodDC4LmzoIoeESoWRIWndn+vWpr1BQfPcgIukkiFvZvm7O?=
 =?us-ascii?Q?ng0wox+Jt7UWaqAgoNt6rs+xi4So6lf5xHX/9NrslW0yjaATIKF+txDg2hzf?=
 =?us-ascii?Q?IWN8Z1ay7pl319WJqjU65G2GKtlfIL+lJlKp8JPzZYqslfknO8BcQ/qovIg/?=
 =?us-ascii?Q?B/gvdhkJvTIMnN1VA+b3aQCZ6GnmNU2/qatyoicm1BRJJPOHTFabsvUKgvJr?=
 =?us-ascii?Q?m1r1qoa0WG0Z68n03CcVrRNRJdl9cb0AW5c5XhKnQLjHgfyK7oX6XNxYlewG?=
 =?us-ascii?Q?ipl4fj/E4QexLurfvU6k4qB4TYVSpC2qBnhmxYQQ19Yp3KQUFi+eeXcLYEgs?=
 =?us-ascii?Q?zOMfJ+JRDpdet/0vv8dtFRKNg4fT8f3tZtPYZxl+AWcsTfrauXTBiVYIU/u0?=
 =?us-ascii?Q?7STzkamDOVCrlXuhjEsr8gi2hHWlO43jAjbL2I9Zbksze88QM6NOWr+qbZ6+?=
 =?us-ascii?Q?vWS+jeqsdXn6aCUR0pLmFPM4wG6hmEmxKlnD7+vwXNJ0lH2bu2HJmeOIE8hP?=
 =?us-ascii?Q?H/kecv3Aib0AmQ90VNHlaDKDcDwIvgT2wEvXtB96lxhGuVgp3yq7S2ZzNjjV?=
 =?us-ascii?Q?shgdd9LpYNgqJPUr2js4txULdghrpUaBw2c2vYnnuQHnWvWLgT8f8d7+WWCf?=
 =?us-ascii?Q?RwjgaFIExqhxDHUbY7eGJBC6W8uGYKAAO5ES7osf1gIkze2TXWQpDATGqDV4?=
 =?us-ascii?Q?Rl2aMInTZWQ0mGg8GdGWQsYL/XFlX6rFwcVIEXsX4w1AZYGWug8H4mD8Rt71?=
 =?us-ascii?Q?b2RI0f/tlvNQ5zkJKnUYBuNl3Y3Viq74tusjZo2V6F9pKjY9phNhICmFfb7s?=
 =?us-ascii?Q?XLGjSIaUXKrbHodZhifn//Wxtnzx7JpRg/Wr3oWTmoJ5t/nLqqnrTV2P0JCF?=
 =?us-ascii?Q?v9lDhjMXigkwzcg+iBx09CgY0hWaIzX4LztmVic36N9MI8ZMXQsM4HFWOmtF?=
 =?us-ascii?Q?JE5NdsXGxDPEQ3ec26BiqebEudxX4f3th0TLmGCk8YgtZYUGKeZ2LWOealG7?=
 =?us-ascii?Q?IuQ5kaAON9fgoqovBLiSCI1RpncB2GA57lr8sspOhH1jURt3MomNiEFVcH0O?=
 =?us-ascii?Q?bYjNcmd0WTjc+zqe4DoxhPXhdCG82IG3Cj2wLiRslTM1tB5yxDpPCCJQlMjj?=
 =?us-ascii?Q?YkuwSw=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 253b6b58-cd7c-4240-7237-08df68ff906d
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Jan 2027 18:38:15.8266
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1P110MB2268

The size attribute's store() parses the capacity written to it as a u64
and stores it with no range check of any kind, so every value from 0 to
u64::MAX is accepted verbatim.  The sibling blocksize attribute does
the opposite: it parses a u32 and then calls
GenDiskBuilder::validate_block_size() before storing it, so a block
size the device cannot have is refused by the write that sets it.

Call NullBlkDevice::validate_capacity_mib() the same way, so that a
capacity that cannot be converted to a sector count is refused with
EINVAL by the write itself.  Without it the write succeeds, the error
surfaces only when power is written, and in between the attribute reads
back a capacity the device can never have.

validate_capacity_mib() is pure arithmetic and takes no locks, so
calling it with the device mutex held is safe.  On rejection the stored
capacity keeps its previous value, which is how a rejected blocksize
write already behaves.

Fixes: d969d504bc13 ("rnull: enable configuration via `configfs`")
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: Daniel Owens <dowens@arescorporation.com>
---
diff --git a/drivers/block/rnull/configfs.rs b/drivers/block/rnull/configfs=
.rs
--- a/drivers/block/rnull/configfs.rs
+++ b/drivers/block/rnull/configfs.rs
@@ -247,6 +247,7 @@
         let text =3D core::str::from_utf8(page)?.trim();
         let value =3D text.parse::<u64>().map_err(|_| EINVAL)?;
=20
+        NullBlkDevice::validate_capacity_mib(value)?;
         guard.capacity_mib =3D value;
         Ok(())
     }
