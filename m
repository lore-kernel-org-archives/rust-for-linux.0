Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205979;
	b=XN4VUGj30Bm/6FJ47/LLo9cze1vZ1NjkIC/41oM+e2wmH88BgZDjP+HrOljqPvkKcOFZ
	 OA3z4n/79+KS0cdMhhZBTJFi9DJLDcXFs0jsDX+k9exw5+tLPCXJzy24hQZDx3lw+Usni
	 Jn3rOntp5XKwNJqHicQDaCL00Attw6RmykSELJ23kXBnJHKAecwGxyiy3i6nHMn+n/N6l
	 3Lv7HnPvOwZUaYz4I/xX2vCwqoRBtvLwTLMnqn1ejS9EY3DhzY6uo/B1tEN6YUbkscJ5N
	 /CGs/Y4dfeB+Dmf01OhIj70Gc9VwfX5niPhbntPJFq3uL4l24VlD/XLRnSgmIk2Kz5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lbOJ8yyUjkgG/9mctefYaVF8Bbnm3pjOeOrRe/hkVWo=;
	b=IbzA6MRGZj0J/IZErEqMgMp5rK2lhZsN8U9VaNE0b/2mwr6EVJprkekmsgvtS+alAowY
	 r/Bqx5hiNhZjwPQcmrmyyMFDIsQxswg8qnaxqP4CNpkCungfOGtxxsT2BQm0lcX1aCVfm
	 LlIzQ39wmi/v3jCF3Q7okSgxLF88gGXZ3SvMsaB0HE4fNyEYb83Aeu1uSQFS/Dg2tf8dD
	 0RvrErTUtSXbpThzlGa4ry0/AvrS5ze1wSjuN5xCM4y5NXxVK0Wy4q+iVEsirrrC7KSYy
	 BkzPaNgDUnDF/12/Uc4a+pTuw4uUdeUiG/Cw7UKzd1w+u5F3HmFMBU31N55UbWTXWFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="FnNZSoO/";
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62EF8606A322
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 10:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62EF8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FnNZSoO/
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a80bd45e1cso71381235e9.3
        for <rust-for-linux@vger.kernel.org>; Wed, 02 Dec 2026 02:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796205978; x=1796810778; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lbOJ8yyUjkgG/9mctefYaVF8Bbnm3pjOeOrRe/hkVWo=;
        b=FnNZSoO/dgiDLjN4E5dJBWLuT++p1XKKgD7dtLXc150gaCnqWrLyQumnd2YCPUvzCZ
         kKPpb3c3fOucCXKjZvTXk3mYEBMh6NJpKDr24+LItCmgy0gcSPoqGtfzEFaldjKk8kqY
         03knXolNKeR9i9MDwxWvm3qalJOdNepNc0q+brsWy6WMZTgaIdDgwuoeWSa+AjkFfuSe
         GR+H6uKEKcNjNBv9vy8vnVgfSx3aXzR/44pyyIR2PPaC9RnN8plm/1M1wEV2uQqV3Fbf
         hc4eVnVaqNWNKPmoZ6NbT+3L4U301sfOnPAC25vyLJUx1+lePsyqy7n99xKStrCWPEoV
         UT0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205978; x=1796810778;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lbOJ8yyUjkgG/9mctefYaVF8Bbnm3pjOeOrRe/hkVWo=;
        b=NEwZRUM8hszwcUnWHstPxJYBtfyU5LD3ZZ3S7tpARmppPYW/Ft5K5J8wviH/yi1RS7
         lhnuJAQthimQavHzIiFgHdHXL3lrsk7BtatDJYn+/PrRe7z7T1zRO9J91CleQk9AiG4g
         hfkYh3uwTRmyjAB1Y8NuVFiOD/vQYioNUv/iCKU+DzsCxZC5LWSEnHInqUzS4PJ1CrX8
         7GlsPwGzdQN2DC3F175PAjudQic5pzCotVztdp49DRNg7mT6mPhcthip16kMQnxWX233
         iJgXUul5fXPs2fmFKlYvOYCaallXAMMoJ+9ab1kqr6rvF5rtA7cqjfKJIB/Vw0Dwt+E0
         sBSA==
X-Forwarded-Encrypted: i=1; AL+hErH7dafVcA0Cma9WUCk4mUnVOOApVC18Wse3HqsUl5I6uEuUQrLfPOIrMhCv+8is3S1ZBem8xbmp+13GKLTGlA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+M1RmjGeVYkjqmwst2tzzkbhODe/h5CpJ3DVKkfsgAMEw3PzZc
	kJVkeaSd5n9KEZnrtRqgoWq8iBuBJxkGmzH5FTtA6pKzC9CYcUTKclWU+7/sRS44CmZRcvfkRNg
	jAuV1fipJoWn8uXwhcg==
X-Received: from wrxo3.prod.google.com ([2002:a05:6000:103:b0:4a5:6c7:9553])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4e8e:b0:4ba:59fa:510e with SMTP id 5b1f17b1804b1-4bb8893014dmr795802115e9.23.1796205977138;
 Wed, 02 Dec 2026 02:06:17 -0800 (PST)
Date: Wed,  2 Dec 2026 10:06:15 +0000
In-Reply-To: <20261202010150.1202355-2-tomo@flapping.org>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202010150.1202355-1-tomo@flapping.org> <20261202010150.1202355-2-tomo@flapping.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202100615.4180915-1-aliceryhl@google.com>
Subject: Re: [PATCH v2 1/2] rust: bug: make warn_flags! take a once flag
From: Alice Ryhl <aliceryhl@google.com>
To: FUJITA Tomonori <tomo@flapping.org>
Cc: Alice Ryhl <aliceryhl@google.com>, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	lossin@kernel.org, mbkchelofficialdev@gmail.com, tamird@kernel.org, 
	tmgross@umich.edu, work@onurozkan.dev, rust-for-linux@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 02, 2026 at 10:01:48AM +0900, FUJITA Tomonori wrote:
> Prepare for warn_on_once!, the Rust version of C WARN_ON_ONCE().
> 
> warn_flags! now takes a bool for "once" instead of bug flags. The once
> state is kept as C does:
> 
> - When warn_flags! uses the bug table (x86_64, arm64, riscv and s390),
>   set BUGFLAG_ONCE in the bug entry. warn_bugflags(), which replaces
>   bugflag_taint(), builds the flags.
> 
> - On UML, ARM and LoongArch, use do_once_lite!. A WARN_ON_ONCE() C
>   helper does not work. The helper would have only one once state, and
>   all Rust callers would share it. After one Rust caller warns, no
>   other Rust caller would warn.
> 
> warn_on! passes false, so its behavior does not change.
> 
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>

(Minor nit in the commit message: powerpc also supports Rust and uses the
bug table.)

Reviewed-by: Alice Ryhl <aliceryhl@google.com>

Alice
