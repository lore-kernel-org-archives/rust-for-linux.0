Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272268;
	b=ywYJkZZtg+2b6xM0jjf1dJJzvSc7ckek3uuvs8eme7wf6l7HA4Y4VDO4JEfcmsUVK98o
	 i6od0g1ZbS7xXRsMqq2id1ytqTgiVZsBxTRu/VWpQuQGzqYUdoUZRCeVX8F8B1jiDowUw
	 /du9LTH861VHZ6xt6veoGQRfABfMI6+G0rNVSi66r0kjtmA3hCdJOQIKzJWr9H5F9rS0O
	 pwSU8/qvvNKdtsKMu9Y18PK/G5We72fbb1L03sBFFyFuSdGjUujfv4QSGHZx0r9EPpQfh
	 PiQGw2A/q5JYphtrt91W4Z5q9eB8kIyA2bYJxFobNBJWE4kqvmhjya9HCJSbrpCEQeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GiEHJ+ODr1KObD70CpTDGtH9YXUGMSFdKjQcitstTwc=;
	b=hxMM4X2yB5IfqRXbq75s96cK4m13KJvQ1iK0i9dyhnSToe66nNrs+YhjvQfb58sBNcqF
	 ka4yMHHJo5ZZ5oQRoWRxAEes1QXwx62ofrOcOxgmtgcb+YaNOjqKdalhriuIVFujOvPSr
	 U8zJGgL80EDIlj+VQa1FACxJU91uULGauPZbVr0ot3wf2cvOEttycNu/URrdpZV1g3lpK
	 HKqYxMNfs96NG4yW/ex9jFQXxHNsVUxEjk359NQ5QjsUcJB856mr3OuqAARM5PP+P6IDO
	 gPf3SkWVif61ibg7tihrHs6tOp4bX25T27yauwnAIs7OGoe8J2HtV97wU2vUjPHa2YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AeGQQLXt;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98EB6606A31D
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 18:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98EB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AeGQQLXt
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4915ba023d4so2221696f8f.0
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 10:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272266; x=1797877066; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GiEHJ+ODr1KObD70CpTDGtH9YXUGMSFdKjQcitstTwc=;
        b=AeGQQLXtp8BCTxDhCFMnoN32qyNAtfZhzawVgOldg9UX84TsptjTh7j9xIK6D7PhkL
         MswcbigQ8ZEGFyNtzrfCB+SoSMBbhzVzBvmHR9rIm0C8e3R41wJ47yIvSAq90EXGs0O/
         jSMl46h9bhT3MzOmiEGc2OSUDVV7gPBKhLK/lmwRqKPT3IwQqY3GciS+D7/imvqygjNG
         0Y9ryQ1LqH9mmzvv3wRkCIdVE0KrlDcm8gznQr/mJIq6bkSQhKC0xrMMs0kB6TGFU/sO
         0G3O+giQD11Cu5FKFJz82UjJ2B3985M5D3ME6akebKf6fJeHRZPqMBKXl6jyUFT2DwzU
         OlOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272266; x=1797877066;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GiEHJ+ODr1KObD70CpTDGtH9YXUGMSFdKjQcitstTwc=;
        b=1qzEwxwnJcRk8SCu88Jb06PAOy8BUxIAaL6PvuW1UvcrwwxCffRUycmYZskafr1dwC
         rlfjX1BelvHzDjfAUiiggejAZkmMdOJ9oQYAtGynK7LLhyywuPSHMtmBY5Ccx2ubFDGx
         TXFMTvLsBQNzA3bpSE4qeMLREmT42lPKQRFTQZq7mjxjuTMqXTdTpE7p4/k7o7f/EXCV
         WbzY19IaqHeGPvHBK2MnT5fzEdWmB6r5RKXV9Jzr1AfC4lvkvBVGZxT5F09awQWDegWc
         OlhxGnv/C3taQ1m9x2LLbvRMvhIuANOWI4184Ws7SknLDMPQ+CcmPZ84gawT6aWwBf4R
         Pyiw==
X-Forwarded-Encrypted: i=1; AL+hErFr7uD4MHU8XNVOXQa30tiiCX03/RaKhT8lWvYIXBmf5m8kMXMbn8bGWfb5NWtWkVi4oHL3/kjk8iDdlXhQag==@vger.kernel.org
X-Gm-Message-State: AB4q+uG5qqLvPPQ4USshuxRCtz3iOePjL2y6X6aotGdxpBgIeG6C0W3S
	zeRCChOzNy5RveVYZwHejwIOEF+u0x0WxozJ6uRiBuwAjqCjVol/MauH8rUfr9AjUBAVzgXTlcX
	vYzdsGELRmXdv5rGPng==
X-Received: from wrjd4.prod.google.com ([2002:adf:e2c4:0:b0:48f:c51a:3a5f])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4285:b0:488:7496:15b5 with SMTP id ffacd0b85a97d-4e4e837ecc8mr11878910f8f.47.1797272265590;
 Mon, 14 Dec 2026 10:17:45 -0800 (PST)
Date: Mon, 14 Dec 2026 18:17:44 +0000
In-Reply-To: <20261210-b4-mark_failed-v3-0-a5dbafa06de5@collabora.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210-b4-mark_failed-v3-0-a5dbafa06de5@collabora.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181744.1219519-1-aliceryhl@google.com>
Subject: Re: [PATCH v3 0/2] drm/tyr: unmap regions out-of-sync with gpuvm
From: Alice Ryhl <aliceryhl@google.com>
To: Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	sunke@kylinos.cn, Daniel Almeida <daniel.almeida@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Alvin Sun <alvin.sun@linux.dev>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 13:40:33 -0700, Deborah Brouwer wrote:
> This series prepares for the introduction of the vm_bind ioctl [1]
> by keeping track of regions that may be out of sync with
> gpuvm and allowing these regions to be unmapped.
>
> [1] [PATCH v7 00/10] drm/tyr: add VM and BO ioctl support
> https://lore.kernel.org/rust-for-linux/20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev/
>
> Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>

Applied to drm-rust-next. Thanks!

Alice
