Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336045;
	b=eU1UlT6Z49eKnV+cUa5ynxlTerd0PEZuApV7KopzBLe2JrR99kYgR+eh3QKf8N3QDoeY
	 Ug5IO8YoOowMISLYzDtRKdOG6Hx0BH+gDScSPGJPqKvDd/nMCvQq6OFXiuPYyxgY+YBfY
	 T2Job1d7ArrNgewmpDbeUbz1Q++/UAecgxuJzn651hn9TRZHy/qmAFVnMH8dqJGUIC5ko
	 BllvluTp+gHCDTXqJ/Iig5maqDDLfo0q4Iw10GKiVTVVHG6DXgFRbXzBrHNZHr/lwpzzs
	 3R6vc9tSJdTM+9PJLuAQt/J6sKhrl+malBfV8/22ZoG8xU+9aZIJqG2vRFMXYsUYKmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=87+bl+wx4SvOsYmG9r/zFdvgprPmwT23UW/7Ac9smtw=;
	b=4LcKt20oVzFDP8JvhEZCgS2eUbPTXYhOYTm+NtYIXq8kerO4sapBTjohsekj6ObIMd8x
	 iHl8953a6kM8/2uETeIMO/9v6WeyWuiQVTTeDaaN0FK4YaHlIkwUzpbYdqI3YK5eKrfDB
	 ilAey0/0WMUrSMYKZ9HwFy5ly2vpEH60MOj+Cc3oQ8eiKpg5btBI78wvkBB0pyqmrsfwc
	 FEZ7Gce+Un4dS+9B6ACi4Cah0n4+f8zB3y3BFvLAvUV7Pg3CK2DLLxNkL/J+HLqcl7xD0
	 yin+O5YHauEdDJ6WB50J/Wiea3xULeOo+cBP2Cce0DMHULI4nHlWJCSk/ZzyPbozmow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eflxMoS4;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CD0606A321
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 12:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65CD0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eflxMoS4
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bbe929886dso6518175e9.2
        for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 04:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797336044; x=1797940844; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=87+bl+wx4SvOsYmG9r/zFdvgprPmwT23UW/7Ac9smtw=;
        b=eflxMoS4bUgl7C0wJju+jH+dqmC8JjcV7J5irB4V5aH6XUkxxgkt+XhgEa/A5uMIX6
         uS6kk4vxpGIDraEzSAMZG8SDeMIu+asYEWcNEwThGVfrgycZLvka2bQoiOuuOtQcDOo5
         4T25XMrCFSaioITA5NEQmtVu3x1KFLOckF5JZgM9Wx/wifEcpPa0FAs3S2LvBxzhZhuY
         gOuT9ZeaZF9q5gcI9jvw9/KWnHTCpL+6IMK9hVnmdEhzaf4dc5G/6R2KrV8peh6NxgiU
         ZJyvIYQMux1la0w4LZd2WC9wJkvQ/LoPLZRcZgXYmL4b9N1IiTp+CXgRdtLvWlK/TmiA
         MtPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336044; x=1797940844;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=87+bl+wx4SvOsYmG9r/zFdvgprPmwT23UW/7Ac9smtw=;
        b=X8i59pZVLXkh4Z/99NUTO9T+/ZTM/snXXeYd3wR2B0WMu8zA6FeCK1tkSjS2zUdOhJ
         0xHjrf1XIpc9SVWW3Y9tieGe7ssaw0oiu2ouZVYuhbqLhUGy0MV3THZ4v04xA9ParDoC
         07aBNT5EPQG97e1fwhZ072xPlJ4e7T5NURPwJJwAZ7Iqw3dyP5AXVdMplgcWRaUR/TvR
         TvvfrcqYM1k41+J6Nag39FR3UfD+yoLbulT3ilpkjBl49E41h13nCNu8/r5WnBNHBILz
         +zXJHy2GR2BJ+BZqYcxv0T2fW00xXwWESnsPLxfKnE/tU+1srYfAnE2AUgg6MibVUCRH
         GXVg==
X-Forwarded-Encrypted: i=1; AL+hErEO4YCAH51hj0Ez3876KZsXO43kAW4IwDfCDPHpi4f8vqySiZtBKyBFb7MBwxXPAXLOrcmplj8ofxo17NNYKw==@vger.kernel.org
X-Gm-Message-State: AB4q+uELSnU52j79SuZqafyOq7aw70B1QKdbIb71RtFXJiUCSrlkhBC9
	GTsmoROqUzwELSPcOjMWmcsjd47PlNrYT8poDIK4dDDptHuseYs5NGsgaqWYF8sJQnzUwee5Hpx
	0no41SHB2gmG1dSXWKQ==
X-Received: from wmgp16.prod.google.com ([2002:a05:600c:2050:b0:4bc:1bca:b9c8])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:8b08:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bd8c507e26mr35597635e9.34.1797336042441;
 Tue, 15 Dec 2026 04:00:42 -0800 (PST)
Date: Tue, 15 Dec 2026 12:00:41 +0000
In-Reply-To: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215120041.2806444-1-aliceryhl@google.com>
Subject: Re: [PATCH v5 0/5] workqueue: OwnedQueue and ScopedWork
From: Alice Ryhl <aliceryhl@google.com>
To: Tejun Heo <tj@kernel.org>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Danilo Krummrich <dakr@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>, 
	John Hubbard <jhubbard@nvidia.com>, Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

I sent another version of this to address bot feedback:
https://lore.kernel.org/r/20261215-rust-workqueue-v6-0-9143688862d7@google.com

Alice
