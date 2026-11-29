Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795948512;
	b=H27fxpg4JEGQ2vZb9lUfm3QgvEx25AG96Cr6/ZzaiG2Hwk5OwpMmGbPjZYgW2+ZhGR42
	 R0lwZnYjgSmcyQwi+ixUQPN6f4krw1qxuGeHDdpzHZwQHPdipTdBJpS3KAm1JTBO5qrB7
	 ZqYkflGx6+pkky3oXKwZhLd88ULvfM/im10bnytqUzHzLNY8pFVpJxsAJdY14Y3sOW03g
	 CleaYAWsdueIxNw5bQt0sXrBDUDrCZfhhLwFekkt3dc5oXLixlx8mE2idF9nqszAk9sNW
	 15chV3iOi4SYj2oE60MEIlR1KlPe28Z96clrwGuCp7esYvaoxAxalsP/Q53Phi4docg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795948512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=FV9sMeWDBe+ioxfj+Mldy9DgK6toPnhzOuMBGxdLR7U=;
	b=CBKeXqUC7YxJfWe+Jde8FxsJlE87VFAqRiUZMPdPFf/Osr3ynrT32T+Q3rPUIOB50jHc
	 X31CuoMIDzr69D9q39W5M2EsQCYpqCHqWjAOZPk9gZuGe4k9C8cchma+xQUX7jnTVj8qa
	 a+2xjSa3yXUulv/56wHcqKi6/NNuxpJq3EM8Q0ZotKI32Znw8cWxfi23M066BM8ibLDOR
	 9PP5OB4129JEBu51yX2cgHMUyx/4s0/s0L9mOwj6xebFQ7+VN6Hs4Y09HhheVJUTZ98yG
	 hxLpfdLJf5Vmbd19bhoGqClzXIlG6QON9Li/rwiPBdAYTRMGd91K+ROJ7uwso6QkGpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CdC13hqS;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6FFB606A327
	for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 10:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6FFB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CdC13hqS
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-49090fde23aso5586314f8f.2
        for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 02:35:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795948510; x=1796553310; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FV9sMeWDBe+ioxfj+Mldy9DgK6toPnhzOuMBGxdLR7U=;
        b=CdC13hqSC/SSdz+m7WC4GMxXPn0jyFQMvaj2U/V9WPf6g8eGt+8+NX7+bC9VTc3eaW
         EAQOswvMHZhvxM0TmiGgVKcX7ypQbS6RGe/M6cVYB/SBzKqogjZ3rsTBkK30Yw8lIDQZ
         TOwHdL3HbjsE5DIQ4fNsB2Qs0c+GaQiTCkkgiXUAX0XJfapyLCwJ/ZxtNZnsHtKU+Rcx
         6u3VGI0hnHcnzgpdgWq4osxDbt6B8g1J/EOT0jV1ePiTBzU2AdmHb71yJ9ZKD267arYY
         BWQ52ZUAlU2M7w6sRZryrJq19c3yFqmugZx2wLNJ6Om0FUOR2CB8ZYfCAO+jrJbxXUTh
         Xcyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795948510; x=1796553310;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FV9sMeWDBe+ioxfj+Mldy9DgK6toPnhzOuMBGxdLR7U=;
        b=A2EOuDdxJeQuJpKASUMMe4chk5bvZqLLdfswhGOvHsqDP0gXJF1WWXkfjbGyW0l7QG
         MyEsEJp8OiU9WC8levng/v/YcXMeqfbRBWx00rZHtnHefrKB6pCI+cpBv3GEm8vRFSuT
         WDdDHvizyhaeJr4KUtWaq8KUF+imOMxO/h8q4rI6IJDIP7Hjaa6gZyk+O+wTrr1xdEfa
         QWF9jRInHoXSL09stT9k9VWVPbMySrvddp8bGEDdvBxQSNmd5LkNpMhsbldONafanO7b
         u2V6vl9J44I0RoS5J3rnMCQIK5t/6AzQOFVxTCzROv/iLdDEsSwuAZlIL3Xddty/AJbN
         FmUg==
X-Forwarded-Encrypted: i=1; AL+hErFdDZegNHDRvxunbhNxl+Ns+C8SeZilV7zVoyyXRau1OJDTZSTZlnIMozXEhbZpKwwow6E0WOp6LDkDTIoI6g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/em7sKPmpqNTVBbbxwM7v9V51ghfcTCYjwKk7czThqBSFjna3z
	tRiFo+8OXvpYrkYrBWCyv8Aa84vGdyTi4q5BhYtCkxcB8xSrSrcQG3md1PLKgaMQonHJY9QiFEG
	+x0+nRkeNBlTO5cyU/w==
X-Received: from wmbje17.prod.google.com ([2002:a05:600c:1f91:b0:4bb:5e69:8177])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4584:b0:4b8:4af2:88b3 with SMTP id 5b1f17b1804b1-4bb88817aa2mr619331185e9.22.1795948509826;
 Sun, 29 Nov 2026 02:35:09 -0800 (PST)
Date: Sun, 29 Nov 2026 10:35:08 +0000
In-Reply-To: <20261128175715.28169-1-adhyanshverma2010@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261128154512.145762-1-adhyanshverma2010@gmail.com> <20261128175715.28169-1-adhyanshverma2010@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129103508.897811-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust_binder: rollback node refcount state on return
 command write failure
From: Alice Ryhl <aliceryhl@google.com>
To: Adhyansh Verma <adhyanshverma2010@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Carlos Llamas <cmllamas@google.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Nov 28, 2026 at 11:27:15PM +0530, Adhyansh Verma wrote:
> 3. In Binder architecture, an -EFAULT on writing return commands to
>    userspace indicates userspace memory corruption or process termination,
>    matching the upstream C Binder behavior which does not roll back refcounts
>    on return code write failures.
>
> Please discard this patch.

Agreed. In general, if userspace passes an illegal buffer and gets an
-EFAULT, that's fatal and we don't need to be able to recover (as long as
kernel state is still cleaned up safely when the process exits, which
Process::deferred_release() already handles).

The same applies to your other three BR_* write-failure rollback patches:

- rust_binder: decrement requested_thread_count on BR_SPAWN_LOOPER write failure
  https://lore.kernel.org/r/20261128153719.143637-1-adhyanshverma2010@gmail.com
  (Note also that C Binder does not decrement proc->requested_threads on
  put_user(BR_SPAWN_LOOPER) failure either, and this write can only fail if
  userspace concurrently unmaps/protects the buffer after BR_NOOP was written.)

- rust_binder: rollback freeze listener state on BR_FROZEN_BINDER write failure
  https://lore.kernel.org/r/20261128194856.53717-1-adhyanshverma2010@gmail.com

- rust_binder: rollback delivered_deaths and requeue on death notification write failure
  https://lore.kernel.org/r/20261128172738.11747-1-adhyanshverma2010@gmail.com

So I don't think we should take those three patches either.

Alice
