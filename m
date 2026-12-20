Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771276;
	b=sdMpa1I1LJy7omIK+VQM3qHBu3coHzmcjv04Mv+lLuyichtP0t4qWWV3fIX04128v6Lo
	 2Wmg1Bhf8/ysHXDQmv15NxFlwUeMUSdQ4t8FaBku7LaQJ68S7NWNsgIOR7Emi3vq/jWrU
	 c5sCfLQ1+2OPshWhMv1AipU+y4N/7V+/pS983MEyO3/vW9smoHaiGUmJFMEuKt43ftfKs
	 Ltanb8FV4lSktvDl6XD0rUYR5Eqoqez+rY9BptzXTEhR+tVKw9vp/wD6Fy/UMMGQsILmk
	 tYBh9yZrva0+Pjg5rC6widyNJaHWlgKf23c7av37xo18G4Pf7MvYDXNquJIlM2aI3Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j+/Q7AKSsqSf7sXE0iRgj8evTv+0qcmmfUrd4Hf9l40=;
	b=DU8Vz9CXDdO37I58KccEes5hrV8inW9FzlXaMKroR4JyJhCkYPJfxDghdTQTmZw1hq2m
	 mf/A2b9Rw5HKy3gC9nXDjaWc7h7PxnPU5C5eHKJf8VhFAb7qNzfmrehhGDwd0DJgTypYr
	 uCHtwLhxnHBKrDVTgXGKvW69CCrkFXoN0/DdHHum8XmUD46FJIevLgOitU19adw4B7V7U
	 aACn3NarlyN79djwqMwZLDYQ/GnTGqmFos9FvslfkmPpfR+8ZAOvuIj46STT0xj82Ktn+
	 rVUGXANv8YXLL9Gm+H+yBvGOb3wMZ/7FzVHCXmHQTUYm25BDBW2mzvatsS+Y/qDMzUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlqJ65oU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8gXea4C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A06606A325
	for <rust-for-linux@vger.kernel.org>; Sun, 20 Dec 2026 12:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A06606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlqJ65oU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8gXea4C
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9pgmg3808787
	for <rust-for-linux@vger.kernel.org>; Sun, 20 Dec 2026 12:54:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j+/Q7AKSsqSf7sXE0iRgj8evTv+0qcmmfUrd4Hf9l40=; b=UlqJ65oUqLexLeqB
	rKMpPqV7Js9ERFUNE8WLaFg4aRHa4DaLGbCOEesAZo8NpavXNSsBwJxpnU2LRs14
	lWXczJyea/lGnjtIG5Crg54DMgh0aZIxTgwq8i+48t9w7zu1GN9jt9Hf74gm0w7D
	tfv9SdUx+Entvk6Fm41D29aLfsKibCVhTDPfIu1Qa8N7jd90FQ8nvbVAdcV91912
	UGlyOMNO+6CiUY0rWhuhM+9LmfTH6jkEbUUehQLRLgNz7zEpxiksCawsCnSPLw/L
	Bq37Bs242dKo+YGGnYAKU36P4yF8dM84KbRRT+Rx6+gE1ogSp9ugKFyyd4hH3Xo+
	V/Udjg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvru96w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <rust-for-linux@vger.kernel.org>; Sun, 20 Dec 2026 12:54:34 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9c903836aso437097a91.1
        for <rust-for-linux@vger.kernel.org>; Sun, 20 Dec 2026 04:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797771274; x=1798376074; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j+/Q7AKSsqSf7sXE0iRgj8evTv+0qcmmfUrd4Hf9l40=;
        b=S8gXea4CKT43/TXG4BZMd4GYjEUua7T59gBHL9fuPH9q1jNuejTX/Th8Zp3wRyy273
         8NStYb5UE/+I4DMvUACUtskf7BzojI13vBAbH39Ms7BWRzEnQPEFqJXpQUAu6+K153F0
         cO4qa8Efdgv7Trg3JmyI5piA1SH20aS7PQ4x11fCAApfUhUW6FNx4D50E6oe3MxrAQsT
         hBk+fiACptBFfN0VUUE4+2spePg+n4wc+TaOoGSjbTO/YAyGDPHSuI9MvPviTR/Po4Rw
         JsXUSntU5DYuLyxytl3vEP/IVF9MbnxqICoMlNjT1AHPlaS/ICH05caAcV5EqayBy9xr
         +G7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797771274; x=1798376074;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j+/Q7AKSsqSf7sXE0iRgj8evTv+0qcmmfUrd4Hf9l40=;
        b=rq39y4kNHq27BXCUwYTPbOarPPj+5hEJueAMWPOAamJf/7HgvkB1EX1+4C8QvRKrKn
         As/vkSjRZglHT0nbC2NHIytp+3xUKu6f7dYPTACXR+mvsrUOIFVkf4MLTzvN6Csdo/wi
         VDZItHvhmBEbT8GrWFMQGp7WXJNTGTOJAdilJDm3Hvm6PMyZS2EdDQy5RE+kjf0hcaXu
         ogXTxF59e5Q+f0tKu4vbzXEdmItXyVu09m2/lPDgTLUes8xJ7YXDwbAo//he3U7yEmXz
         FF22m2zBQtNNuppcytMCTV3byCLdPXsGmCyvFiBzeaUDQO9Wk5C95lFSdqitb8BGGPiW
         DfWA==
X-Forwarded-Encrypted: i=1; AL+hErFsw3532iKnIVoRKaAimgOTndW1PFrYnAYhmWOUI2+TUEG6PptAP3WAscrd/Tq1g1MExubQJ5aKzrhAG1DMSg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGTKnWOaLNyuRAq2858Lz1ofIAktLFVTXPlUM0wVnGFpAJVk2CW
	ONLFtYJoVbJoe3XdCmco6d2XMmZdnKpuXiybVwh1Q3sCaczX/wjjzx24uD8xZpMSzlQK63y5V//
	1E326wqeVFIG9jCZB081lJnja3SGYdl3qkONcu6O18X2WwBR6FwFyHcCQ75Hm6Fn0wgl3oQ==
X-Gm-Gg: AZFdTZdtAdqHk2gvtkT7PNMiwHh30azt6/5++JOqs74D3yJLjU0tiLvXQ2GBysLFxaf
	BJHofeoifwsCW8tbtWidU4QTAWFv2fSfCJTKLnS7JOdXEXsBypiX3Dq+EiIT9eUf6ENYPKYDBoW
	klEtfoD6TpNQIENbn2CmjsEgLvdfifBlLp9bgt1foFo6kwTfrg8S10THB+1cPOQESgq6NpA/rhI
	w5ZNia3O89wGxY66DQG6CXTLdOrURn6Vk4JbwpwvW0ztnNA2uc40K93mEmK/b0HsxvmIsOKLmsE
	vCM9t5k3MWQVHmZzl4ij6qvL2sl3lR/00MHK/jB4zzQVB8dE0zRiUIzfZOXkdhQbwi5HObhsEWY
	FGk5tamHTpvp8x6ISVAhGh5/NBjv38HgteMYZFxbYg1f+Wli7xJXlAgYIkvjiPzCxfxDWyz232k
	5dOpKobDfype7HGyFt1eYpS4Ag1gEHQ1DEiUql9rNrPSAhy5pQn0V6PxI=
X-Received: by 2002:a17:90b:2b4f:b0:3bb:7853:57e7 with SMTP id 98e67ed59e1d1-3bb785367dfmr517848a91.9.1797771273980;
        Sun, 20 Dec 2026 04:54:33 -0800 (PST)
X-Received: by 2002:a17:90b:2b4f:b0:3bb:7853:57e7 with SMTP id 98e67ed59e1d1-3bb785367dfmr517839a91.9.1797771273469;
        Sun, 20 Dec 2026 04:54:33 -0800 (PST)
Received: from [10.133.33.178] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm7741949a91.16.2026.12.20.04.54.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 04:54:32 -0800 (PST)
Message-ID: <ae31bf4e-72a2-4503-a444-0b6152c75c9d@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 20:54:29 +0800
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
Subject: Re: [PATCH] cpufreq: rcpufreq_dt: Use static property names for
 supply lookup
To: peder.bergan@gmail.com, "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261219-perf-rcpufreq-static-supply-v1-1-99d375ddec04@gmail.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261219-perf-rcpufreq-static-supply-v1-1-99d375ddec04@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAzOCBTYWx0ZWRfXwconC3g43Ff3
 iVQGtaEpHqGLlesrJMd5kPASc8n77q2jtqIfrhaR0CfQduY7sTy9GV3ghkB4aZm7KJgTTvoPX/D
 X08BWDG7Z7d8hl5WuVB3Ti7POeBcgIIp2N+71pmAgQRTjzuaAKe1TorcIC6koL0yeSnU+Tewpgj
 6cGg3pHkXyXPnNMhZtZ0K1s5udnvZVMeNRqwlop34H4nC/m9kZaICcRjBq0YtjAuAfTiAaSV+Ri
 hUb5F5yqcuHtJb2mJsbUHdtCc9gwCptvckfQR9G0gvPU3HabwL2wxOxH984M4iidzO7gcGGO9uY
 B/aH1GWnYaze/KkBHR8j8O5Onsf/U8cVCQIA76TjwIqUtMWec1zXqnWntZ2ghx/OjMqdQ/FynVF
 2G1z+uXHI76uQLSwy5X0hixcUPwvLCJ4J2prF/RNuAMphJ7ZRym5Vc9tgDm0MtdBPxdnUsLQEAp
 2Lh/vwLolGhub078mCQ==
X-Proofpoint-GUID: 4FiIjuAptJEuH6Xd1ySYNGsDUS6k7wZo
X-Proofpoint-ORIG-GUID: 4FiIjuAptJEuH6Xd1ySYNGsDUS6k7wZo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAzOCBTYWx0ZWRfX9q/+IUA6nn5n
 HHHhCzntLEMYCPLiLf7hsI/p0C/3w3yC0+pb25OSvKWPjzknxXuN3C+woJxECvTRkxa8/Tz8ZPN
 3UgDBiiU1MfnkbkYSI8b0dYo2JWVVJs=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b27d00a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=ZCu-70qlRdXlGlnStJkA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200038

On 12/19/2026 4:29 PM, Peder Bergan via B4 Relay wrote:
> From: Peder Bergan <peder.bergan@gmail.com>
> 
> The driver only looks for "cpu0-supply" and "cpu-supply". Formatting
> each property name into a CString requires a temporary allocation
> even when the property is absent. CPU0 can try both names during
> policy initialization.
> 
> Pass C string literals directly to property_present() and copy the
> matching supply name into the CString required by the OPP API.
> Keep the copy inside each lookup so that a failed "cpu0" allocation
> still falls back to "cpu".

This keeps turning ENOMEM into "no supply", so init() can silently
continue without a regulator (since 06149d8f2216). With literal names,
how about selecting one without allocating, as cpufreq-dt.c does, and
propagating allocation errors from init()? That would make it a fix.


> 
> This saves one temporary allocation per property checked, up to two
> during CPU0 policy initialization. Copying the matching name also
> avoids formatting it and scanning it for embedded NUL bytes.
> 
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
> ---
> OpenAI Codex assisted with coding and testing.
> ---
>   drivers/cpufreq/rcpufreq_dt.rs | 22 +++++++++++-----------
>   1 file changed, 11 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
> index 656bc960f5418f..7a0df179cefcd8 100644
> --- a/drivers/cpufreq/rcpufreq_dt.rs
> +++ b/drivers/cpufreq/rcpufreq_dt.rs
> @@ -22,22 +22,22 @@
>       sync::Arc,
>   };
>   
> -/// Finds exact supply name from the OF node.
> -fn find_supply_name_exact(dev: &Device, name: &str) -> Option<CString> {
> -    let prop_name = CString::try_from_fmt(fmt!("{name}-supply")).ok()?;
> -    dev.fwnode()?
> -        .property_present(&prop_name)
> -        .then(|| CString::try_from_fmt(fmt!("{name}")).ok())
> -        .flatten()
> -}
> -
>   /// Finds supply name for the CPU from DT.
>   fn find_supply_names(dev: &Device, cpu: cpu::CpuId) -> Option<KVec<CString>> {
> +    let node = dev.fwnode()?;
> +    let find = |prop: &CStr, name: &CStr| {
> +        if node.property_present(prop) {
> +            CString::try_from(name).ok()
> +        } else {
> +            None
> +        }
> +    };
> +
>       // Try "cpu0" for older DTs, fallback to "cpu".
>       (cpu.as_u32() == 0)
> -        .then(|| find_supply_name_exact(dev, "cpu0"))
> +        .then(|| find(c"cpu0-supply", c"cpu0"))
>           .flatten()
> -        .or_else(|| find_supply_name_exact(dev, "cpu"))
> +        .or_else(|| find(c"cpu-supply", c"cpu"))
>           .and_then(|name| kernel::kvec![name].ok())
>   }
>   
> 
> ---
> base-commit: 579ff0cb0937741c6cc2202f0bd5372ec4389865
> change-id: 20261219-perf-rcpufreq-static-supply-67ba1c735fc4
> 
> Best regards,
> --
> Peder Bergan <peder.bergan@gmail.com>
> 
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
