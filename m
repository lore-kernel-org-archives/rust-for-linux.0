Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080545;
	b=PUK+OdrykZCsW9WChDVWPq4DHXRmZ/535FhrwXpbTdvbAC2f289KnR4PiZd1urI76T1N
	 vrxXXeDdIKadA+QfHYI01Ky16XPox5cMxyNqTFeRjqpIKIRCKDqG6Ja3gPpwCNGnY4aZy
	 2lfCTYxHPrZQVS1w9XMaFhuHw7gHaoJ3Thbcyl5bZmggd9TjehzZRW6qc/dwkD9ehxDx+
	 FHpSoF64JfK+qq5LoM/HMBCLw8rImXum9EywMoR5vThKOE2/aJDiJ8F93VjsTNzxo0KVD
	 aB4GGaDdyj8vdWI9y4wh1s8adosCEUQp5A3EJAj3EjK4ZWJuTBWIdof5SWPeKZm0OoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Yfu/jjIkZxk4LAuCBbJ8172yv/wk1mgtq0XADd+2kPo=;
	b=iO1hSMi4Dav3mcCEJhptk/FPUH2jhaA+sM7KvfxMqV/3AxbzO7/rkZEY902vvN24jff5
	 aetlMPnDDFjG2Kcc4XG3CQnUUIEQCBLqhN28JF/3Nu89vtrZl5jdgNit8h5LAC7Fa5Pi8
	 ONPj3jy8rJP16N711nFbAqg22jnEWoNiLka6rLZvdi7rDuBt07FXLRr7An/BDJjJcZ99t
	 /t+gav4HH4CEzDMuVZXRFsT0hUSIK3LQVHhMF8UJaSG2qMQ2yQ/AUy2V7SITYOqxB25Ll
	 Rwm5mUyIOX8VwU7D3DyOH4kYQ8dxO4RhqWnfXHVuyG24u08ae5KE5nuu4jmS24N4NUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=KF8dSxRZ;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F0C606A329
	for <rust-for-linux@vger.kernel.org>; Sat, 12 Dec 2026 13:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F0C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=KF8dSxRZ
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-945e6d9ceeaso153434285a.0
        for <rust-for-linux@vger.kernel.org>; Sat, 12 Dec 2026 05:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797080544; x=1797685344; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yfu/jjIkZxk4LAuCBbJ8172yv/wk1mgtq0XADd+2kPo=;
        b=KF8dSxRZRxE9UeH3Pws8tfltBaopVRQ7htt4o26iMzPzDlA5N3sUHdCfyJz2ePfJUS
         gPC+ZLqWjN7OABRylFePrUhFv1FP5ZUEfg/bBFSaaJ43d5KO1M/FCyhOlIww+jSYOPG0
         Ffm/JHVDw/lq4F/FpSDdCi6vpfRlVk1izUyg7Kh1a+mrTVcLnN7POV73On8eKAGA3KqT
         0J2lUZimm9InRS93LhxBRjzxp+srEhw2ebtsj/1BqXinZAlxAP2MJWT4q6NZaV/DUnj3
         qd4xdhenGjXducIcfG5FiwyVyb+xFrX/AUZm1ypvfQEFqLDLA9DF29efTWXsozNgvf/q
         qBFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080544; x=1797685344;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yfu/jjIkZxk4LAuCBbJ8172yv/wk1mgtq0XADd+2kPo=;
        b=Fdayas1Jf9p6MI050vHjnG8U/IX9pueM2XF+LsEO1MUjBYfvj+aZQ4jIIjMPymdFQk
         LJ10HSfUAV2mWBEgq5oemmJhc5i0XJnhbqQDd27xVZ/H596ihROIqKREkk73zLt9iqMm
         b8xK2OzsoEuk3a0z/EjyVfx7vP4hsNPnMXoSi/O29LX/FMhFS/m7vha6lUW2ICQMeXb4
         gGYMXn5kcOO5RKgPRA/zGZmuR2RB5ZC4YOPTt3RBLKwpJD3MA/N2bEBmgjXPQfKLrHYT
         4pgaZ8ivlwzB6uoREq48gbFgj8CnjbN/b9ta0RMc6S9f4gTdmtjCeSC5eDh3njw4BI9I
         Z4bg==
X-Forwarded-Encrypted: i=1; AL+hErF55eodlcTsuF/6XlqDGLondvtjJz+gCCHTKysGN/s+NPqhix/SuhNEQCLU1JHpFyJXbd8pHaRkKhcYfSWHWg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9SX8WqknwpzmN2Q/ePB5hZbiLRPYxgzuLZflkG+VuvcW8KRWaa
	fLrXAj2vKkBFB/QBFjQLdRY04H2EIEyprGV+AS1Pyq8iHZyM4L33bGTU2/wVWHDlZ7Q=
X-Gm-Gg: AZFdTZfrnk5VRnLX2hzO1JIbez/L0D7yLEJ+KTsSufSodRh+nFGQG1/zYHm4wd969lX
	y3wZ6MrVI1t+BGODl9Y9IjFup710VKzvpdGzP7iHmS2ZKtGV7ABhMnYTzb8F0L5SBwDUaMwp215
	0BIccXWcFMa7OhZhRtInYXnmUsOW4Oy2x1XmqVtxyi2w4P4wIbdlIrbBFtHCLSTwDM/j6CFTXaj
	+4/orMeiwueEgjvsrZy7S3DmwpCzhCTz3SnzLsYVPAIkzdO3JL2Xtvu1qTgJF7tVZIrW+ls7Av/
	91C0cGpkIHi9rymEnSpOHWm5wKAlwnQ8PtH912j21PHbatWkiRp8yVY5vh/1I0GB7fSv+vrTIOk
	uZGYgXXvIXQNFtywmBUVKMRRk2r4vwfARQkXDZyROU+bRY2WUzzZwHAAuz0FOSEcqjYtFgpG0hm
	9/hEnU42nzNOz/iazDTX2cpThwPs9rkJ1FMSh4klkqfPs1+cmHfU5gnRlu60vYyMlWbPa27o6mW
	PaBRXtkKBxicLQyNbmQoK4RKPupeoIVravMHnh6m36T2vHUcx/OI0ni9LFtZvWs82lihjGkrq7I
	vSHAZWYs9d/3gKw+ybUQFP+iiHPdY35gw4avJCbqdfxWZx7Z94TDzlXx6Bemr/tcPzmxRZTwmNz
	Nidx+ZUFX5P7KFYBq6L6aE5DbyWXfyuY=
X-Received: by 2002:a05:620a:3728:b0:949:7bb1:ac5d with SMTP id af79cd13be357-94afdea51efmr232965485a.38.1797080543244;
        Sat, 12 Dec 2026 05:02:23 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be12besm457049585a.8.2026.12.12.05.02.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:02:22 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xcMk1-0000000FWrj-3IgS;
	Sat, 12 Dec 2026 09:02:21 -0400
Date: Sat, 12 Dec 2026 09:02:21 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: James Bottomley <James.Bottomley@hansenpartnership.com>,
	Eric Biggers <ebiggers@kernel.org>, keyrings@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Alec Brown <alec.r.brown@oracle.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	Danilo Krummrich <dakr@kernel.org>,
	David Howells <dhowells@redhat.com>, Gary Guo <gary@garyguo.net>,
	James Morris <jmorris@namei.org>, Jonathan Corbet <corbet@lwn.net>,
	Miguel Ojeda <ojeda@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>, Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Trevor Gross <tmgross@umich.edu>
Subject: Re: [PATCH 00/14] KEYS: trusted: Embedded TPMKey policy
Message-ID: <20261212130221.GM2497031@ziepe.ca>
References: <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
 <20261211192856.GG2497031@ziepe.ca>
 <29512c95d383d2faba71aad42010f703bcc17478.camel@HansenPartnership.com>
 <20261211203132.GK2497031@ziepe.ca>
 <f961f1e016d066b89279f8d736cd34c949f1e617.camel@HansenPartnership.com>
 <20261211203945.GL2497031@ziepe.ca>
 <axxgSiUbsQjiZsg5@kernel.org>
 <ae4d313f0c820ab0d283aa909a28f66285cdc7d9.camel@HansenPartnership.com>
 <axxuXNwx3hGX8I5k@kernel.org>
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
In-Reply-To: <axxuXNwx3hGX8I5k@kernel.org>

On Fri, Dec 11, 2026 at 11:42:52PM +0200, Jarkko Sakkinen wrote:
> > > > Oh, okay, that works for me. Maybe call it tcg hashes since they
> > > > define the number space this is using and we can just ignore the
> > > > poor name of the enum for now?
> > > 
> > > Just throw a proposal for the new enum name, and header that you
> > > think it ought to be located.
> > 
> > Part of the problem is the TCG is schizophrenic over this as well.
> > Their algorithm registry:
> > 
> > https://www.trustedcomputinggroup.org/resources/documents/tcg-algorithm-registry
> > 
> > does indeed have the values with a TCG_ instead of TPM_ prefix. 
> > However, their TPM library definitions
> > 
> > https://www.trustedcomputinggroup.org/resources/documents/tpm-library-specification
> > 
> > In Part 2 Tables 8 and 9 has a subset of the values with a TPM_ prefix
> > 
> > My general though is that because we implement the library spec for the
> > TPM, we should use the library style (TPM_ prefix) and for all things
> > that have a TPM_ prefix we should handle them with tpm2_ prefixed
> > functions.  We currently have no TCG_ prefixed defines in the kernel at
> > all, but if we actually picked any up we could revisit this at that
> > point.
> 
> Do we have *as of now* in the mainline anything using TCG algorithm
> constants that isn't TPM?

I hope my ARM drtm patches will be merged soon and they use
them. There will be more as we need to compute hash functions in drtm
land as well based on the TCG enum value.

Jason
