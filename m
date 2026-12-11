Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021095;
	b=T4BydPmN+kIec7NNJT3kNOC+ntISzFJr6LnQkBaib0onMxHHK+XBZoSWRqpFvIpCBlik
	 vLw36X75F36zey2zkdovilS0S7bl90lpQR4T9TQl510NwpQxrdbbGjHICHK+2uDi4KJpQ
	 4fTl/oxVmcbM3IZvGbyWk8y+Ez0PMCU9SzE+tt+JESoZqNIRA9iiTBIJu1/5GoAkHXali
	 BJtRH2JYLVuRlCjEy823boapTNeBPSYsiChYdzau/Upwb9Us3wzF7Z7VvDlVzr2v9OP8q
	 m18VFb/xHY7pVP3+OB9w5qH6P9BtzY53JEWviN0jjP1/14Hoyo7VTU5HsU4E1R7eleQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=GTeKghQYcYhITCj+QF5fS/kEl3r39Ox6cRSPyICzOZ8=;
	b=AoGnmuc3DSL9EmWgKi2g2mHf8/lG6ayT1F9VrViym9ON6F6JdDnEygUNGepLNaayL0ua
	 k8JD6WX653mHCerVlZo/XCXrVzZeXvSAXZ5Z94aTejHRn1W91p2DZLP2oS9p297I9opYe
	 wOaLzOHzsvxuwA285gnZobW/msC07x0strOtIjKpgcvwTCd9soQLgCSzO9P9sdBHVn1rf
	 bWFILXm3awVQ0EZCFR+XuKaP/JjRlmuA7t/Dq6IqFb5couM50xYOByQvvnz9/C8VmsLGp
	 tpwhlhjfgw8v5+cTOJ8HdNd6ydst3/qMIdyksi66PeZluTWs2sg/L8v7Vz+6rgswUTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=kClYP18U;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F918606A688
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 20:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F918606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=kClYP18U
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-949dcf80821so135315485a.0
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 12:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797021094; x=1797625894; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GTeKghQYcYhITCj+QF5fS/kEl3r39Ox6cRSPyICzOZ8=;
        b=kClYP18Ug2GY437Aqdior7AhxlWV8qtr22fVGc+3gWBQVjFmKa1aW/O4VZL3w8bMrK
         9J5/pZ6zUzqa8oz6Sdvq1q8H+Wf460uWaMnHt/geD2+uXulnHAA+wTcxjFKJ+xtzAl58
         3Zx+rFofbuizp0wEZahOO0UNpaOxNvVQl1rF5dX5EcSxEyU65L2Se8xU0k84L9ATaD+O
         QEph1YFm6kBYe4xwW1tpOJW1PGOxd+IkHzVlIcmEPqo71WP9jDTELTDBBOAGzSsh2qjf
         0FrWBX5Tzy/U4PSKtuNi0hnPfv+ERx41Mep3Oz5ER7Q7Bx7DhxphaH6R3Dc1xunFu5iS
         LG+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021094; x=1797625894;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GTeKghQYcYhITCj+QF5fS/kEl3r39Ox6cRSPyICzOZ8=;
        b=hJvjTKGd/Re+M9ZFRBGGt3qzKgPKtfDEJF84trMh2yd7AeXAMnA1UncFjWuZTfDjYy
         8vofFnJoyNzNVT3NCjQwhISOaSK0ELd+TdccP9bPnlhrcVHufBYzgm+f9yJbRK+NiTt9
         UV4ClCPTZrYHjZ4LIINvJEfpg6ruH1MDUrPRqbE5Vqw8OMtPtwinjnZGVXVC3gfFpUXq
         LcbwJ8RroPRQ/eIi2GxrOrzZVtyaH581IPdZGAJobHsHukFI/EypuV9F9bUta2wEjSl5
         VWYUCvpdXMRAIm3auuOR8jflNmBKm985+xNs+PX1y+S/9VNXEarA0QhTSAb/VPxpeVrV
         aIQg==
X-Forwarded-Encrypted: i=1; AL+hErHjPwkSkm13jMNXfMPHBz0oK1X7LH2xiXNihUBC4dN+o/biI5XJNsnZgMBSUoLrz7cJn8Tg/xGe7V9JxQgLEQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8KaXqeZL2DoxYF1fdPR7foFq9pONQ2bDn4M31UTbA0S2FDJAGg
	jcewKwSqH4HqKN4YMoyR2M9gW8HzMNdXWdoJgJQO/p8MGL15nk+3J6sW9NhXhZZInNQ=
X-Gm-Gg: AZFdTZd3btSGVXJeeKPZiX5enfZbFGVOguKyxFrY6hs5Xb6rToOTknqMsjMiJuH+PGO
	YQLievPzvHQ2JRqlYqgNfwz5o9wRMG++PyOyS+YvsEDdm/hKA1QYIyD7DVB9v8maHK7XqJZDPUF
	OMWyEPLPFWJRXmAl9lx0LSqImQZEygMPy4NWUO77bESoOORDxAMoIZ0ZBQpIgR48kIYxgjFDwIe
	tXWS5d3t8ToXS78T82J1TSe4tDCh/LW+6Zj3EW9v9r+bF5tfSYI6XsaujhQ1BOoFmenYWxbHXkI
	MP9524a4oH3H7l/dgTTT7RcqLEYCf+JcqcQEG0Z93FcgCZjtm0vIiVlrKVz2Zh8FY3GhFu3Dsiv
	NNkAUuubbcXx/QrjP+ZJ/LNnbZoq5ZPvKV8w2yAowvoaEFNrb8isYbXZ/KCM6yreXSRMmmLe232
	ybCXbkRwJtVjVdzKnKofkQ7RqDRHOFv2V9uAsy9Z5Xn6ZIjIFxXxtGW9XcpxzHBdfbCkZsuRTEN
	Vw/DKzggtCkBVCIq0ycjPvEcKKMMruAjlbTDEmH0iNMZKSNZglxXWkBmTFODDpMeQtNRqVrlbrB
	57yvGPshaoVL0t1cZSwqA3n+2DwfC0xbJrWq0lg/JYoTynUlKR5j1v188qv6SRksmO16VqHFtbq
	kfmMN5hK2AaSDvCqOJLs88t6/LbxCi6w=
X-Received: by 2002:a05:620a:28d3:b0:946:f22d:1efc with SMTP id af79cd13be357-94ae6e3d083mr615022085a.67.1797021094069;
        Fri, 11 Dec 2026 12:31:34 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c65sm316156085a.24.2026.12.11.12.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:31:33 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc7HA-0000000DbOh-1nG0;
	Fri, 11 Dec 2026 16:31:32 -0400
Date: Fri, 11 Dec 2026 16:31:32 -0400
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
Message-ID: <20261211203132.GK2497031@ziepe.ca>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
 <20261209055715.GG2380@sol>
 <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
 <20261211192856.GG2497031@ziepe.ca>
 <29512c95d383d2faba71aad42010f703bcc17478.camel@HansenPartnership.com>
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
In-Reply-To: <29512c95d383d2faba71aad42010f703bcc17478.camel@HansenPartnership.com>

On Fri, Dec 11, 2026 at 02:32:39PM -0500, James Bottomley wrote:
> On Fri, 2026-12-11 at 15:28 -0400, Jason Gunthorpe wrote:
> > On Fri, Dec 11, 2026 at 02:17:37PM -0500, James Bottomley wrote:
> > > On Wed, 2026-12-09 at 10:55 -0500, James Bottomley wrote:
> > > > On Tue, 2026-12-08 at 21:57 -0800, Eric Biggers wrote:
> > > [...]
> > > > > Note also that all the HMAC values are computed over short
> > > > > messages. Re-expressing those as one-shot operations rather
> > > > > than incremental ones would make that a bit easier and slightly
> > > > > more efficient as well.
> > > > 
> > > > So basically allocate a fixed message buffer of max size and copy
> > > > into it before doing a one shot HMAC over it and freeing?  Yes,
> > > > we can do that because our longest HMAC sequence is roughly 4x
> > > > the hash size (so a 256 byte buffer for sha512).
> > > 
> > > There turned out to be no efficiency gain with this, and we compute
> > > hashes over the entire command body anyway, so it's easier to
> > > verify as a drop in replacement if the current form is kept without
> > > allocating and cleaning up a consolidated buffer.  The way it works
> > > is that a new tpm_hash.h is doing the switches and with a constant
> > > hash and code unit proximity, the compiler seems to do a good
> > > optimization job at reducing unnecessary conditional branching. 
> > > This could all be moved into lib, but keeping it in tpm allows us
> > > to use the TPM algorithm number as the switch rather than having to
> > > flip back and forward between crypto and TPM algorithm numbers.
> > 
> > There a couple places coming that need to use the TCG defined hash
> > numbers for hashing, it would be nice if there was some way to not
> > have it tied to tpm2??
> 
> Well the TCG defined hash numbers are the ones the TPM2 uses ... or did
> you just want a more generic function prefix?  I mean it's doable, but
> the algorithms all have a TPM2_ prefix as well ...

I'm less fussed about the name, it would be nice if it wasn't in
tpm.ko..

Jason
