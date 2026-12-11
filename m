Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021588;
	b=Yv1ueby9xqXgWTOEdOkykmq4LEMPl5YCApO6D4PLJkzlC72iQ830VaLyLyAKk97Lrp4f
	 k32pmJqMsn+h/7+ymXd9kk65jSTvf0tqTrK3djNV0YZTEe/dxyfkfPFBKGN50Jxgvr7P0
	 hXSdyuODvIdEHLjRXCijE4rWpIwou+plegjECoGRWMvfoJe0KPFAU8QodP5w6ovZGVhMu
	 NNmohksch9CQshV8Xj2cqW1zVJFURfxiHBemmQ6xHnROjXOTukD4QVpvVHMyBbOBLqOH6
	 d343rgvVzvSVTLWlMR9a4HPHZ9HQvTwGKsjpu9hF2mfxQTeGCKMgFqeNJgoKlWlr+Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=aWCo4EnX2523hwkEX8B8K4gelFvw8VbekwIG7p9n3Dc=;
	b=GYn3LbhYjg56Lej8FjhiDE8DyGYcBOeVu2ljV/OvH71SQNkrUEwJohZOvEBgT6yCzg7A
	 3kYXJDZ9CAHOGRdi4xq/1qLLCXV2ITnQTSv5IdtB8TCF9PaOXAKAD517OJlM3FY4RtqJz
	 pHMUSrXjMaOHyq1R8vFplk++ERZgfg+0BdgyLwUWNAoA8M04tO9a1sfc7U9bw8IkaJ8ZD
	 ZlzlF7SO4+lkZJm/BSbOH857It7ZeJZ8/dePEHhLNxuEAMF5tMKFVeHfv8LxCbTtpaXo/
	 13q256Q5wGlZmvCNo28+LF6Ma9/Lar2mEQo3vS5uISaDoP5SM9OiaGh9gWDGqRnu/CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=TQT5jxgo;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC9D606A32E
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 20:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC9D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=TQT5jxgo
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94962d80d34so94143485a.2
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 12:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797021587; x=1797626387; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aWCo4EnX2523hwkEX8B8K4gelFvw8VbekwIG7p9n3Dc=;
        b=TQT5jxgo1kaXOysGunUT3OWKEZZcaIKmaBjT+Y2y668Fx1sfZwkksR2cfMmx3mOeAc
         DnMFQjg1VueDO5T96fwO05hEXXPwDnHcr54q3Ov6YhMnV4UP9GDo5kmFKqqt0PvLsMgH
         52t1qPIEUKYXCkiyffa6CK6je5JeJ5isGH7tMRj7BZGsgtsxkO45yve8PWG9bQqV4jht
         iOXGQlFbVcZkBY2dWtHxu+TE8X5ouVHPE68KkQXKG8X6R1lPjBdFxryOvZJ0ILmDMkTd
         7KVKhSQ54TNQzSV7IBy6KYCfdAo7gEVkz9UA6MNbYj/E4dSh34IW6UYq2gmPPfTV/Bso
         C7XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021587; x=1797626387;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aWCo4EnX2523hwkEX8B8K4gelFvw8VbekwIG7p9n3Dc=;
        b=SPCJaiHZJZGi20vybXLNyFZLj1BfggtGXeblE2y4w2rZyvapDkTM+y9RQ6yj3H+7bA
         9p8nUArMO71VFsx8GDT7Ga9i1WyyjB/PZ/t0b2ULi+WdQUeaRXTjclN+Agz2N8Oml0Xt
         ti/cE1t6iMkMLDPduM2AY2azHGVH+t7BmS9uqtsjS6VEdE1H0T1WhNGnc7Cq16OQ68mL
         GFKW9rukOL1HJlDvPlchaehnlL+FpLPkz5EXUCthK+fDpZFUz4FqJzgBixs0jBmyeBvn
         Tgim0X24AbZKJwFk1J5nMsCpoGXHDnU/KJGAFYcJ/Ef5UUcw+Pjl+kNTl6M+xixVbTjd
         43+A==
X-Forwarded-Encrypted: i=1; AL+hErH4AIoWUu8YoaMq+eG8hsS0mTY2JVm6cLDyd0/nfoTtv5CN65FqDUrKvpKsxEhzcp0RGIktsD/MZmXEL16JYw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9FspzxxGeLiDbuYqkRj2Byevg6PaIMOGGF1PtarPMJRHoCCVpY
	JtuB1vrreK9H6OS7v/5bmCzLcvjimmNsTEW3l79nfbSiH/0pI2B0VH7ksNcetQ0nkVI=
X-Gm-Gg: AZFdTZe8yOg5fYMw8CSFnCauZK04QHpUMHam6YtujQe9k0J1Oqm3d9MJa3prKGCdgxF
	7lnla8JtWvmsxEq3xTRAuVWwmZPWvr6jUkJAfmP6qd+B+DwDzho7LQ51HgM2R+sym/bI77IZaDt
	WgtBQnGgLQVUa8b9ED/jXrTC+kvFaRVrcj6DDFwlyhzqe0lugTrmd86/IO+TT+od+oC1whUZvxL
	fWl9Hyc9V0qHJ7iv6YYzzQ1ofdoQtZAFM3mMbHBNy3W9SbnrC8+cqHMxJtkLF4R2+7xF3XOfNij
	5oa5yECYi4FHohEngQbA2/BG2MtrdfOu5Z2LqoPyxbAcXlEdFOcoSsCRqnYMwk8E5y7NhjLINLa
	/ZmQUYKldhLeCEbKUPhUt2aTBASdE232kB5nu9aR9382NS6LdEwdWs5iMHp28e5novOdypCAN1U
	hOnhMlsrcWC5OzBAdNCTPofQlV7Qy0GL9pVcP4Zfq8Atz8xpJwJ7WJvBp+E+ctLgfOAsjojaB+T
	uV4ee9KvhIsBJEgt0+DGPimEnlsUGZLrwlibSOqeDLoDoDJZ5myViEIhrLYp6deWZKXIEjTFRtc
	mbZ6c71KmFcENPJPpuQsJg78U/CI5L8A/5cWqJTdGT9UglOtu6olnmVq8liSHog7wX1mivSdwD2
	iWZDSiYwGZBonzea6ny8Ym1CbD/m7Vnc=
X-Received: by 2002:a05:620a:3944:b0:93e:c12c:fbcd with SMTP id af79cd13be357-94ae6f6d55cmr635966685a.73.1797021586749;
        Fri, 11 Dec 2026 12:39:46 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c86sm312307185a.19.2026.12.11.12.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:39:46 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc7P7-0000000DcSF-2kdA;
	Fri, 11 Dec 2026 16:39:45 -0400
Date: Fri, 11 Dec 2026 16:39:45 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: Eric Biggers <ebiggers@kernel.org>, Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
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
Message-ID: <20261211203945.GL2497031@ziepe.ca>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
 <20261209055715.GG2380@sol>
 <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
 <20261211192856.GG2497031@ziepe.ca>
 <29512c95d383d2faba71aad42010f703bcc17478.camel@HansenPartnership.com>
 <20261211203132.GK2497031@ziepe.ca>
 <f961f1e016d066b89279f8d736cd34c949f1e617.camel@HansenPartnership.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <f961f1e016d066b89279f8d736cd34c949f1e617.camel@HansenPartnership.com>

On Fri, Dec 11, 2026 at 03:37:25PM -0500, James Bottomley wrote:

> > > > There a couple places coming that need to use the TCG defined
> > > > hash numbers for hashing, it would be nice if there was some way
> > > > to not have it tied to tpm2??
> > > 
> > > Well the TCG defined hash numbers are the ones the TPM2 uses ... or
> > > did you just want a more generic function prefix?  I mean it's
> > > doable, but the algorithms all have a TPM2_ prefix as well ...
> > 
> > I'm less fussed about the name, it would be nice if it wasn't in
> > tpm.ko..
> 
> It's not, if you look.  The actual hashes are entirely static inlines
> in the header file tpm_hash.h because it's used by both the tpm code
> and the trusted keys code.

Oh, okay, that works for me. Maybe call it tcg hashes since they
define the number space this is using and we can just ignore the poor
name of the enum for now?

Jason
