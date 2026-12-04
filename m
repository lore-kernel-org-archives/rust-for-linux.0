Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389889;
	b=FdFkTj1h5Rz+KePobeFvSRVBxO8XKMCDuEynvncwNkgdsOFbAc8DVX5/BOC2BUr6cLfC
	 xV/oNKcDKxHeBUkDZge2mKLncvjpv3K48JGQrX4Adce2Y/LbS0jdHnZVyhI89B5Q9cFf0
	 gaOp5DE4dX7zD2j4R6Uqx11iUSgjvg5HZOKCrF8v4ZsiQnaLAdxyAxfT9erxjXrnoPaGb
	 ShbiVoljTf7PFJS8tJ9rP62GX69FW7n35mPLOdiciiJKwWgCILtzA6XFAUS8QqZM5htrd
	 SYk2UGrYNwfR77Kw+4iONSBI2+YHVcezlAIS5cZ5g8aZy7zzfT6oTk0WS8bRhI/Q8XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389889;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ylLUvmF91GaNlS0To3bwVU7JMnnD12jMgYwcvZMfHfQ=;
	b=QJ0spnatK3pUtsrgDlI5dNHWdLGrqTSF6bH/GNSVxlDTh3V6doDP/NO0JTdAIdGeq8PA
	 gaR66tUaAqFncv2sFaTERXEz18397bJ+Z7t5cks4e18zsRhwTo0nR3Fq2mW39p2d4F6lg
	 Yog0X6qe/nlAswjIYHnFai8UjR1EtAcN8LklEi50mjSr+7bZ3MxbCqwN4bGDs7rIm9yfl
	 kZTmuv9Qtco6JMfUFvp6Fo9OMfrLtcHUGknQe71NQqh3pqFVYlaj/YHkBFn8fRkjb/4GD
	 qnsTSUiojTaGEKkr4DM59Ev6X8Ci6J1oInTehM7if5bs3d6ir9C3nh7EvxLUqp2+4Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=grBxEVJl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YaniupK1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766D7606A322
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 13:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 766D7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=grBxEVJl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YaniupK1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIL1A839935
	for <rust-for-linux@vger.kernel.org>; Fri, 4 Dec 2026 13:11:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ylLUvmF91GaNlS0To3bwVU7JMnnD12jMgYwcvZMfHfQ=; b=grBxEVJlIdJoIKxI
	oIjTawiNfZToBJxCl5fHQFGZdLRzQt+hFqoPhHkWzIqztRObra6eSmGTUBmii6t3
	pX14IBeIK0Kp+LH+PkKnpxBVDXd2ilJ+dn3t84cshY7Idb2T9GoLTRv4b0h7sF4i
	OEb/TtDRhYSJqYcIHpeA/xSYros9H1Aah17rcijjpko4iZklsMAeNcJ3GJIhv4TS
	7g965tTCMyfroeWB74fFNIYmmiCHi6HKml83d8pvH+dpcwCA610KEw1XE/ETS2pV
	DfRHhrDDpRmtKWiHhK/Q4i4voFY8V0e4L21zSzjsTe6TNinQ6plcWluu3Bwzgjl6
	oz1ksg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7psdy1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <rust-for-linux@vger.kernel.org>; Fri, 04 Dec 2026 13:11:27 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b574438300so923634a91.3
        for <rust-for-linux@vger.kernel.org>; Fri, 04 Dec 2026 05:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796389886; x=1796994686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ylLUvmF91GaNlS0To3bwVU7JMnnD12jMgYwcvZMfHfQ=;
        b=YaniupK1mYMwwjQtHBvsUef73avd4aGTx5vpBLlMdM0y244z43ZbT7LIgMtY37Ze4q
         NCPMlIJs5G+CTFSsg/NkXxUfeqKfxIUDmKxbcMn86aYX6lbYI5vOSrkLXYRObKfllAsh
         RaVb6e+7iJXEoVN4BPU82JsFeR4Dgq8jzw/nR5ppMmHVRRUQWpvS6l8CRPkqCVf4Rc73
         37xtysEr7fgrwLHX6cGoeKgkcGsVXM65s0anuGUXhlwUJkF4NfPosZOpe5jmquAgrnwe
         1AEecVpv+Xjj0/5PCmlNGRyAdjq123qB9oc7UJ+uyWuxGKRopxWi3SFlcKpp52PVb1LB
         3vyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389886; x=1796994686;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ylLUvmF91GaNlS0To3bwVU7JMnnD12jMgYwcvZMfHfQ=;
        b=gjvP0OvE9V8LNdXeZ8TJ52TH/skwo8rbjUqPXaNjZpZRsg6r3WAVDIWjTQTLaEttBY
         p6w2bzQJN6ZAf4vpdyFtvEf21SxB6FdkY3eHPEca9u5ftjSb7fULs4dhi7x39sFy2kHJ
         YW/DWVPr+2n242aG0qmRTMneUIBmXFi9zP0gJ6KdjDWbDZW4vWkrtjRK0EhE9aaGFZo0
         ZmXUGhrjVS36dTMgfOCuk2mtnC7rfuRlKoUiStBOtLvTTfLAjdhbU3cW0dOXz64Wnkdv
         9XmZYzNknYfNVRsWhwXLT1OeHrlJ8rDHBCQzIxZLyPmrwkfTl+tJhHyQ6HwzsTQl9S9/
         er3g==
X-Forwarded-Encrypted: i=1; AL+hErF009Xe2ca6R8P1eexnky9R6FyxrGTmUKlHjT7Ra48eE59NJXUH/vRlTrsTncylnO4R1VVQs8T/PMJh76PM6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGzY0p7o8vCULb508eQ3E70Qq29EkAYJ0vtEB4FYqPNFzeIWlYw
	uVfn66rnTx6f32V25ylLS6wPuRgeMP3ZjCDjvu/G4sBKu5vXq/Hgvt0mGmTWqAchNlCYb1vgzqZ
	ob+CJcdy55rPoC/Yvi+ctjETvEDTX/Z2u6xmrDJUW/GIYTCTDWRF4tlg0+qzQz5W2d/w1AQ==
X-Gm-Gg: AZFdTZciUSwtjpYB6BMptzsnS8VotixoQMbA/YXZ4dy+72NqQu0oBVZ0za7XjHbeTcS
	OlCjiAX22OHI2vMHZFvq5tW3ScCIr588X5DVWInkOQYs7MUDN7AnRdZa6lBOl5+loZo4QfCGcHI
	MAOX7lIGxGGes88o43iOSi2/Dyd8NzIRbKWtt7lafq7w7IxZVt5R9W5PV989YMPZNGrKPJ6OKvb
	IMq0Db/nUrZ76epGKnT6bVgmYQfQ56oYzfTAWIMlvrWHcWAfsKn9mQYcev/f6jG/3Q94nyGzLJ7
	M5IN4zLi84CoIxao7CIEAgyELRsKxAWdFEuXQdEQw8cVtyTG0nDOiRZfvVjYsknTZo4EeGGz7ca
	KLe50KwUI/zecTbKJ7Z+vvvpbIsDEciLXz8dqMbwJstvwU0Hoa2khNZ3oHaEDV3zN3d16p8bYqd
	zRep/gsPGFV9mcnIqiExHWG8Jxyk9NLPrO6QCjDlwfwq8=
X-Received: by 2002:a17:90b:5603:b0:3ac:80de:44e8 with SMTP id 98e67ed59e1d1-3b5e0684b5cmr1902987a91.43.1796389886040;
        Fri, 04 Dec 2026 05:11:26 -0800 (PST)
X-Received: by 2002:a17:90b:5603:b0:3ac:80de:44e8 with SMTP id 98e67ed59e1d1-3b5e0684b5cmr1902957a91.43.1796389885621;
        Fri, 04 Dec 2026 05:11:25 -0800 (PST)
Received: from [10.133.33.37] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5e2569e3esm2795217a91.7.2026.12.04.05.11.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:11:25 -0800 (PST)
Message-ID: <e8a8f1b0-dc3b-4ec5-bf38-c65b0e79e8c7@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 21:11:17 +0800
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] rust: cpufreq: Add `Send` and `Sync` bounds for
 `Driver::PData`
To: Priya Bala Govindasamy <pgovind2@uci.edu>, rafael@kernel.org,
        viresh.kumar@linaro.org, ojeda@kernel.org, boqun@kernel.org,
        gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
        a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
        dakr@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
        acourbot@nvidia.com, work@onurozkan.dev, nm@ti.com, sboyd@kernel.org
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org, ardalan@uci.edu,
        zhiyunq@cs.ucr.edu, dzueck@uci.edu,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261204010823.10596-1-pgovind2@uci.edu>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261204010823.10596-1-pgovind2@uci.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1MiBTYWx0ZWRfX5e0EzXV9SJC4
 ylKmMejv2ft4Fp6IWJTiBOYOdgjt1gc9kvOidHZP/UiiX0vkMRSzTYRcyxNYiTEcjiZKYxSx0jr
 N6fXsj43SGpyhUI8JsmYECrEaBRGBgPtcNTG6xh7CQPtrMYfUcnTTtnum9JB1rF+H0Foi+Q08FV
 E3dxKoJ6Bab1jEm0j2Qg11BERPYXfpoPKGHCUKe4Uf4yRCSJY06H/5Gbbsc+Xva7Rlb/f+U96Lr
 FuXcUTUphoCdZCRn7R1lJKqjnbUhIddkiIm3ZH5ss2v7uvSvyiHNAoCuEqZhAr+3i08C84wUX4b
 TdxBLyGQuylVHix8e85y52xMu8dlhKgpo79Ws9yAkn8s17IrKa9oVaydzROH5laWL7J+/ibraxW
 4mDO4ZGgAy77tZ7g5pFUHVBpvw9LBymbS/jfIVHbqOzXbbFR3PeyT4iHtCEX6vWnPg1NYjS7SnX
 gBMTaWjd93IzbHCB0oA==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b12bbff cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=jhONT5jv93BO3eYAVi4A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1MiBTYWx0ZWRfXx3p4q8xFsZS2
 +r/zHj35XyjJQMR0zl4hYDZjeXqkRYxUhWRvankTND7Y56XK6msPt5PxbIaz51SXl6Uv+0jX39I
 VoUAjw5O12AQiTwY9R9z8vphpRpHXLY=
X-Proofpoint-ORIG-GUID: Od3klOJ9Gk-wmtyKfRXOHExpyeby28kh
X-Proofpoint-GUID: Od3klOJ9Gk-wmtyKfRXOHExpyeby28kh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040052

On 12/4/2026 9:08 AM, Priya Bala Govindasamy wrote:
> `Driver::PData` is required to implement `ForeignOwnable`, but
> currently is not required to implement `Send` and `Sync`. Driver
> callbacks can obtain shared references to `PData` via Policy::data()
> and these callbacks could occur concurrently on different threads.
> Additionally, `PData` can be moved across threads through `init_callback`
> and `exit_callback` which transfer ownership to and from the C cpufreq
> core. Therefore, `PData`, a type which may not implement `Send` or `Sync`,
> could be accessed from different threads.
> 
> This is a soundness issue and no known failure is currently
> triggered by any in-tree users.
> 
> Fix this by requiring that `Driver::PData` implement `Send` and `Sync`.
> Additionally, for rcpufreq_dt, remove the unused `CpumaskVar` and implement
> `Send` and `Sync` for `FreqTable`.
> 
> Fixes: 6ebdd7c93177 ("rust: cpufreq: Extend abstractions for policy and driver ops")
> Reported-by: Dylan Zueck <dzueck@uci.edu>
> Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>



-- 
Thx and BRs,
Zhongqiu Han
