Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110824;
	b=t1Ppsfk3NgE0yVC0/ubpvAjpOjbCKYIA/XULmmSj+KfuBHFvcsfH2xWGLnuHL1+6HSEb
	 Z59n4aAZyPs01tO+HyTUQe3qsXQZMMuBZgDRlVOByT9deL+cysVdL8EKXjpFiOsCy70ji
	 5kygJSNhtiMEYIidNhpImNzh5jFnKhS3upcE+EmRovTDPNgKQ+XTOz87vaB/En3K2lDe6
	 f+ldEIaVctttkDs+3DFVIV1QrGkGr4bzkrvBCMV+tdjROkLWr5YfbbiWQTn/YwdFXL/Oa
	 RH/05ga+i9EajVw2O9m4CZoAn6DTUrx1ZQzT0EjAbZLdvRVjAHPyD6RyWsakgJr5+vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XWzjhN9Cv+Ol+qeflFMh5/G7q2Fw6MEpAAbh2GX9K/I=;
	b=kv7Vx8y53YpcQEetFguu8TsvHOq+3K5YbNAoROlDEd8uKTn4E2n6vRI58WtdB6Di16YV
	 8lvj12NYidlvjU56H1+QvGd1WmSQBGm2WemycEu9BOsQfNU9cNpGajgA41rmKEt3+9O1g
	 dJ0C9/feRC0SkjZwmuf7COopyM0eiyZlbGu9R3ZMXkau/vELExzfW7NlmUO7DU7fD7yWK
	 zdaD/9kqilhhoVCwV1igVgnnfPSIo3u70Y2l71WJpgOf4H5wJWU/99KFYjQdYW/0mTfNA
	 ySWSRvFC8x1xwQnvvxMt+VL4bRVIR7nwCE32ITqptFecCuQw364IBWbzLAITIdz1Q3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qH05quIz;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBAF4606A325
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 07:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBAF4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qH05quIz
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38699cf08dfso15761089eec.1
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 23:40:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796110823; x=1796715623; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XWzjhN9Cv+Ol+qeflFMh5/G7q2Fw6MEpAAbh2GX9K/I=;
        b=qH05quIzDS6WRvRGPI2xq79wCazpfIu47f3b0fshPX1uxINCFUUoW1qMjxAALhL8yI
         TVp1ArcNfOZhTTsxuQ75EwCIQmfLaRIHC2O0USIZ2voOWaNkuydb6J2z3TIMYOD6rku9
         /uvWba27q5zbNHhsCdHV7N9eYW/284W7Tz5cXA0IPYRf9ckpru2feKAeiqHfg5CBNqp+
         Xkc9FxjyLoSggZQK5gPx6N5Xo/8Z6HLWQwJ4AzTw19Te0r/SYs+xADqZ82a5lq5tRyl8
         ENeDG8a92CutCJn6OAHjLrJeAjSlVOwfFWq88/PFhNAuL8WnyFPYesy2lhQaE84V9kCx
         T2Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110823; x=1796715623;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XWzjhN9Cv+Ol+qeflFMh5/G7q2Fw6MEpAAbh2GX9K/I=;
        b=v1wYjzbgXTzd5HFd1gSFtqkY//YCDthFA18k/oGipvKSnGqJThfSr/fw2na74ExIQ6
         bPgdWfMl7qOgVVXkewlMswTtpCoWzOD2YIi5nOdTmKKj6fx71P2RjDHYAns0f+X8p1le
         cTINiCBdA9GgbIBPrIp5+PHfsRqtCceri2kKVW+lh4XJm/a0AMr55PoKgYiZ/3Lsmlpv
         p2+wA5ruy+uIUjtMOzscjyxm63E+DbKubrFsYlLZOrXsjdOjd9beE+DEk8uZHXAeRIl6
         QloF0XJcF3tExz0jfisz4isw2pDKZAASjvfVHT5dYfMHA6/+MNrvky1i3QUB+iGoOCp6
         sfdQ==
X-Forwarded-Encrypted: i=1; AL+hErElcmXisEuzAyQnCZOmQmGHnYgTqamwbB91YFFykzCAqQuvLOQs6GjAzLylfTtFYEIcAROsHxuianyS8X2/Vg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Wm1St8pF2z+BumeuQHftRTiEU5xsU2TX6UV3gTGgKZqOGrCsk
	pwNnFizAnzFrydGomVTQ7UqxizaefpmzznuuqaX/Z/kuQVLX3/I2Sth7DoXXRmEjFgc=
X-Gm-Gg: AZFdTZf03Uj/vJnP4VFEPAAfMAZpswdJrXilda/83TYqVehIzV94DEioSsj9VBJ/x+K
	YI/fw953bYHQT2uxol8fwsxCxb0VwZZ4ixwQmJNtrTYBiM06tii2KomwCmyae0bvtFndN4S2eX7
	5IfAatmB4ZpWXd9od26tXHa2lzXwz5jCxWQbbunmsN/Wnh+RVV17+H+vDSQ8VR3bc65drU8/+Wl
	YUeAj1kYKGJRNS4Gli5ghm3LijDIs2havm1sSz/UG0FH15nm8DMjBgK45TnNd0V9J/DiCQZo+S/
	SMfGCdqaLis8V/NsjOjj+wQvuMCrnLowgz85C1+VXa3LVmHhNy55IgM21vPHdDarpictRZ2B3bC
	3LVD5Ha6WnNw7e4oGOBs0BcboZHx4zSRn2dW8/TdUqd1BW3qIRbJEwj6cHKoAchpNoWByc1EiAR
	9K3XyXAPa7hv2ZspEAJNNxV+TJn7F9MDhC6ZGWfi02Jga82unYdV0KkAN4rFE3O5PK/MzD2lt40
	gMt7JK7IFs/mMSM5IlFFkhNyY1o9Zwq/RzhQwLUxzhOzpfa46Q6E6pOntz5FZ197z/tjCsRwv7B
	2ZjCBsSfKMY17Ef+Lzpx0Hg0cGPg
X-Received: by 2002:a05:7301:909:b0:386:a3fe:44f3 with SMTP id 5a478bee46e88-386a3fe48d9mr31800728eec.4.1796110822591;
        Mon, 30 Nov 2026 23:40:22 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm111878300eec.6.2026.11.30.23.40.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:40:21 -0800 (PST)
Date: Tue, 1 Dec 2026 13:10:19 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Bilal Hashim <AeeSec@126.com>, "Rafael J. Wysocki" <rafael@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
	linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] rust: cpufreq: mark Policy::data() as unsafe
Message-ID: <aw5545xCAe1duCue@vireshk-B250M-D3H>
References: <179601931477.53916.8421457569118687551@126.com>
 <be8af4cd-3617-40ad-beb9-1e9fa538fdc4@oss.qualcomm.com>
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
In-Reply-To: <be8af4cd-3617-40ad-beb9-1e9fa538fdc4@oss.qualcomm.com>

On 01-12-26, 13:45, Zhongqiu Han wrote:
> On 11/30/2026 2:15 PM, Bilal Hashim wrote:
> > Policy::data<T: ForeignOwnable>(&mut self) is currently a safe public
> > method that casts the untyped C pointer `policy->driver_data` via
> > `T::borrow(...)` for any caller-chosen type `T`.
> > 
> > Because `Policy` is not parameterized by `Driver::PData` and performs no
> > runtime type verification, any safe Rust caller with `&mut Policy` can
> > invoke `policy.data::<WrongType>()` and reinterpret `driver_data` as an
> > arbitrary `ForeignOwnable` type, causing type confusion and undefined
> > behavior in safe Rust.
> > 
> > Mark Policy::data() as `unsafe`, document the safety precondition that
> > `T` must match the exact `ForeignOwnable` type previously stored in the
> > policy's `driver_data`, and update the in-tree caller in
> > drivers/cpufreq/rcpufreq_dt.rs.
> > 
> > Fixes: 6ebdd7c93177 ("rust: cpufreq: Extend abstractions for policy and driver ops")
> > Signed-off-by: Bilal Hashim <AeeSec@126.com>
> 
> Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Applied. Thanks.

-- 
viresh
