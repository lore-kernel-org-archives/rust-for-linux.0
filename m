Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230105;
	b=VPNieezt2DEtcIlsVwZsQmf24zQ38qxPqr92mhn05eooeCrgOETjdiqtDU5sBDdsoUTz
	 wiItsFJDKjKRG0ryrkLIo273lhw73FH5h/tfOLUrnE+1ezsHWuF/VZrGm7MV5iJgAKwAV
	 ajfDrWAtbNQ7CpRlAL71p9RxYsANvD2CJdTfATtWRFHcIU7gF7AbfTv3yg81j618jK/ls
	 ZxHtmJazuCytcClkssYpH+kedf7THtbn4jPa6YrdEBUhi3/4+FSqXmjlp/Rls4fj1IgUZ
	 nKo5VK66MyQBmfED/wUKOVx7ftTHO1LawjDgZI3+T5S/jGZTB4eHBq6L+pYXJGCdwkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=B86mbH3+wXreL7Sfaa0xqlGOiDTJUTpQ/PJVtQzZ6JM=;
	b=VtUs3xkcwh9gWdx4u0dD7F2fTlMneuPHOuhYt1Je31MaucOS6/Cc/E58gq+dYabGnjp/
	 INT26UtSGG0qZEUcpR9OlMOdNAEz7Es5Hyh/xRs8I42Kopm3NyPdouulmWJKhDFAvBPkR
	 bVM1wSUx4XG6PWVDH36ObdFxGp5uN6LwzXj+hoCb5tsshq+6Nmfnh1HsucqXQ4EkGKnYZ
	 QOHMCBpwVx7Nk/U6fFx5aKoZWXZ0WqMbPq8QVf/edIPRg0X2jRmrJu/5AdZ0teriVxrRg
	 1wLX0QOWNPAVa+RTbx3oAWtgsqh9sWgooPAwHuqvmCqu9506vuZSwT7y3qV3tirF5vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8DG2AwM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9FE606A325
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 16:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB9FE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8DG2AwM
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3766adf2fso7511e87.3
        for <rust-for-linux@vger.kernel.org>; Wed, 02 Dec 2026 08:48:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230103; cv=none;
        d=google.com; s=arc-20260327;
        b=KWlABjua3xigdPp5RMTbz8TqvdPwxEc76EkBdSLhYLRnBaPjDNlwKGZE42CVsBkQVA
         jkQuMv52H6I9NUc19CokdDOe2IAag/jdv8dk2SFTOG+XaqqUhCb2Kbj+YOZD92oi/D5B
         gh6sY/0rYuIqIiwZaXwp1cYhmmFnXr57eDldLsq6iGfA2kxDG6pImzEmLs6rClo6bg4b
         +CjzoeX9RLDFiuPSyyHcpnpTHMLxOG53GM+bxJHGmwuLbZiQV8B7CQb3C7zUDpPyzCFs
         oMbJ5YrCaPiclKsqMrMKi5/g6SBNaEzM6ks/Rq3zbKWIC7Ob7PhnWJRw1Nu6wqh6JK4/
         GqKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B86mbH3+wXreL7Sfaa0xqlGOiDTJUTpQ/PJVtQzZ6JM=;
        fh=jIt/KtxVftpEfyeAEr6IdNgcoImEoaLQw7qalGSnRZE=;
        b=lHEXGMeqmPvza+aLM027lxudpXHoeatVMllXNxEHMYFylOHISIMiFdY/JN08Ocok2B
         L/S0p/5N4r0G7r7XPj7mT7aDZ/qs3nLx2YIPsGqu4Ci2eUeERR0sXJ1QOu9KthtdXBGZ
         ZQL9PHEAyOqYSrGhwB848dACykNHyeP6VHRPcuGjQNbtme1ltKV/uChIVD48fX5wmi4Z
         APT0b89LzT4GHKQjlYX2IsHN9SrltqOwQffkfXXXPaAy1ytMpGBlWGXdZSz51bu1gUBB
         lVweHB7RA1s2unaPoizdqhHmMiiG8UeM63GnwKujrvy+kGAjHIXOlaIGoazVR7tvFbUy
         3ZCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796230103; x=1796834903; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B86mbH3+wXreL7Sfaa0xqlGOiDTJUTpQ/PJVtQzZ6JM=;
        b=a8DG2AwMiQ79gFqc81vHbpeyoqlX7DyvNrJV5iJKQLa3UTvBs1dX8mDlxqa6an4WYR
         Ty7NHWMwfaCDWEVsIJAYMWyV9fge0fn7gNC9TGuh4UxiwYEC42Il9BYJBxKnr+Bwlp0I
         qq1qE9FTjTt49VsoNh/w4ayv7RxPapgq5IV9aHlHhuFi2XCHWTGVpzY1VTZgO3LkWRzb
         ooDuR7wadRM1QaJGku6ACn0SC9pdclGHqIxvy0xsoe0OudrMvJSrx7HEG2nEMKDIzaZx
         wd3G9vJkJiYYP9WTkq7vuvrMjRcF7MLGNTIkCVO3K4gM5rND0u0eGdxx8yDFCWol0yto
         ZTaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230103; x=1796834903;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B86mbH3+wXreL7Sfaa0xqlGOiDTJUTpQ/PJVtQzZ6JM=;
        b=I+7mKUO0abl4WfmCVsxcJHKl+o3g20nXtdqAtJQmAhpyVMZzwQYsE0psJjCoBsobqJ
         KzclsjwwZfr8F0K0xO5tohJglpjZoK7G9kqfdgLBjWkM6Hte/IhJWoaxJd4hy7I9wi3p
         OKsOXVerBnjzfrSzUcpLQq/i+cGphHHuo6SYx3PrBvyEfUQSUERRwxORO1HqePO70GQl
         eUG/tNIHH1y9BwZtONvH1ttBXenrt5eABiOeLjOqm8RnJ4486cehFLDSxG3VMH086exK
         BWZfRxWx1uBIbkjhBHT7rdrG8AtHfMYHvB7hCaZ4qJI88j/6v4x3V1WcRWnsLmIeiad7
         LAeg==
X-Forwarded-Encrypted: i=1; AL+hErHuOjp4ms3C7MeYniWajoXggRF8byXcfrt7b0G4OAu8DyRuNTPhYeKMHaoqt0t2zHW30WPhN/xqY21LrDhD/A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Wplhhb/iRMQfzeyk8XzBB9fPdQmJTm70PwOQqh/rYNAoPQUm3
	h9BWlrZuWk1mIEyT3OQ0a3kZ8GXwiaLQFhuOLniIMbiUQwW4o3QJlu1I4FVzWk47fxLbLLEe2P7
	IP7eYmiIRqvVJe4yjJspTH/1zhwu/WFU=
X-Gm-Gg: AZFdTZcc5GkKojMQm8z3d7i+zaKdHZnGoSGsq2gyvYos/R7rz70aA0prt4kJdtvkjMH
	HNiES8+ByAAKXGcYbShtX+hwuyX6pw+h5VosyycY4l4JB7q+0Ibp6rbrxuYWCvnVelXzwN0aVn3
	fAV+/5MJuWnogZXrzgb4NK+vZgmsUqlDx7LeI98PGtW7B6EPXYpVuVDT1jeLdQOrle6Nbagg+OF
	ZUBp39ba4J2iRj5SttozfazKkGefjdSHM/hiVyyRGMEVMpUR2pBu4M5Oj7xLiVQQvADKSiRD29e
	mJRTgW087Cu9b+Y5+IRWWxnDGbFepVGSbVkMiyoraSANaCQ5UIUMiz6bLYXMcWPKjPdiuxsPr1s
	uI7FBNvXbLKfrmCesVly3dKWdo+VcO8JS+PfXKuL5nm9f5pJ65IicsaBjZ19W1e77VAPyywXw4l
	FyY9ICAo5Qbt0sNkRzxwyJ3F6hs2u6vRGpmC0Pu9WmPapjDvcbXeGIvf87kM8ps63f5j0f0aCO3
	VvoaCI0yuwXeGB61Zb7kY6QcUqjs0OgnTcbAeDzT1w5T/1y6nX7UCzrdFMgU68TizkEiPo4BA==
X-Received: by 2002:a05:6512:4382:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c1bc75212cmr12471528e87.2.1796230102762; Wed, 02 Dec 2026
 08:48:22 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202163721.2587240-1-japo@linux.ibm.com>
In-Reply-To: <20261202163721.2587240-1-japo@linux.ibm.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 2 Dec 2026 17:48:08 +0100
X-Gm-Features: Aa3M54psWc8DxPNLoo-diKsGMwx5fBdpAQbcqZJGH6RKfZLyxONXsoDEqU_2hg8
Message-ID: <CANiq72mbU5Tkb9BW4W2UNa-aJR+W6R6w2Gj5vbsq_2it0JyVWQ@mail.gmail.com>
Subject: Re: [PATCH v1 1/1] s390/rust: Use -Cforce-frame-pointers instead of -Ctarget-feature=+backchain
To: Jan Polensky <japo@linux.ibm.com>
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, Miguel Ojeda <ojeda@kernel.org>, linux-s390@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:37=E2=80=AFPM Jan Polensky <japo@linux.ibm.com> wr=
ote:
>
> Newer rustc releases reject -Ctarget-feature=3D+backchain on s390x with
>
>   error: target feature `backchain` cannot be enabled with
>   `-Ctarget-feature`: use `-Cforce-frame-pointers` compiler flag instead
>
> On s390x, -Cforce-frame-pointers now enables the "backchain" LLVM functio=
n
> attribute instead of the generic "frame-pointer" attribute.

But it didn't before, no? So what about older versions?

i.e. should we switch based on the version like we do often with these flag=
s?

Thanks!

Cheers,
Miguel
