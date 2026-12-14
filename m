Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228331;
	b=P/JbMZsG//hLI0liR2U9ikZx5AFh2nUSopTtWXNjsR2LKYZ7AAOGsDpTDNPyo7EUA6Hd
	 VuDVpjIzhEjVWJUzthBHipQoynfLWrUwP1N3Ap8R/OmaBPp1WTGaeVup495uW9YXoqICE
	 KKK6jTiluyz44KONrCISEjhxRHi5CaHSyml0A0ZOKHFVpJODaRHoLC3BweUKeKkYsfrOi
	 1Enm97McNq+DLQpT4+gwqv9qTlN8iTH2TNu2bTIj1tJgRWhaLpa7KxDtOYXYnWrthu70r
	 3bLggjalD/4y8h5L8jMBifnlujgrY+ogBOt8LA1beWfJ4sW0EEm4209vcP8cQ8L4u1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xJeKlNDT1yhI8yFJH278NFq+P2vYxcENy2HIB5PVFYc=;
	b=fYajbURHPSDiklzdjgf7vMMr/LASR0xNgVykCdgupzW2mjxCc0cdkPgXaS2PoIQx08qq
	 40Eq9i/VVX1pZEDRTrHyYE0KVL6RTaQ3xEc+IU6Pijw0Bz+Ekh925SPX5K5owpoQHYFPR
	 0e6kKCRGUIdNboBp2oZFFFH8t2IVB2AroZ6Iw0SK+TLFP95rUIgTw/QSG7qOagbig4bME
	 PKNEtCSfNf/5RHOorFbe9lblEyvS6EEiTKb5LYVm1aWNlAKB3VdTMBhXyyQAawUgEY7N7
	 aOnAi+C+FHb1a4nxK1vrgWo0vx3iY05cYKPhCE9fz8mqabWYWGdjVwqDuLnahwcxhbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t+UPCucz;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB11606A31D
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 06:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t+UPCucz
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f07a960666so26276555ad.1
        for <rust-for-linux@vger.kernel.org>; Sun, 13 Dec 2026 22:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797228330; x=1797833130; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xJeKlNDT1yhI8yFJH278NFq+P2vYxcENy2HIB5PVFYc=;
        b=t+UPCuczZizRd6fZB2lgY8S3PZIdhRCwd29xihXmhSdp4quEoXu1AyAseRz9BP/aJu
         Mn4C5yuLXi+O8Itf37FzD2dFTvUv5om+fWFj048sPF2QVF3xaTCCeyGYi2++4IwXOyZH
         yjWMIWtsIbpEH5ilnSANQ44g+NWVsurTxCPQesLV8n2NmPRzkEjjLYMdu6URwTiN1k/l
         lkzFTohXzGIldudIDhhyrUzXnzRWKCrONZbN8EizApKl+xm0O0dEWs65GVZd1r/xMFO6
         QVvt5y/CWQkOf+H0SJ2vw6QLIYsplpxBTm61iG6TrlNbZk/6BUxs2pyNaMZnJW1fUcXq
         fmrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228330; x=1797833130;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xJeKlNDT1yhI8yFJH278NFq+P2vYxcENy2HIB5PVFYc=;
        b=j+msX4m+vRd3eqhMRdB4VGoKOwUqOspiIc/ToLm9mbXXb7Qk7t0iwXONDSypbOj4+5
         QmS7G7CUAj0O23P24rk2VrK0vfEhb/W1L9TTjaVxeHVbLLUcP9YJMZDGT3N8aeBJtgmG
         27GF5/gK3WrVzM3/oV2HL3qyOioQLsM0RZcZQm2U0GzuRQI4zLsAIf7I7flBha25ueML
         WUkYc+3YZ/4aHx9Y9yGNP6Q7OSECWWGkua8v05gnwYEKKytCjltBOvJXhPH84l7u84oy
         j7uF46Lkv3Ftm0Nr/UyDTTrPUYhhDHqpjJv3uTEhHBUPh7ATbo+9Xjkg/WoC3x594CGT
         uVsg==
X-Forwarded-Encrypted: i=1; AL+hErHTBMnEbHIjNRqWuMu8dfdy8AEV7ZTN4KY3t1mH2lpjJ3yjXK/YK5zXbB/GQlMPHbjm77ftmgRFVrka5XgJhA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHf0IdBfow58I52i/ojRQAwz0YEiSyYNd8rv0T/OyXgWwxtOzo1
	bI55dtL4w02YmY0JCOElq398mQRr9vySZTDFZHjh4UX4exUnA8wjp5XIdFtrKNRLIt8=
X-Gm-Gg: AZFdTZdOwpOyqSQc8sii+jT8v2VoBiTVbV3CX5MFEtYK2p2bVY/t+6lb0vxIoJfn3sl
	gJ7hO/cmB1Uza7QkHQPS/tHNrOaMNq6ifL7HLi4DEiXrOiV/f4lvNFZzGyFxICa/hzdkncAVUJ6
	P2FkVrHJpIYpHXc/t3YyU7sZLKJcqoqzfnWz76WAyNYM2xLk/sYcU3SXRiB1CF12D0KoWFRkYf/
	yNd0lota8o5ZJU5T5nTGZyMjuv4LyEw8oGXETZcGMAxT7hjiVeb+Tv3+ulMmTQ/0eLhfmwg6g8U
	7gybJlzFOcYX3kMZA0sB1gDCErMAFemJ1nKqC4j/PznfV717aG2WoUQhSqTcSuVVEuNv4nTlgP8
	wSz+SKLAtMtYCLg8UpXSYdmfLIvhqBAZJy5Bf3KVOUo4dtbqkEiGB0KTjqfFj6Q1+b5ZrJfWxRh
	OVOhKvXl6t2kIGA+BeMaEWvPlIkDCadcZcI2WO+W4qKko4Mdou2rdpPws2dRgznX8VSF836aEZE
	uzQYIaAGaaK28OcZ9VHNYvDCmef3Li2V6KHgs4o656pVVxuxFaFksHhErPbNNOupDvznmFetiUP
	UGvsjT6cQJTSkz1qdbkl9muBIXCHoA==
X-Received: by 2002:a17:903:4b28:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f4a92d8b75mr38146035ad.46.1797228330156;
        Sun, 13 Dec 2026 22:05:30 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b3b4csm31643115ad.34.2026.12.13.22.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:05:29 -0800 (PST)
Date: Mon, 14 Dec 2026 11:35:26 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Priya Bala Govindasamy <pgovind2@uci.edu>
Cc: rafael@kernel.org, ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net,
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
	aliceryhl@google.com, tmgross@umich.edu, dakr@kernel.org,
	daniel.almeida@collabora.com, tamird@kernel.org,
	acourbot@nvidia.com, work@onurozkan.dev, nm@ti.com,
	sboyd@kernel.org, zhongqiu.han@oss.qualcomm.com,
	linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
	ardalan@uci.edu, zhiyunq@cs.ucr.edu, dzueck@uci.edu
Subject: Re: [PATCH v4 0/2] rust: cpufreq: Add `Send` and `Sync` bounds for
 `Driver::PData`
Message-ID: <ax-HJhcZGU7WFZnG@vireshk-B250M-D3H>
References: <20261214040216.288458-1-pgovind2@uci.edu>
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
In-Reply-To: <20261214040216.288458-1-pgovind2@uci.edu>

On 14-12-26, 04:02, Priya Bala Govindasamy wrote:
> Dear Linux kernel maintainers,
> 
> We are developing a tool called FerroLens to detect potential unsound
> behavior in Rust code in the Linux kernel. The tool internally uses an
> LLM to detect bugs. We then perform manual analysis to verify these
> reports. FerroLens reported the following bug in rust/kernel/cpufreq.rs:
> 
> `Driver::PData` can be moved between threads and shared across them, but
> it is not required to be `Send` or `Sync`. This is a soundness issue and
> no known failure is currently triggered by any in-tree users.
> 
> Patch 2 adds `Send` and `Sync` bounds to `Driver::PData`.
> Patch 1 first removes an unused `CpumaskVar` field from the `PData` used
> in rcpufreq_dt, so the driver still builds once the bounds are added.

Applied. Thanks.

-- 
viresh
