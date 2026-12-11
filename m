Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017340;
	b=JdhaRhQYPAXOohrfjhYlpjj1ipS8FnSNmM7WsixZPOC2w4TxP4u1IOrm1lEDLVbB9c5U
	 UekWD+mWV30Aw4wjISBMgKzVL0VoklclinMv7DxUoRGC0xSGUAsKyfTAK8FxNT/s8KkKT
	 oYWLvQWe8E9WbdpXlZSXL3zgkUVdgKaayqMa+cxOeV9ht0PBmYQexzgBCK4EvJQHui6a5
	 3K/rGMKKiJ8R5LXpNxjvMfnvM/iBcow77XEVa3b/6sHVrmeag62pXdD+Ccbto23fosYfk
	 GkqdiMQUKcNDn9V/QIn45aLKnnWLHwyOt1tzDsxAp1E/8euJZPPecbDvWcXdQz1GkQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=IqY+7kbouL7RsfZZ6niDWFVCQGLiIbx3C24U36fxS4g=;
	b=VjY9vjoVWb/xwtp8ZUYFlXjmj3vYOr99E6M12NCmaYUYddIbsyx8Cx2AjQ1+DTXDsb13
	 NbD+hcpmCBXB5h8rLQeao8ZKwTRigvtbefWHZZIFSc+wTJ/s4gikTZILaH6btLk9zbjgL
	 Jf/V1LxOW838xPIjIok/u5YoNlo3fj6yWqe2EHL23zjBLS32yLY828XgvZ+E+fUa2Pdg+
	 z106egIDSzZvID6v0lSAaLrENXBOcANYObiVO5J1ih2glYHRAGq6vybm0TWJ6J2oUlsSZ
	 BohAo1jRZKXnAk2+bILFthzyPdJKB6F3sgzD+C93fmxvrtZxt5Iq3JuoRQY7hokfyoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="V/vjHb8M";
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DD7606A330
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 19:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1DD7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=V/vjHb8M
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-949b0d32315so109699185a.1
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 11:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797017338; x=1797622138; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IqY+7kbouL7RsfZZ6niDWFVCQGLiIbx3C24U36fxS4g=;
        b=V/vjHb8Mfj8klL5xJ09R8ACbkC2VieqgQWqUMzQuGqyjknJgTnnTyiPjBVm/U7OU90
         GeU7m3VPd7SBUiWVGv5bn5lLXCvJqweHkOVK+hMdfwoV3FiZT3fCzyrXPu6pnByUfbbm
         RdGMv2tD5NElPf5qOycP8FhEAKfGRDC+WOopo62oR65fFOG2hib6BJ6cFILytvrWHJGh
         ZO4ojRb2A18Y2T0yMBBKS4vNezc2Cu0ELoWoNZXWtl3GGFOyVRvMT+DZzsz0szHOSwDX
         VKo48hr0pVd7+Rr8OC1Cwn1boHJmlfoPTP5dn+2rXPq/HOEQgkkSQhng/kTVr/7TH3EV
         omwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017338; x=1797622138;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IqY+7kbouL7RsfZZ6niDWFVCQGLiIbx3C24U36fxS4g=;
        b=zEbs0bNzqISqMy5XecBoBm/oXjI7ZUi7tZAXRiRBKwOBoceD7KdUirdSU3dsNIgjlP
         JhGmmkeYqVvTh+/5w0xOmTW1/ODxVERMoBqWMzbZX+zaVSsaU/JYX3FNWA0t4viMm9Qm
         8sW/Jsx29IAbf8EwfgyXVR5IysfKWrm+fcMeiUhmY6aJQcNwC0BhSMgnsTaFpY13MkYA
         2dKpZRRRtaqLqXaFPbhhnmaH2jXJca0Wcs0UocOmFNPKGctz+qGRRHbR0MomSPTXOJ1R
         NIPplr4b89cK1igILdMS4M7J3h4ZJkymYtSKU1U/C+Djhhk8RvvDaBHzjBYFZ0R3vXYw
         CdHA==
X-Forwarded-Encrypted: i=1; AL+hErGn4BaB7yeFTt/mBQgt30RDGkuBZwHTipKXwJSTPHUZ/FdBCV1ECuSbnpUikGiX03Fdx2x8NwAtnMePYJ8m9A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8jsZcRZ4dbaM9DzCApHWeO9U075+JHSpi54g0Kh3WipI0K1ISU
	USTmnoMbhRO3fQkzXsvnBdKiJZzX8FudacXD4HlDmH1iAqB8gF1ACxgHaZ4Ui/O5Jlk=
X-Gm-Gg: AZFdTZe0Csclo49h4D4BdTCifFLXMIElb3B4fzyUttk4q5pSjZIOth7LV9tuz6PyG2p
	SYsj93MPvRfzkhcCdcK1mA8tIV1UeoCZldieXIIGx3ewTVwqD4MNpW6RryFxF9/6pWTs5D7DpKA
	V1O3kit7BT3YPbIs+VAAnzXlsSSHPy8MokICoNUdO9zH2zByc0vi40LG3bRhNjsWHdrnPJWgQc+
	qPVQWBGJKqaxC0xDLYRA7gguYdFxoqnbumch/Me5JdzuPs8/OWKVVLgr9R2him9YlXOziUcoeOV
	ZAPDQbYdESalwFracojFllz5bHlfkhoKyYdz6XVqOeO2K8/0+TgG5kIaZE8AF1LtX1TnHFVd0GE
	EpTzG2HOIHxGelZFKyfvjO12gtIwi+xrZVu6EydwsD4Ghh4LEWymmQaFO53uJEF/pPagpw9sDhf
	971c/ZLTSs3C6CDojXZ1fgw5+VwIMZCDQiDwoS6r1LCTHQHk4puoOy2azTcRlABk1qNnN1artSs
	HDZbTDpnYamJvnyi5sRcqerx2CoFkjj1nk6z9wy+0HEsZNwy4y05LuFIvqokhF/uXXXasQB7qgU
	9/MB6nf7F1MgoJRZzzbCc2GfMkD/5MEn3T9Xq8Oi+9QsUn/2NkqfdJ90KMgQusbIT/DPFEqwRQO
	07ms6sZK5U4ocP6zgwzAdQyuca3KOHfk=
X-Received: by 2002:a05:620a:462c:b0:949:70ec:7e8e with SMTP id af79cd13be357-94ae6db32camr577894285a.54.1797017338533;
        Fri, 11 Dec 2026 11:28:58 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae48bdafcsm309587885a.0.2026.12.11.11.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:28:57 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc6Ia-0000000DT5S-3kcI;
	Fri, 11 Dec 2026 15:28:56 -0400
Date: Fri, 11 Dec 2026 15:28:56 -0400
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
Message-ID: <20261211192856.GG2497031@ziepe.ca>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
 <20261209055715.GG2380@sol>
 <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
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
In-Reply-To: <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>

On Fri, Dec 11, 2026 at 02:17:37PM -0500, James Bottomley wrote:
> On Wed, 2026-12-09 at 10:55 -0500, James Bottomley wrote:
> > On Tue, 2026-12-08 at 21:57 -0800, Eric Biggers wrote:
> [...]
> > > Note also that all the HMAC values are computed over short
> > > messages. Re-expressing those as one-shot operations rather than
> > > incremental ones would make that a bit easier and slightly more
> > > efficient as well.
> > 
> > So basically allocate a fixed message buffer of max size and copy
> > into it before doing a one shot HMAC over it and freeing?  Yes, we
> > can do that because our longest HMAC sequence is roughly 4x the hash
> > size (so a 256 byte buffer for sha512).
> 
> There turned out to be no efficiency gain with this, and we compute
> hashes over the entire command body anyway, so it's easier to verify as
> a drop in replacement if the current form is kept without allocating
> and cleaning up a consolidated buffer.  The way it works is that a new
> tpm_hash.h is doing the switches and with a constant hash and code unit
> proximity, the compiler seems to do a good optimization job at reducing
> unnecessary conditional branching.  This could all be moved into lib,
> but keeping it in tpm allows us to use the TPM algorithm number as the
> switch rather than having to flip back and forward between crypto and
> TPM algorithm numbers.

There a couple places coming that need to use the TCG defined hash
numbers for hashing, it would be nice if there was some way to not
have it tied to tpm2??

Jason
