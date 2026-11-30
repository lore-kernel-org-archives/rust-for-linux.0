Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796059272;
	b=so0kuHlQFIVeDcY4hVNu3lVuwRMEh/zzlzT50P+5lfHWUqjZrmF3eczt7tK6BRLplHWc
	 RGWfNBED2VyPOPYOuXdnJS5YMBKexRVBtZSMq2yqrtMS5WP9mECqimFSOCLoq4quM9gn8
	 elwnjt762R/5UUC1nx6QiJekIoP9ax4MMtyEyhup3ncNRlSTbxJWLqhp6X+eZb0uFZ7z9
	 brWxdXvUnGvWc8ItKQd1GfNwqbRvRlXxSH6Sm8cW5zk15P59lI02e3cEVeu3ZmOJMTl0W
	 3szZ6JMY2hP1yAE+CYH+4aXgVCs5z0rH19h7l7vMtr7d4Mx3fZhGHieDeUFX75VWafA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KSYTYH3tkLt8G3nZq97pKfYCz6FYb/XsSwKqoTGDV5I=;
	b=cgIfwh+I78Rm5sVhxG9P+YJJaPqkJ6c1PCpf8ha2uZ/2v6PQHsqbNqIBUTTJ7FIsAory
	 G+mLJkpcu42x9wbAXhHM1gmtWkaiJYEescG6jv3aAN8v083aOFGbqBvdPtOmHO86zP/ec
	 w5Y/Uva9sIc1GNHvv+1KYafkAtsVKFUqLy3kQUu/J9vLYMQTgFsseWsDHHjZApeWarb00
	 Gcj8QociX6WN0G0nAEF+7Hn21RGNYXCJC82w1rUBzxtVTCad1juC7bIbQbEFUlom7zOxy
	 iteuxgt1aJ2moMjzQg5qEuiUy6cHxJtQABCHkoYWEqzoQQXmyZujKHRrSemaxDtWbOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DFUURqZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B5A606A33B
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 17:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0B5A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DFUURqZ
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c34ba1de84so105145e87.0
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 09:21:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796059270; cv=none;
        d=google.com; s=arc-20260327;
        b=Evx8wBY6BseykhxbAZsHIjmFW8mHjnROEn9rblav1lZz3EAY7POkk86x7wU+pMEByL
         EbjKFa/ieCibfa0G7xPYSdo8uRm/+5RVWGIzYYQnGLqNUy9FR7SriPW85uno3jj7RogM
         uoBYehwj+gpX2bRSlrtF8KxixtBS27mX1OnDDfhjbFJ5k0MFKrAkojX/cQp++0lT0MhT
         ZjsEHxFeslBB5h04Q7mgoQrtvfDixjWRT5p20TDEjfuyr6N9BHXzeIvwkTJNQDGz2o/D
         b0t3BXp0QPa3NrEYdb6GZZC3QCNiMfmZm8CtRpuDBBTFULYTbSkafpXD7l+flkpMGhUG
         EHsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KSYTYH3tkLt8G3nZq97pKfYCz6FYb/XsSwKqoTGDV5I=;
        fh=SC1z97CtA+EkvOpRBPZRRZQhmsZiMMxtjogNsgsg2jQ=;
        b=g1MW5dGEceAK3cvU45PMNrq9gVhLxU09nKXZii3igQsJQ4PZXY57/BPc4ppX8/v1Xs
         6NiOu3qx1MOFYQWlRD4lklxnyGuIjCtoXg9CYGMWkOWXLZH8yYa+q+1FGcjxt7sVMX7D
         1EWssofMyq5OJvMdP2uljiBv3JSaDJVTWc39VBIyoCZjMrTk8kUkULGSu4scs6qHAlRu
         3BDI00KjtTAvUnlQPrK6Jm1EitvsOdM0zRLvc2jtpFtvIbMDymJ5dk2h+fIaycgU4MVw
         7/WtdVik0XwzJN8D2of28DTz4+h5U5a9SSqSvqsI0d7vP89qQhJhICJMfsd7+PcFBRGU
         bDNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796059270; x=1796664070; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KSYTYH3tkLt8G3nZq97pKfYCz6FYb/XsSwKqoTGDV5I=;
        b=0DFUURqZDqQKIDH6BRV+gnwrr8tFtJsabmc0lzERYLx/MMXyFDVTnl5TGTzhAMStj/
         u3bcc679LQ2mO1eoLRr9bBYPiJkBZPW0cJDSpoEeOCBLyDy0iiKB+AqQ+KYMR7NGPeTd
         9C9a57rxYmk3ZI6XktSjrOZH8P5af1WIh89/jWGgGOfi3eGvIJUstpQp0TFFNL6gYgUf
         IenETM4Y0GL62oPDL2cCcEqWQ4Fd5Zw8i3reWEOQk6lcJMbZoEKFLNfu5jD0dP26Ngwv
         X/gXz1n2BQca7or4tdrobSnq4EKxgYrFXbFrGYJxtdU8rTAOo+GKpoaCHIt881c+JmbI
         JUoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059270; x=1796664070;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSYTYH3tkLt8G3nZq97pKfYCz6FYb/XsSwKqoTGDV5I=;
        b=ZHihD24OeKfXwb6OTWzJlhyLN9UTZ5HiMmfbXXXGIzCqXgFuQFPU3abnlYRzTT1Ch4
         UB/ruOBnW/dK+nBNoGW9wDHjd+AQipJYHmRvYaWmn5bEtuak3OrTkVgRa8NSR3hSwoKY
         uPCfNiGluB8LRU8eU5gI33Oit5ckAGphCrgGgEggbZdfwa1Yl6uHVlYl/N3MJ2WJQpPy
         et0dfDQVfIPs0KOXSxQPx2ZVoD33LNCOWMPj1dmD3av1yiaaiVpoiD7TEGadGIa+VLNM
         1mmI9Kco35ARw4YtAUFaH0k4BYPgQHAt7Dk1BVPoXJLdOtac6LmzIbL4QduUN0/qsg0j
         EUOA==
X-Forwarded-Encrypted: i=1; AL+hErEw49vcIqumBPbkKnS0oeNG+ou3oQFJlr/jlgtMAPaHKEFFU/84UKthlNaK9h6F6cFnZSLS1UKGMp8j4k3p5A==@vger.kernel.org
X-Gm-Message-State: APuU4Z85T6ayedp/u7rIaNUWh9PVNcqshm7uOc5Z2cxbdJTQaskj1QbJ
	OuaMtWlm5NiguzzRhcyv5r9b9jKMiqdqYwcks9jyHXobj6H9xRudFFAOF36wagaI+mkRcNa1Lyi
	qPA9pvN+0zZwvmjiFAjWEZotOBrk5LiA=
X-Gm-Gg: AZFdTZf2W6Lm6qm452e6wB43VZJ1V7DKMgWy+vhpSYeoY7BfqBwSPMznEII5Go2KQzm
	DHC4OGFxoAXXKi6nXbbViMNKVBOG1XS7UDll4Q8BfcgoYW7Fz6vY7yvRxEGur7cHPv2qhip6JfN
	b23JdhY6bjAhVahh6NM2Ok0PgaaI1MWPBmqis7N2y7yMySn4NFat6XYWfE8U0TwvSLzy4nru2wr
	vgoWcJMq5H52JR1khXDoKonNhEMLGKrsFQultVM/jMEJVI2QhWoGblymdZyhK5Zj/fSHgkZANo8
	37IrT5zcCdzgquaSC7nBZk3f8M1PYAKCRwyg8sPRsEKT8rU8AafnOargpcIJKVN2p9wCVaLsq4G
	ceZbtzVWiSf9sQkgfqRcVXOWCou+J8o+tqCeV8/w29J6R0bum0Tg80rqzrhp1ZMloV+aimBfNxZ
	6fTD/nDJxZoCLHJjLwj91XGLy4rier9AfWn9gdQq51NgfsqkOFsNt0yNHT31w2yryBM4jPwNHu7
	ulCBVHsE9/orFaynZHcNVSU3GMjI+FuEQNsSKPSk6/FUqK697ugPVq90nnkXFR/w9cSwI09
X-Received: by 2002:a05:6512:b9a:b0:5c1:7a17:6f69 with SMTP id
 2adb3069b0e04-5c1bc7deba9mr13757639e87.6.1796059269296; Mon, 30 Nov 2026
 09:21:09 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118224826.2491684-1-tomo@flapping.org> <20261118224826.2491684-2-tomo@flapping.org>
In-Reply-To: <20261118224826.2491684-2-tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 30 Nov 2026 18:20:57 +0100
X-Gm-Features: Aa3M54q54dxZd1_eha5WmtLvg4FTVY7QtROYHYqC57ZbkcpG-qObxHDcE5hb3vU
Message-ID: <CANiq72=6ZPFC_01p=+jZY7nX0qouNA+k+GP6VBNXtQiR2=HcPw@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] rust: math: add div64_u64() and div64_u64_round_up()
To: FUJITA Tomonori <tomo@flapping.org>
Cc: fustini@kernel.org, guoren@kernel.org, ojeda@kernel.org, 
	ukleinek@kernel.org, wefu@redhat.com, a.hindborg@kernel.org, 
	acourbot@nvidia.com, aliceryhl@google.com, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, chenhan0017.work@gmail.com, dakr@kernel.org, 
	daniel.almeida@collabora.com, gary@garyguo.net, 
	linux-riscv@lists.infradead.org, lossin@kernel.org, m.wilczynski@samsung.com, 
	tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	linux-pwm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 11:51=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org=
> wrote:
>
> - div64_u64_round_up(), the same as DIV64_U64_ROUND_UP() in C.

I guess this isn't meant to mean "exactly the same", given the
wrapping difference between the two, right? Since anyway the actual
docs don't say it and we have a doctest for that (`1 << 63`), I will
assume it is expected.

Cheers,
Miguel
