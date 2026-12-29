Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798532117;
	b=PgZ61hmTzFmx26QcmsDeQ/9zeHK3chodS5kbNnPabDcpRc6q7s1oukuQyR/SQZZl4ABy
	 3huhvCLRoJie8KzQYhs1eZkF/CkVLOsuTalpllda3dNjjaMjpminr1GE8zctKyvIeF2+B
	 Zmddb8p9fzf78MAdtrurPdkebSbfFJi55j144vLg3EDgZVhe9IYKrdHQecuwthzbIG0W3
	 C5ssrXvYdI97pHxJRgY2C5zIGc+mg1ZJC12UsVvJU1hljd/9G/u0lKqha6qRHtS1SP1/G
	 6yeDJSzINSJYfcn5TOLItDz2UGpZO2vob6QDirW4eQjb/2goQbkXrOjg2irhFviMHbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=jW9SI88pse3Gz2b8NC/IWPYljCkgvko/7bNs/9mUjzM=;
	b=y4Bml9cE8ueqFMkJ48eZgohDHuC2BvHEMWU/E/M3UTdQAZTMAwHFBXN9jlN/4+OF0flj
	 KEB0sV6XxdjGv3I5l+6xNmBmVWqiyhAWp+XeUeI3BRtAAnQQqdlmgXak99JT3aaCrvlSM
	 SC2DqHxzS0uLH0M2kLXIYilem9RzqL58bITZiqGrrDNUFevNdBjczP36Y3ZWidoR70i39
	 nfIkDdPqhaCOcdpgt1TExpiIw1tqV5wCewNY+HW+JRPCt9JApiEb6rTWn1mOmL95OgtQl
	 sJ86PuplxEwcMjZCCkkfMQRpv4nWMq2RjAZpiocwCes+FLyN4OXsU9GAl1VjU6SiNEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxccwHxO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B3C606A330
	for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 08:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B3C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxccwHxO
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7d2d1b4a83aso1386282137.3
        for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 00:15:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798532115; cv=none;
        d=google.com; s=arc-20260327;
        b=shAL5dS2jrnik9yKnEAZRKIwpZtDLSw0Eu5MQaRvFG/uRmk/nnbxYzijiUWdBzqhyq
         JxqWLLILXuq3s7YHORz7BaeqN2t13V7K5lgK+MuKhWyMtk5xR/UWjxDc42Bo5efNtnsc
         x9ilVZ57EeMf9VhEzJKDTCN5ctKHLF3tqRds0V2n0JOS9EM3rD5BW9b9pctnGw5ekPd0
         h20BB+Kqya3cjvZ/OaTWd3mfgH47j0czoKztk9isKz6ysaRY5JzBrCnjjiQxa+xxYfVh
         8P5nd3sz+Vll7Ng5KwNxchajgYW3doxCH+rySFshsa7tO29V1XS7YOM3gEwosoEEeFiq
         gqyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=jW9SI88pse3Gz2b8NC/IWPYljCkgvko/7bNs/9mUjzM=;
        fh=9jZo9vlijPtyBOh6ET9WQ2gGwnvru1Xk+PeIRDiv4Ec=;
        b=m25OeiY8mVvnzCkdvYgA2hK52vv9hHsay0G74rQf+yqNkPa07FOiFYxTMcPEgvIqhZ
         x0lsqHhf6TKoBhX9W2CJKe7C5l0OCX3kSRCDKTo6GZuuiILIc1EDiegAHItJlsmZ3STy
         3+IncmuakZK2GparwOfSy54CCUKPsUqHLxezAqZh2oICZ9ItAzE8JsBMhlHXP6W1/dV1
         masC01l6QECsC76axzEGyZGt0cApR1Z8jDl0he6mHUUUSlGAqUUgLqM2g/8xrhHuGusn
         HMBCN6byMMejwX386f9lzmX0JdXhDzboDD378A9vxPbMbH5XIPQxOJf0L4LEPUH/Q7HT
         t5DA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798532115; x=1799136915; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jW9SI88pse3Gz2b8NC/IWPYljCkgvko/7bNs/9mUjzM=;
        b=sxccwHxONP+FLykzuCURgjkLlxtdXh1T/nfdmri5AAKqYWLF3yvQD9JGVWkjf4PsEq
         OcTH2L/hLc7qut0JvAQtHE/qtCpigd4xIEl7FTUYMr5iP1E32LD+z+LXnZ0YD3XgZBTs
         Afcuo4aKTwaZeBvfBtQHGn8U0/3D2/AxmUOv/R6REyHeomDhEvRUsCfsDodGbuElqOJm
         +wCAgefWxgWvSPNw9u1QW08S3nW/8SFuFypClLtsKqMbhQEqKyAuKucqU5sGDxZ7Ro80
         80CSURJLlf8cTGCbNVS1ROnEI6uRwOJgfEJPq2A7ZB2Pk5jq4QdKtNjt14kIfUtTbXpf
         B5tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798532115; x=1799136915;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jW9SI88pse3Gz2b8NC/IWPYljCkgvko/7bNs/9mUjzM=;
        b=1ZCT+TM67V8C7z882fTwMRayfYxfi/c1glE9m/fSzyjFJleoJ+vszAraFmKO+p4BDT
         Vh/v7akm+C4qw3+KTygDiSiy53UwvwRa/sZm5hKOIlooS/aO0HegedGisxd89DhNT0HN
         35G7mn80FssNORhQuf9N8tvMdiy10e9MdQH+e86qgVn+4Bq8f2u3HyUWsqm3jUYn1jDm
         rqPDV3syn9Dc4JyDBKqAsjAFzVgrDi0Jp8u8Q13tgRFigtqLIf8/vi+F9HxK/h+e/flQ
         E16blrdfk2VZQ/EuqsolSoFj8ZW3fHfnr/BSK0sc+CMch/v0ZG36EhFs5lLkcwl2B55J
         jU2A==
X-Forwarded-Encrypted: i=1; AL+hErHy8HmUGDz8POt286JAX+9BJIRKHIjKLNhLLD32dAYF2GH84J5ZWXApUEna+5D0d9hN3dcHwaQQOsEAFZ17YQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEuHAhkfA9PTGFwX8QZs0pshikZu5cuKFP0y2dx205jtAN92bwL
	QeUrKIon3kQiRMRra/lNCE7n0lPFWXk1LgsfTH+UEGNR1bDwA72RdB6jeyKJroU+ALAFT+IMeLo
	eZTVoZjaN2QtFPW+3hw1TdxLiIdjw3yI=
X-Gm-Gg: AZFdTZc8CySFS/fetvxXhI9MBzuoP29WkiiN76ZHISgmvA2qKhFRkVlz0WlCeWi4Qln
	QnFc3KclyXeILaTyXwWn+KhkFH2tz6x/FNLBe+hYS5ZyUZ4DaDvQwSyzUWn3Gx6Vb/SpGny/sHq
	wIdc/HFDU2vCP9lyAR6nrpnd6U2QcSjveAzuzziy+97NrbZRg2YYQRDuLzDK+KVQDdQ6hI/CvP5
	Jc8PkkdY3q0+i+AApsHdl6C4zXQIO+qh1NAAJyQV7rGNz5c/wtQuJrUfPhGUXbIhhCqtgQA2e/t
	iLUajVvY7RHSBR164Fh7LHs4A9eX84j1uzyjB33YsYF1AHZ+49Q10AcS5suIPFWMWk3DQbpIeip
	slsvmbQOmrHve4uHUV56E1KsDSJR+xj0SIZvnMaifssh+TkLO8vhib/9aq4OtVfHk8jup6xMijU
	E2siel33PgpXTOInzxIiRWmdgmSstDV8gE4JqgYzZP7U3yvOeH9xiOewNsqQaf5AvxuQ2YYz6P/
	dky7Biipy4AMl4ien62NqFn8A==
X-Received: by 2002:a05:6102:148a:b0:7cc:118e:7bfe with SMTP id
 ada2fe7eead31-7ddc0010f49mr5698979137.19.1798532115558; Tue, 29 Dec 2026
 00:15:15 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 08:15:13 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 00:15:00 -0800
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 29 Dec 2026 00:14:59 -0800
In-Reply-To: <fc56cee6-63ab-498b-a586-5188bc856419@oss.qualcomm.com>
References: <20261221-perf-rcpufreq-static-supply-v2-1-7af1cc2ae89c@gmail.com> <fc56cee6-63ab-498b-a586-5188bc856419@oss.qualcomm.com>
From: Peder Bergan <peder.bergan@gmail.com>
Date: Tue, 29 Dec 2026 08:15:13 +0000
X-Gm-Features: Aa3M54pdO_rRuCAWZi_vrGm_5OsHUVGzWO3iuK_8hTmSdrFLxrtSHS08qNEraZk
Message-ID: <CAKHwh-GXNe3Az7OX-240VSw8Rk7nn7tfUCTK72nTL8cjpyhiLw@mail.gmail.com>
Subject: Re: [PATCH v2] cpufreq: rcpufreq_dt: Propagate supply allocation failures
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, linux-pm@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 23, 2026 at 10:25:03PM +0800, Zhongqiu Han wrote:
> Nit: maybe it would be better to split it into two lines.

Thanks for the review, Zhongqiu. If a v3 is needed for other reasons,
I'll put the CString conversion on its own line.

Cheers,
Peder
