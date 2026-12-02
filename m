Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191839;
	b=uQnVOUiaF5GLmKm7GC/IoRIqMy13mi2R5HUmcD8fUJDpeBnYENfgl27bUgYWDEBeFJ7b
	 udcrV34uK48n0sCH8DYxXvBfP4N0rS+aOX8fmq+OVZfn1dHZ6Lr34rMAe03R0RYKVcLpo
	 HD34up6GkiZ3MdXCETmD2xx9H+A5y9/oMFbcQu7HFEBtdVF355LAmKdWavM8aeSg5JugX
	 OF+0jo2mYBojH2OpPWSSUPK4RVS8NZoxfSrod+qbbXH2nUZnxqYzWczt1kamoK6/JiswC
	 tarSBxd3hqLJ9nwcX03cUI2BQEuKJt8dKd+LJKe+Fga5ILldrb5cljF+MrXwg9Ckn9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WlunsCbhRPXKLcdl4/c6/bBOUKAEbm9j1pTrf52fI38=;
	b=2jREE0asOWXBlm3Yi+2UIbxLQ5wq+qvzvoOQwYLLdGIy4U7+L+EeclDNsXan1sVltxNB
	 eP6LI872OE9MljMni/ffFi25v8A5aXM9J/6meQA+aL2DNFOiR7YS8i7koGmH5j9lgXBMz
	 b755suRYWOGtW8rqxjqDHjHzIqN2D4cQhTpHYI4tJ9foI2hCmCwugQXfg7ydsPjHDM5dm
	 gu6rZJnwXZxQxQVttb4gHFZ0xdcgXkSJKEXQ4ntbBucj+Deiot3t90pDMuwbvzN0edNPG
	 I+4UUC9Nan7YdBlTS+5GVg9j8KcR3DyqSkhu4c0mzjBl1TE+QP1mRYW5VxfHm2iUMXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WEAu4W/z";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LlIsWtUm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A438D606A325
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 06:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A438D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WEAu4W/z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LlIsWtUm
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u0dl2665487
	for <rust-for-linux@vger.kernel.org>; Wed, 2 Dec 2026 06:10:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WlunsCbhRPXKLcdl4/c6/bBOUKAEbm9j1pTrf52fI38=; b=WEAu4W/zih0G8xPj
	QKgW916a3c6AFxBKjU0IHGtIJLd5K2o2v6d7tMaAAVKMxR8oEwWuXP5kAC64j3p6
	krm+AmDjrDYKFXYo9dJ38XJ6o+GBpttWoud7X3pLNO8crFuk9JlQAQAgiqUWeEJq
	OR7LWLfbRqo73xSOdIGFbmXW5YIi3zQnYsktUcttE8ozBWk6UaTTfPZuKBHbfbXM
	BKSGUtgjvbCo9oQAs4a0Ic/q5bJt8tM5QoZxuclKOczeAJPbZZi0ydN/88wmlBZW
	WOhn9tkfkEKxjNpR9xZNn1g7KqlKKJSxUXmQFkIfyU8ciNfVk6aIhMqjvSqQLXwP
	IZBSjQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9224m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <rust-for-linux@vger.kernel.org>; Wed, 02 Dec 2026 06:10:37 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso2130148a91.3
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 22:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191837; x=1796796637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WlunsCbhRPXKLcdl4/c6/bBOUKAEbm9j1pTrf52fI38=;
        b=LlIsWtUmyyjfy8roYJa51vGZX3WYR1elFGlZLugv2SMc60wyhEnt9BhtOFg36E/smQ
         kC96mwbWwoxRgitegqKqELQb1+tMHKYs97Fu9WBTpicpoSmpiJhJDucn8jB7BBVUFUaG
         KyY2WsCRG7yTWllN5tDvSANt/Bqm5U5fQqaen46E4OcUjHxpPw9cxvNyiXCUYfRVbVJD
         Zp0p4Z3N7OUC7IfhAug7yuf77QlNiQBIu2JCzkNLISx5Gi5uJSl/l9oiZzcE5C5YdEZ6
         dbUsW0YWW/LPNtG1tjRc/PqKO9ijx8zaAgeFcvjINo29dxX/WBcED6W+l1AN5deb5/TT
         SzZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191837; x=1796796637;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WlunsCbhRPXKLcdl4/c6/bBOUKAEbm9j1pTrf52fI38=;
        b=d3u4Pg3kHiXuKNM4mnIGNoH86vNFDfbT8I5ELr5P5Q9NNKwTOG9oddkypn4DmBMJwC
         BK34nnWhwtPjjSYZyXsKXvNHEfbZUVGeq4G91iYcj4bQLtuNgZoK0NqLBW/KOEpdPVB/
         AiNKaB0zbMHQYtYypOlmMPnvqlu7w3oC1JOxX1HArr8xHAZLZrMuPLGta/ViC7Ckjad8
         4Hq6rzNXb5LgULNEJzHiai3Wkb4IEfL23jmazHltaU9F8/xse72LmFpYTFH3f+3vueQu
         mzLMBqCmd6oGISvxvfyCmhH4Zr5xS7xD+bo70t1Yy1hbzFzFYuMEoyZSCN0pLubOSMiS
         ZmJg==
X-Forwarded-Encrypted: i=1; AL+hErHy8l5UEayLZ6YaCfSMA8DgKTA0qFYhm40PRjDd3feC5/MwUk4AOn6XTvSXrito5pF/rxkEnUCSApfaKW18cQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z82gSmKx2OZ6kRfUc53ejGQWccPbl7BuXSCQZjydBKldHMMnLk1
	gHB0mPVGIRdcFT3/90a9zrE03DIZh4KTA4Us1C0Hgyyz09TqywtEiAlKvbYuElmZ9kOQJU7Dmpr
	q+DocHcSznQccoquwEGPY1bzwxNNRD3sMz7tTKUAxg+nOAciGBVPaqMAMgtlXXqaN9/7pdA==
X-Gm-Gg: AZFdTZfOjXSzt5XbRiWXUxlEItMMBdBzkl4ccz59EvO0CewJ4Owb2tXfuiyCEU7Y6wP
	kW8UPWXSTPZm42E+QvzC6qTK/pZmb7ulcNwL9Yx2XetiPmvpB+rhRC6fLv82nH6f6deWaOwS1cS
	e1SRv4J5gVYRCRs4mQlg0O+YcJQ9eBjjL7/QkCWeCkSQm26g0qZcPnsmdmgrKP7AvvN/8oVVcSz
	XbXULYIO7JhYCSJUtdImHMeugEzNVAT2QLsb1VOxal1pWG3YVU8fZrs7aS9c4/rKihRqgFkUnR/
	ypvDWehXS5J7eQWAolsrr7ZMw+bL+nb+M6DUHT9FwDfCyKunbovLmg0StoXgSc6m+LAOtmSrumJ
	Bj51V2p1+5e0o0CNvD5UdAfhhVxMblL4hv8EQDaXu1d85c+bL8CPrijzj2jk1KuIFD8I2eO6qIJ
	j17GeUmC9JYiiG8kNbbVqgJj64EuGBwaVgcsHsKLhdAj2k
X-Received: by 2002:a17:90b:3148:b0:3b4:9a2:9a45 with SMTP id 98e67ed59e1d1-3b41c92eb40mr42998912a91.45.1796191837038;
        Tue, 01 Dec 2026 22:10:37 -0800 (PST)
X-Received: by 2002:a17:90b:3148:b0:3b4:9a2:9a45 with SMTP id 98e67ed59e1d1-3b41c92eb40mr42998892a91.45.1796191836543;
        Tue, 01 Dec 2026 22:10:36 -0800 (PST)
Received: from [10.133.33.245] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm1603737a91.15.2026.12.01.22.10.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 22:10:36 -0800 (PST)
Message-ID: <25793eb0-8693-4357-9e27-e57d8560edaa@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 14:10:32 +0800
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
Subject: Re: [PATCH] cpufreq: rcpufreq_dt: implement software boost support
To: Poil Zero <poilandgginchi@gmail.com>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <CAGdLfDcMMwScX1wxirX_nyk2aR7NU1AqZ2XrG-5Xb_hcbc8EdA@mail.gmail.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <CAGdLfDcMMwScX1wxirX_nyk2aR7NU1AqZ2XrG-5Xb_hcbc8EdA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX5YV55BCAbc/P
 8ier+Slz7EIm80YDz97tF+Mo4SJB+IKYs/PG51sUmb9ucct6AKdiJeZsIWAQhDKMCEPT3jpvSQN
 ecWjBop5HzPvJuyquMLa0plZSxGcA3bU422DHEarT5HQYPODRXu3ftAI1F7We/nPYiFBGjTuE+S
 5hJnROepF0Ot0j5bnui208nw9cPr1zrOx83rVCIIdLwmGC+GJ4oE4ERmWqyekxWy3VQIc5cBIbB
 8W5O7ZS4znUZL/TPI8i/yoymtobJ304bY99v36DI5y02Q8NlQnvwyoj/yq/sOQ8UUI0Vje5fQsd
 qz/6gJEUVrrOsgVwxLtUZ7OMvppKen1SQWN/OSX0WL/hZV0QUGcA/KWOnaap3qIyZPZThpT2UMC
 zC6OOwY/dqftpGjPBgVIpNST/nqwaCc+7Yhm2bYLvKHFMyPd1d86308232COCAzGrMZ8cNsu4XH
 iAu48x3wY0RZIBPFaQA==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fb65d cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=nmFGIUET8FzaKE_AuNAA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX55grf/9HQEQd
 Ciny/e0O2PzI5LiVG1w9hzOkFXMwGl2RIqHDqaHoQqFIx7qG35yx3hhat3GS5EwZ3pSFLacr/Gh
 mot3bY14vvbCySdHkIXnT+0ZoNEwRRU=
X-Proofpoint-ORIG-GUID: fk0N3uIjKRJ1OdmO0MqJxgLg8vvkRTDB
X-Proofpoint-GUID: fk0N3uIjKRJ1OdmO0MqJxgLg8vvkRTDB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020024

On 12/2/2026 11:51 AM, Poil Zero wrote:
> rcpufreq_dt advertises boost support but its set_boost() callback returns
> success without updating the policy limits. As a result, enabling boost
> can leave boost frequencies outside the policy's usable range.
> 
> Use cpufreq_boost_set_sw() through a Rust Policy wrapper so the callback
> updates the frequency limits and QoS request. Start with driver-level
> boost disabled, as cpufreq-dt does.


The checkpatch.pl reports the following error:

ERROR: patch seems to be corrupt (line wrapped?)
#30: FILE: drivers/cpufreq/rcpufreq_dt.rs:62:
cpufreq::flags::IS_COOLING_DEV;

total: 1 errors, 0 warnings, 54 lines checked

Did you use git send-email or b4 send to send this patch?


> 
> Signed-off-by: Poil Zero <poilandgginchi@gmail.com>
> ---
>   drivers/cpufreq/rcpufreq_dt.rs |  8 +++++---
>   rust/kernel/cpufreq.rs         | 15 ++++++++++++++-
>   2 files changed, 19 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
> index 2b1f18b..e0e1814 100644
> --- a/drivers/cpufreq/rcpufreq_dt.rs
> +++ b/drivers/cpufreq/rcpufreq_dt.rs
> @@ -60,7 +60,9 @@ impl opp::ConfigOps for CPUFreqDTDriver {}
>   impl cpufreq::Driver for CPUFreqDTDriver {
>       const NAME: &'static CStr = c"cpufreq-dt";
>       const FLAGS: u16 = cpufreq::flags::NEED_INITIAL_FREQ_CHECK |
> cpufreq::flags::IS_COOLING_DEV;
> -    const BOOST_ENABLED: bool = true;
> +    // Keep the initial driver level boost state disabled and let the
> userspace enable it if
> +    // required, like the C driver does.
> +    const BOOST_ENABLED: bool = false;
> 
>       type PData = Arc<CPUFreqDTDevice>;
> 
> @@ -190,8 +192,8 @@ impl cpufreq::Driver for CPUFreqDTDriver {
>           policy.generic_get()
>       }
> 
> -    fn set_boost(_policy: &mut cpufreq::Policy, _state: i32) -> Result {
> -        Ok(())
> +    fn set_boost(policy: &mut cpufreq::Policy, state: i32) -> Result {
> +        policy.set_boost_sw(state)
>       }
> 
>       fn register_em(policy: &mut cpufreq::Policy) {
> diff --git a/rust/kernel/cpufreq.rs b/rust/kernel/cpufreq.rs
> index f316711..ad01387 100644
> --- a/rust/kernel/cpufreq.rs
> +++ b/rust/kernel/cpufreq.rs
> @@ -544,6 +544,16 @@ impl Policy {
>           Ok(unsafe { bindings::cpufreq_generic_get(u32::from(self.cpu())) })
>       }
> 
> +    /// Provides a wrapper to the generic software boost routine.
> +    ///
> +    /// This recomputes the policy's `cpuinfo` limits from its
> frequency table, taking the
> +    /// current driver and per-policy boost state into account.
> +    #[inline]
> +    pub fn set_boost_sw(&mut self, state: i32) -> Result {
> +        // SAFETY: By the type invariant, the pointer stored in
> `self` is valid.
> +        to_result(unsafe {
> bindings::cpufreq_boost_set_sw(self.as_mut_ref(), state) })
> +    }
> +
>       /// Provides a wrapper to the register with energy model using
> the OPP core.
>       #[cfg(CONFIG_PM_OPP)]
>       #[inline]
> @@ -741,7 +751,10 @@ pub trait Driver {
>       /// Driver's flags.
>       const FLAGS: u16;
> 
> -    /// Boost support.
> +    /// Initial state of the driver level boost support.
> +    ///
> +    /// This maps to `cpufreq_driver.boost_enabled`. Boost support
> itself is advertised to the
> +    /// core by implementing [`Driver::set_boost`].
>       const BOOST_ENABLED: bool;
> 
>       /// Policy specific data.


-- 
Thx and BRs,
Zhongqiu Han
