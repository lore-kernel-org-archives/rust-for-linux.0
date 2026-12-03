Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292578;
	b=NdxYJrmtgPBDDGU3TzOf9gZL/eiNq09LJrIqW088WwzY5SGDygWs1HiVhNUlE78CEnfG
	 wml2/HDChvlqdkZxihzwk37D+ExFrEQgHlCJWI9Cw0HjiPR9LWKxUTaUmDVfbDG7HaUuI
	 dMeeqQ7L3TT059UdeVTMJwnISX1SqnmUMtJe4s5+H9ExVnElaxo7Ps94/cs4fWDGumul/
	 m8C970FrTYXoCpCxD3sXk5S6zKizK4bdOmU//JGvmBaYauPUA14FsplGAwn1+gYf7nb+8
	 1++JIgsBqSdBsgmnWB+4sAVxrCLs3x0De9TGHFRpnqrxYqDl7tOOzpyCPTrU18ZjDIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=EilmpMwLLkmrSR+jUhhPTjdKc7e23si1dAfhW50OLrk=;
	b=FasdSYeDgewJAX+OVW5n3R/HRYdrug8SVpZ/Aer5DwnMpz85sWmi/MY4lpilFP5cxSCn
	 LNsyy06wvkSNzSPDAZdnukob0ztOuFcINNYcGoADCVzBOTOI+gOp/DBh7d5FGadzsE/NU
	 fhLSNBHStknCX6qfPoB+pPQ5CdvYMi7paO+P9KXIPjH/xyW7y7GSgN7neBvGS5tkytgfZ
	 v7jDUPhQLs5JV9jAQauFBW1IectRgrSCyPdpX0w4h+6SGmw4amjCNp8EMj6Nik5nJY9c/
	 qqwlxof1zJXEvPlqjWrnryAfQN8DVZHQZMUaGT55gnLZ3NXqKIFRo9b358uJCGMr7dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=e4yezX1X;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39056606A32D
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 10:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39056606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=e4yezX1X
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso6172507c88.0
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 02:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796292577; x=1796897377; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EilmpMwLLkmrSR+jUhhPTjdKc7e23si1dAfhW50OLrk=;
        b=e4yezX1XJ10Z7N59sXnxPcb8lG1p6O/JM7a9eBFDK+yA5EexCVy8W7rPYD4uihW2xv
         q7KpM0MoX60deFv7uSIV8TuA8qeREIbwdWMb7YjNoksvwVQa6h2wj/a6qTtKYqdnWSKO
         q3wFizI4WGHfEn4gQyjZmMfzdStv30YBm9hpwIi9ah6tZRtx6OdeOy+nSLEV4cfUMVEt
         VXmxtz0VwxWxO4jGmGvSkwrCPde0xXbE4rCTsQ36D2gmzZnMCIeOKwxUScdy7z4sjngM
         7ZP8WRmykHtvN5jEFBENiEqC9VDNG7DkAF/VpmnCN7B8KQtxM9Sq0OasrNzdDubY376B
         IaQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292577; x=1796897377;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EilmpMwLLkmrSR+jUhhPTjdKc7e23si1dAfhW50OLrk=;
        b=VNUo901S+t/CEyJBnE2drzlHgCCBQIXGAS+rW8/iKiWLKXBDSVVXumPzhv5cM36rCz
         bOQoWnpd1CIU0Jsa2HYPgMTIqxDdaKKGUCKS5UwZ6KVKCDpdexp7czVKcK8A9xmb3WHD
         iQz9ROqYktgClsMazjOzsm6bpYDI2AEH1YF2WocG8TJd1PXY48s++5yZvDxYY6tBQQut
         NZoIWxHHJnhKbIDAzQ/oyhulnEZxpIUsLDEgoDesjwY2hi4tSkEuGFtNyvdjfvJz0DOZ
         7M/HSHcgG2I2HK8PR4eacQsPvtHp/YcOdCadn/opTHy0lWwuaHP8Ubu1RZ1C9PQdUkWM
         ojZg==
X-Forwarded-Encrypted: i=1; AL+hErF1mYJDW8qB2zeawMxuQJm2lUCiZz6fVk+yAsG+DnopBKTbs5Pa0z8aiq6xlYA0Fdnr+bLAH4Y0iBoVrGE+uw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8smTh2xbeHRHTb3I7LRVb4kLqsbkjnldBbyQPnBDBolL6iVp78
	nIGhbo4Bosjqrqh9KTisMFpQkjeENvl7abIb9cxMPJCGbbK6aB+3EO8m0Ptsq8os9hA=
X-Gm-Gg: AZFdTZcFatqFZ4T5Qi0bM0N2OAXI6hBfHShAOTQNj2VH5ygW2Mbn1ShG91WwgCzR230
	BVmj7f7SkLr5gn4C6CG9FVFQOtuBok4VpyacM0Vq3s/nFRpWj+0BVOR+NIxGa+R7AWEuCE34Obk
	qamZBNkFPyst+C4kT/MtfbNdSU/b9gnO9q1QNVmkEtQK3OpHq+FiFxGo9ky0xIxyMwfdcrNIX04
	KChD6G0cKX2Ytw8aP7pa1Y9UiNxPnRlZH3pqWMVnzh1J2vXGCweGrvCJMpnMWpJ025iA+fqo+BU
	j+mqggorNetapUy/pP+hIiHNYCHjpjhC+antanIsSrgOIWpU3AWmpVsN+0UKgttAI4+/+YDC8wL
	KjUK9iCYdMClbiSjGcRfZLNdDU2V8V73L0a2iBumIiaGN8Dh8iZ1b3EvCsE2TrnIz/w0ygjwyEK
	GYW0l+7XLn/yx38D7k1ahtvOfD8tAzVphIw5RQfYWLFA24bCrkHj2BvU+xORjzKsj8ibPPkqtDp
	HI7J8xa+PCAMgRAEogh6ooRW711/h9LSsNrGNEwmEa8i4ZHnbImOrjp9pJ0528Ad0lfXpWXNw0e
	V0dx4GfTbdL+nru3vczivLN330pkLNbUJhWjpLqjafz7crYo8A==
X-Received: by 2002:a05:7022:e0b:b0:1a3:8d5f:6f93 with SMTP id a92af1059eb24-1b556882ac7mr61938868c88.17.1796292576713;
        Thu, 03 Dec 2026 02:09:36 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm100618681c88.12.2026.12.03.02.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:09:35 -0800 (PST)
Date: Thu, 3 Dec 2026 15:39:33 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Bilal Hashim <AeeSec@126.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Miguel Ojeda <ojeda@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
	linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rust: opp: clone cpumask before adding OF table in
 from_of_cpumask()
Message-ID: <axE_3fYK40Xsi643@vireshk-B250M-D3H>
References: <179604464473.13032.3572169864639839233@126.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179604464473.13032.3572169864639839233@126.com>

On 30-11-26, 21:17, Bilal Hashim wrote:
> In Table::from_of_cpumask(), CpumaskVar::try_clone(cpumask) is currently
> called after bindings::dev_pm_opp_of_cpumask_add_table() succeeds. If
> the cpumask allocation fails, Table is dropped before table.cpus is set,
> so Drop does not call dev_pm_opp_of_cpumask_remove_table() and the
> C-side cpumask OPP table is leaked.
> 
> Clone the cpumask before calling dev_pm_opp_of_cpumask_add_table() so
> that an allocation failure returns cleanly without leaking the OPP
> table.
> 
> Fixes: d52c7e868fbc ("rust: opp: Add abstractions for the OPP table")
> Signed-off-by: Bilal Hashim <AeeSec@126.com>
> ---
> Changes in v2:
> - Drop the unreachable Self::from_dev() error rollback hunks in
>   Table::from_of() and Table::from_of_cpumask() and keep only the
>   CpumaskVar::try_clone() move (thanks to Zhongqiu Han).
> - Update commit message and add Fixes: tag.
> ---
>  rust/kernel/opp.rs | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)

Applied. Thanks.

-- 
viresh
