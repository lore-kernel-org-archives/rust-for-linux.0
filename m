Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797580965;
	b=dLwwWzkvWdMBuHqDAOeTdedgQyTs+c8ivwhkxheM7+GUxIj3nZS3CDx+vOu6p6ouc7Xp
	 hPZtrileiLNZV9KRH/pbpouJIg2hQP9vmLJbvPfpi76eXSpVmoKw+PW4kCevw79Oybcbo
	 Zx30YsprM1jzA2s2yEF3/ybzULmgvi0+d/o1jFQml5avryba/ykx4v3B0N5kJ4ykZWCVZ
	 QQXxdOIWzDE2Lq4DPGwfG0anSNP5jRRyXFW5DJk84fxmXJaby00lJ+6+UXJvnxD8KsPQO
	 3DN3DykjQiYuxb44QHC+cXLJw52nR03Nja5RnEgRNo4ZsLDOvx+lf1O/Iii2YIozXwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DooOFti9n7w42L2Z4Bqm33lMhb2ZHI+NMhYR2gwDxZg=;
	b=BKSVT+zbg1UeGhzr5exEHQlH7StyfJY1NA84pKQFJhj9rkZS9K6reVOrqz4f0hk4GDbj
	 1v8wU/tx8gw3Wqd0SKY608Is6v4DO0HEFdaz92Mc4kFDMvYYvKl87NsTX6K1OaWONldNQ
	 R8KM7dUCl5gPB8sfAg/nurcDtmL2hzGs/RBUK0Xj5WwnSkMEspihZjCa9MOz2kUmDCrCl
	 YcxRUFc5RREOQfz3paRZ99ffnX/6YdUfmhOjJ6gDb5sD0fQtEVXJmUdQGAFOnj4Psxe7m
	 LSe3fzc7mez0Z3Kr6jCwWfQFSfLCaPjHScqiaktqLMP0Vyvbr3mUgi8xzyAv2s2Jwvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YavJU2Os;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F01606A331
	for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 08:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F01606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YavJU2Os
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a13bd8d7so1024055e87.0
        for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 00:02:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797580963; cv=none;
        d=google.com; s=arc-20260327;
        b=IGZMoczxHu/JgA/RUq/vdme5iwk8wblsB9+3taCsNowuN2Tp3CfmudyuDe8DKsTyO7
         cLEiDeOM4iGR1BYPDJcm1dEc7WZaIRWJeniFZ4kTTEjdK+UTNXvu+kB+rQEtyo/4akAk
         X8X0T/gZs4ad+7Fj7gHaYSC5NEWwyNpZN+B4vfQa0Y+57bKprLiBt59R1J+d8QbQKgrY
         tZTYksACwNPABNcIKrnQZdR3TXlVE6nZWYlGTCTws1JCXvXvJsDcCER3LoXqp1jA1Wvk
         z2zqwAUlUEbr+HTEQWD8mCRnzVtg01VJy6zBxGs3Pp+JDTqsdkUEkL+5cGfQ2hPfZFp8
         +xFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DooOFti9n7w42L2Z4Bqm33lMhb2ZHI+NMhYR2gwDxZg=;
        fh=TOlTvBI5hGyqQRZTlWqysyQT0hk54lpQ4TG162Zpv6w=;
        b=NRqBPE9N2dDGrO6CO8EhbIUhZ4xGXyQnS4GXadoEU35FzLbR1JyaoAQ0wF1hf0fWp1
         taoQ9LK2aEQ1KfPeCOxSnLmphu3REjszB7eoofP58CkvtsYtFoWnezYWCBsCfznEBZk/
         LsJfiADWeJq27SZh0UWxLzpoAo1PwBQRCrOe+gDkR+ZKEflbXTC55kNZRa8Fl+z3PPSF
         aI2AyMKILM93SY+QPQ5L6N8N8sQgV6N+efwfCDlhBI7tGwnWl3Na5AsZlCVuNcAl3udo
         /9CkLaWQdh+WOf+af/YQG5l77Cwj4/3+l3YkI4diAzon4GQGHhfFl7x5pLuERCpEOaE9
         KkHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797580963; x=1798185763; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DooOFti9n7w42L2Z4Bqm33lMhb2ZHI+NMhYR2gwDxZg=;
        b=YavJU2OsRw8MfipaB4b35DP60TrypmTeTacMhDtJWweH5L7Z0y55MpTdOQZtppzx3I
         2Z1HPKZ3nLwnyDKAThCxZwmf6gPd7lcokzZw0LVhOdFzOXXR0oVfeSY3qg3wWfLZqT0v
         NyhjgC9odZ5jf4OqZC1LUNX7xI6uacg1nT+vvAAvvNvUOZlUZWLTxu73+ASFzrRn4s2C
         3TEGarNGnvtvLi1gNxFRSjeHH+eUhkx5AT8RdA+khINh5pL2ksqMmmb7T9skH31BNAXe
         IL1EKnu1TGOAsN1evWPIb+h8XTPM8SZXoMN9Vpa5IWRJiyimRljLHPoMPoqhPAGrRIlF
         9XRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580963; x=1798185763;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DooOFti9n7w42L2Z4Bqm33lMhb2ZHI+NMhYR2gwDxZg=;
        b=OxM5bSiI8N85Iq88Y5lk2cyT9TWdU85R4C96j7gw7yEsQ7Po+iWl6iSp5KZLocFZJ1
         zvw0d2p+YrB/WhJ9E3bq7EzCApHaqrMl/7aU3S4/9Clf1bf1nEyZ9uYF7UBEzWJ64uZ/
         oTzKxFBRkfHYcpnWLNKYslrMpFfnfDhEOd0NOzXCCRXHlOwGWQsvRSUQJkOSvt/am5OL
         e/ydfa3vy8qISEhZCbqNDprtNNHCg6It2GKJq/D9gDejBErT4sKjJq/nwEhHgT1x5Hto
         9yS8sGd1FcqrwBLvp830iUyws3HRTkXvBn7EuOiMaV3oxIi9cDLn7OpX2r7MotQZdtR5
         /1TQ==
X-Forwarded-Encrypted: i=1; AL+hErEu+OZ/oWM09LbRhaGkcfrpSAEZrjqLB3kLYtmHaQaZA5CSCf/AIeyCi4i2pjoKfN6XmhQE2oGmP3i+aFka9w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFVaMt9a2IcxcOvfXl5X2VpL3L4YoRjBa3WQDyxTLlUJ+uG363R
	pPjC18IosIR5OqWCaxfFAD0iCnViDvdV6bI9nisk8iz6GJGfJDHO0fYeQC5cZpdjG+k0Tfxvv72
	bCOaarNBE7qg55v6ZZTRSBHrVuGOUvA4=
X-Gm-Gg: AZFdTZemK04ocmKitD1agEcU6FoHAcf/W0IZj7pD1KssGVl5BuuRRDG/1kgJ8bIlsSj
	6vQ8WGCwKljyQAVGlmxW1obQ1nSyA6O/LbHUWNo8Tna14by5dz3wxbfmOeiYB1fP8dUv7awDRW0
	7uQ3pYe8irecG6fSopktU2/tx2mqr4M/+sa1y0U8tf2kpYeXG4k45ZNzP8H47L/cGmwMuFCi/Bb
	5MLdkX+zQOBs8UHXGmn/IMvBT0iDCtafC18TMXCsUnJ1PWJeenSMOe/YeAfj1PV4g+lxYE7NvHB
	js8qVYdiEdNOnfx4bdkkcpjLBYhzJrqw8C9mKCDxnMvh+U0ffG+FrYj1P8PniCADT3y9PHvH/wE
	x12CgCaqUDQEZhDkqmnLTtGAmBv2Fz3Mxlqj7ETfB7JRgK21+BSZJSbNRA+hDyDeOMKNPL7hjxk
	xxlAGShoFQi9bEzn3WB4kfNrP6STVdUQkcsQ5MIQ==
X-Received: by 2002:a05:6512:3e1d:b0:5c3:35fb:5679 with SMTP id
 2adb3069b0e04-5c55af13b52mr1475075e87.37.1797580963109; Fri, 18 Dec 2026
 00:02:43 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <ayRpm13gXXt7GPmk@google.com> <2026121856-landed-rubbing-0f34@gregkh> <CAGdLfDck6686sAXzTn=3WDFQx04VdQy=yVB9zEH41cAYafTn6w@mail.gmail.com>
In-Reply-To: <CAGdLfDck6686sAXzTn=3WDFQx04VdQy=yVB9zEH41cAYafTn6w@mail.gmail.com>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Fri, 18 Dec 2026 16:02:20 +0800
X-Gm-Features: Aa3M54q2gHpFdv5M5qRLrUpsUzQ6pWKVo-c7SB4JzWMqe42OTddyOr2lzyZ8tJw
Message-ID: <CAGdLfDdN6Pv3minZ4=xJ3gzGsBqvs+nD4xBan=JLC=hwqMiuQw@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] rust_binder: align userspace ABI identifiers and
 error codes
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Carlos Llamas <cmllamas@google.com>, =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Paul Moore <paul@paul-moore.com>, Wedson Almeida Filho <wedsonaf@gmail.com>, 
	Matt Gilbride <mattgilbride@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 18, 2026 at 07:49:08AM +0100, Greg KH wrote:
> Clean respin please.

I agree with Carlos that EFAULT is the right error for failed user
copies. I'll drop patch 2 and send the other three as v3 with his
Acked-by.

Thanks,
Shengqiang Zeng
