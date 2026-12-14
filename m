Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284623;
	b=CWQ94+vf5ZgDG+FZOd+baD8IsdKHmHNqp46bSfo/6E3AF4e8vjmKKgTwtbrPlOpSUEFN
	 cos06SilPe13VqON3l1ye6wtf7eeM9Y6m8WoEKdKijpAH72gwrIi5jtWWoO+2psfRoCpC
	 mDPlQUSKK5E6iKNFrTyD4VT8PPmVjv1Ld8QA5/hUnOhvpN0o7p31uZg0WfTNO7hPzWVVa
	 T0dPaPTGoKuB9gUCHY/T4HD99wN/aLV3dHU62LWD4sM47vlhsGP4XH0FA5F8pRmrhKpV3
	 Nk0s7+Y4ztV3hrSxgVRoSMtb9v+Nz+OARf5NfMLNjKNUyc9gn2vXIwEyJ/LAoCEFmEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VvlyMY0bDTeFeDIh4B5HE36xja4Vw8dlpA0azcQNy+I=;
	b=kM9Y9RCPak10JqPSzglco1hMP9KeemEbw+mhAU0HLccn3n8wqqOCav/3H5GkvcdE1Zw3
	 CJn9lLey9eUqH4XIiqWsSd9CtddAWHSqEPOlDFLKLre6okn6QVTwsEtrEuEA3RlbHc9UW
	 uWgSTuYgxO77ctSPw+pkI+tv1yGM1V5VzQjMiSvnnBlVqFX2gWYwVrsE4CDZ041LbUJlB
	 t5KJkmORpbAmzbPhHr1O7vdxjRZfdwISwStcE2ASyiMRMkxJGhrh1TaC9B96Sg22VNtva
	 tcHeiQCEh92MjTLZCW6NS1E7BaLRBT47cd5c+OgOBb8HMOiim/xfCRPT8QwpifM8pGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=luLWBQaX;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553DC606A339
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 21:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 553DC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=luLWBQaX
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so621595e9.2
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 13:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797284622; x=1797889422; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VvlyMY0bDTeFeDIh4B5HE36xja4Vw8dlpA0azcQNy+I=;
        b=luLWBQaXB3QtPNfftRamuqRfgk3o0A5qiIr+kohZbwL21g6p5vij2GDGwD5LH76J5x
         JOhVwrxYPi9E9xiBi74ELyni8UMZC/j4tRBSVNfDXmQeVMtdecL4wCtbAevcj37+rN6J
         A8wo/BX9NtTn3OdNvA6X95VHUX3JyWLN691gB9HbcB4pOTSfYglzyaTYAKR1Tj6Ukwei
         O5XR9U3tpHBa6PLmhltxpiw7E3L3klS1JIox0GZbiIE2D9ZyLdqTv/OtJfO5YijfzjfH
         ofLJqyQmsonoyeXiKxi1oMPH6MWvfqw07ouRJCfh7wQCrbA9pBDq8i+XUoiTEMb6cEBz
         r0sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284622; x=1797889422;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VvlyMY0bDTeFeDIh4B5HE36xja4Vw8dlpA0azcQNy+I=;
        b=tgQ3vrXGTD63+KMj1yY8ZxvnBwVbCyo5MdDjuJELfJjEBjOqJ0VAKWOzfb3HM5Tt6b
         LWucg4P5B7OnJsC/m+yqFvzXV6IF9N12f5i0kAk/fStGxhq3XsaofQPH8nrHWheXAwK9
         7dGbCmIti66Hku0iGUOBjJoItn/DlLdZ/KrmtftVoENE8a6fg9aYnWEyBxmaJfEtcbxz
         SCmeuzbis+9YGKC5LpS89lhtQ2rXMtkx1mhgkw2taiuajWYksjNC3pHJeoUDFCwbZd18
         xjAUaSQPOIfoPu8f6zF4UJk0odS7DB/zKKREDAZIxSHcVj+eerKYXIKrxEqw27TZdnnd
         PT9Q==
X-Forwarded-Encrypted: i=1; AL+hErG8UPW51T0bS9vqv/as0Ms6guPElov2lANhZP410g8KAE60PH5Gl+9tA4aj0pCDHBM7NzKB/LjZDYhxn9Rd8Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+NhT4qTcAueSJ+c2x0ux5dQVC5JDewUR5q0jKZhfLNdv6AZk/X
	UR9C9Ge6hZq9DlVHjBfnQ8pl9dRAamFQsM6CDHaa7jS8TJLqcnMiQCNGL2ytzxw8G8xLMzUxK0L
	A4eMy9ndGNgYmJ9iG1A==
X-Received: from wmdp16.prod.google.com ([2002:a05:600c:5d0:b0:4bb:5bb3:d15b])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:1d29:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bc3686d34emr148001055e9.6.1797284621532;
 Mon, 14 Dec 2026 13:43:41 -0800 (PST)
Date: Mon, 14 Dec 2026 21:43:40 +0000
In-Reply-To: <ayAfScldC2BpU4qS@tardis.local>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261126-condvar-finish-wait-v1-1-296b5a05045b@google.com> <ayAfScldC2BpU4qS@tardis.local>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214214340.1448666-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust: sync: condvar: call finish_wait() before relocking
From: Alice Ryhl <aliceryhl@google.com>
To: Boqun Feng <boqun@kernel.org>
Cc: Alice Ryhl <aliceryhl@google.com>, Gary Guo <gary@garyguo.net>, 
	Lyude Paul <lyude@redhat.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	"=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>, Miguel Ojeda <ojeda@kernel.org>, 
	"=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, Wedson Almeida Filho <walmeida@microsoft.com>, 
	Martin Rodriguez Reboredo <yakoyoku@gmail.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 14, 2026 at 08:54:33AM -0800, Boqun Feng wrote:
> On Thu, Nov 26, 2026 at 12:32:00PM +0000, Alice Ryhl wrote:
> >      /// Performs a single non-exclusive prepare-to-wait / finish-wait cycle, calling `schedule_fn`
> >      /// in between. Non-exclusive waiters are all woken by [`wake_up()`](Self::wake_up).
> > +    ///
> > +    /// `schedule_fn` receives a [`WaitFinish`] token and must call [`WaitFinish::finish_wait`]
> > +    /// before returning (e.g. before reacquiring a lock).
> 
> I think we should be more accurate about when finish_wait() because of
> its subtlety, we want to make sure 1) it must be called before return,
> and 2) it must be called before the `schedule_fn` doing any thing that
> might be blocked (i.e. we need to restore to RUNNABLE before we go to
> the block path).
> 
> I also tried myself a bit to see if I can come up with any type-checking
> solution to capture this "must be called before blocking" requirement,
> but no joy. So I think we can ship with the current design and improved
> documentation, but we might have a choice to rework it a bit in the
> future.
> 
> Thoughts?

Sounds good to me - thanks for the Acked-by!

How about this wording?

    /// `schedule_fn` receives a [`WaitFinish`] token and must call [`WaitFinish::finish_wait`]
    /// before returning, and before doing any potentially blocking operations. This ensures that
    /// the RUNNABLE bit is restored before the thread goes back to sleep.
    ///
    /// As an example, if the closure acquires a mutex, it must call `finish_wait` before locking
    /// the mutex.

Alice
