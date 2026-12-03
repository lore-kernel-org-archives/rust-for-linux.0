Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292198;
	b=k96UKbCFGMpdH3e9+/f71uq74eK7dmxH90dSqYZKHO6UNbieybuOjFSoEZJB1MSCfzZs
	 g57sitoHGi36LEkJceDGPeA3Lu7dHSsRcreiw1jCcRyeq/lyCJd8eA0HDnL+8xsSB13Hb
	 cRJklZyP64FXkNzPbiATuC0Nipp/rFTCxuhK9pfYKJar1MvKkhOJVKY12Rdxy3K4TtOKl
	 MXmFuuvPiLii/McIQwuAM+FQ9RPXnVHSQ3I9sFtL/A9Nm2nuOsglgsHJOT2yBU6LIn2fT
	 lCAIr1oSYRHaJXVl8yUy8uz2UgRYNOFvczCur/w6T9gi1Fv1ac5nEfr+xP2HnR7OSpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vOBfj5zs30dlOjZXBfPJ1csCH7XBSLpkpaBG/2VJ8MU=;
	b=g9NzAKUWuPkZAE/WpokJJt4G83IMdupNxsvV07o5ddEMm/+nyuf3evAq5UIdxEL/XVlZ
	 LpsHt2Huior+z1e8V/aG4UD7L9+FZWSM59OPKCK5p+cDtqhEp1EA8fBT8rlVpIrbxdU1b
	 rfzb5K4bfs62DT5bx6EgH/ZF0Laa+7c3EFMWdSKP+O8zQWIEgEo+fgYUdqbKDWRxdK2j9
	 XXqWo5TCVEHkhg8IMf3Bw+fjKM5qGOjiMg+BRQwvlJcdjswupyA7dRy3C8Qy33zzddEi2
	 spJkrulzgsGi+BDpUtG3t7GPeiWWvQfShpeTp0nT+GP5RXEUXLKiFYb2xpLe2qItgQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lRMOAxqc;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F89D606A32C
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 10:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F89D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lRMOAxqc
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386c336eab8so975190eec.0
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 02:03:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796292197; x=1796896997; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vOBfj5zs30dlOjZXBfPJ1csCH7XBSLpkpaBG/2VJ8MU=;
        b=lRMOAxqcAgJiblVjvwX99UYc1ndKCsr5M2tLQwILDI9aYFE8xmZZUSpKHFLf4xYC0E
         fzxXJH1bvbxjlkmqt5DCZgZyw+bE71ClWKv/qcBoGp4RspK8BjSm7YM3KO5feqADsdoR
         FHGIuNaIx+t4+sX05tyPYc9fXGYT3qEBnPCzKpIS+JntYzN1rCeSOO55620ZwVU2fTe5
         StJWlU8a+NmeGtieCNArIZCA65Tac8ohqkzYAnjWBODnEhZxgMstvbDYneZ/1QMfUUDS
         yr9satXsojAwAxvYRIjEghG3jRHjAX6sYGMIDdGoLVFMvnF3Upf4K+wvuxn3V79ulFqE
         IvCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292197; x=1796896997;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vOBfj5zs30dlOjZXBfPJ1csCH7XBSLpkpaBG/2VJ8MU=;
        b=PQKNVwJFr00QJhqg9LBLa5vdiL8GgIoHySpOiSD4U4R6amkhn+boW9MwnjRuFdfdJO
         R2q8kQy5OcM20uiQUGfhBabtrNLo1oM9I54NYv4JP82GMjUu5omtOCvclnPUnSlgTMP8
         gvKXTcis2JH6AdrxA/WMtpkUuPAxPlnDmWCpK3guUFxaQeVvbpGYJ31FWZj3lj6eJsWl
         yUkPE5/1JE2EAYAi8ao5Ul7W+uGwWkkBB42vKjB3En2kUQswikjbz6HbKkMy/fKaAWSh
         9A5m1tsaItGCSsUw3ZFv+/qTmkaUPWZysErSNzwVarj3/iy1aB7DloWuqHp6uwdWui20
         9fyg==
X-Forwarded-Encrypted: i=1; AL+hErFw8okUEIL1j3s/HeahzWJn39jN8+C35VYgqRNM0DSIQlffqgqxM3NXjLVigWn2Om09uvCdmVaR+6mAmpScnA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8PdVUeP+Mfk7kwWuUlQXoOfC8O6cHbMFuW9djHvk0Zyo7Oqi7E
	BkRyJ1XoVLQbhGnlU06vjH3ka/TYArSASJsQwbrEmCGuzkqoTJ4/DMo7v4clDVE+zBQ=
X-Gm-Gg: AZFdTZfS2aVjHB6FvSrdWuujwYTO0/XUfWsO3PYStxzxKO5BIzJsUaGtwoW9raBVA+t
	fTymPdk+NPXZxmUrn91hZYeZhYL6oQL6W52C7dRxhFBRzJyZY0+8zwcDOV0HhcMQEEk1VcEysGY
	duuwYO+OvLWQhTSBYtie1rLvBPRXy/zEmYQIlf1MMentp5sxafCXkhlROeV9mzAFM0vqhKVSalw
	MdR1MjL1wog/Pwi1LBo0zsYBDklIqlHANOKYICSJPwD5+C+cnzMGHY2EYEXjAv0TKVOJdUAuE0o
	I3JpQ6RjNmIvqepKQie9PM0MYmeMPeL0GHZESRnlrECNx8x62CZ4W+igCosIpd+isaZ6WDwPCCl
	hq1rl492DsfkPGc3CBeq7NCvRD0fPrcyW5A57IqVbsR17/9QFpEJaMEKswaX7LeMD4iuDSjijd3
	rAv97ppawjlzx8vamRZYOkyppx37dOLScMGx7XQHtgwbAlvUpjyEHFQkSG5RQ/QPQCFrIDJQ/y/
	djmkVhaswsVNRtVUXKPX/8srrdMTeFdCA8iIlKhaP5sT6MGOpGpOZ3CT9uNE0qfjfRpPbc1suGX
	I2MQh4k+0KRkvO9MIbsipq5b3J76
X-Received: by 2002:a05:7301:6786:b0:386:c453:dfd8 with SMTP id 5a478bee46e88-38742d5d9dfmr2191785eec.14.1796292196371;
        Thu, 03 Dec 2026 02:03:16 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm125139524eec.15.2026.12.03.02.03.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:03:15 -0800 (PST)
Date: Thu, 3 Dec 2026 15:33:13 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Poil Zero <poilandgginchi@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>, linux-pm@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v3] cpufreq: rcpufreq_dt: implement software boost support
Message-ID: <axE-YUgf7OLg3lzp@vireshk-B250M-D3H>
References: <20261203032351.1043233-1-poilandgginchi@gmail.com>
 <c407d265-45cc-4149-9dfd-013aee3f3900@oss.qualcomm.com>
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
In-Reply-To: <c407d265-45cc-4149-9dfd-013aee3f3900@oss.qualcomm.com>

On 03-12-26, 12:33, Zhongqiu Han wrote:
> On 12/3/2026 11:23 AM, Poil Zero wrote:
> > rcpufreq_dt advertises boost support but its set_boost() callback returns
> > success without updating the policy limits. As a result, enabling boost
> > can leave boost frequencies outside the policy's usable range.
> > 
> > Use cpufreq_boost_set_sw() through a Rust Policy wrapper so the callback
> > updates the frequency limits and QoS request. Start with driver-level
> > boost disabled, as cpufreq-dt does.
> > 
> > Signed-off-by: Poil Zero <poilandgginchi@gmail.com>
> 
> The change looks correct to me, and I tested it on QEMU:
> 
> Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Applied. Thanks.

-- 
viresh
