Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683584;
	b=UigSmQQN6PGMH0bqFbZ52fIPMwY4qHbvAE/llroTAtorDNhWsONGCtRJjW8NH8U1nos7
	 UrNCz5s1f11fcQsCKhuOAuBk0wMgzRB2ok0Wk2KTuO9C6LSgyql7alYjOefwSf70mXSR3
	 KqQlkerxVx6388hssbVlpP26MFiAPYTOKYdAoxWSDuZj688IYpKIaqhif+iPo3a+g23aE
	 fbcAYNsnOIh5HPjvdku91y9nH2m1n5AV1nfpujqXskJO51bE3r4hvFS4SqyiKBBiMVGid
	 VZEu8Olb0x3AnvP4dZXrV+5/B5PccDBS9YdgvNkJ0q0epmh84Sy2mrdLQ8BeziwuDmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GIRYjjj1CnQ93m37fnGFrTi0MCPXOVfRLtqAb0kOnyg=;
	b=4riBc9EEMYA0/BcM341vKwqLEch4RlEMMQWGLcBXOyi2RpBlSmbE2UhooLQKs7+af5uS
	 tjoIv4YAF7wcicc8ak1eF/6RXYBclB5BDwSz0Dh86x+Y/+KA1VkrOfQZR0QiXLH409qjC
	 L6w2knbEJUYa4NSTXn+dF9XaomFrTLBO6GOVnUPwM8RNgC5SBS2LsbdCRINLMoqMonbEU
	 xStIT0ngnflrJAnjkD9uTjPSASC1d7zpUFS1XQC4wk/3p7bQFqlt03VEmPvb4CA+V3WgC
	 TucymiMWozWIz1lNqroSN6f6+f0AxbDJ8gt4e2cvN2Lm+2qBTIdpu+h7q3Nq0CxfX5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e43Sk1RQ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B9E606A31F
	for <rust-for-linux@vger.kernel.org>; Thu, 31 Dec 2026 02:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B9E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e43Sk1RQ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso63098765e9.0
        for <rust-for-linux@vger.kernel.org>; Wed, 30 Dec 2026 18:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683582; x=1799288382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GIRYjjj1CnQ93m37fnGFrTi0MCPXOVfRLtqAb0kOnyg=;
        b=e43Sk1RQrWZTt9u3a1/1+zB5aivG6n6Sqk8Hx3IR3vE1R5yTr8IlJmI50zjTZZDaEb
         ri3AcVtNoDEjY6V15FJPq+AcMtYZ1gJPRCFZ6lTlcmzKMk22Hgmmf3gu2W03ujudl7u8
         pABcoktDwzW+2KS76HIufRU90Icaa+aFrCZEKvmGEY5y5M3royf6dvEJ+AxWoIP1+WmW
         lQ0KrpAMgF+FyYRmXyWYqKD4XOkALmyCjWrVUZDvG8Jod+kiS7sgEd5J++t04nmJZYwr
         hjL8a7xZ0P2T6qzb5Zu1R3ktDCXdcOD1Kkjtj4tebSlpc7F7KrlAg5e//xsWzl5BTFf/
         Ibcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683582; x=1799288382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GIRYjjj1CnQ93m37fnGFrTi0MCPXOVfRLtqAb0kOnyg=;
        b=WX93IlNV6hb8wvavRs9+IxjIiLphALZfHwJWt3G3zPzvPaAUrvGHOMOlWTaYVYUk4J
         DHrqQ9fcu79hFMS7qOhg4EN0DdfjSRzYlZ2W7TneaSvsWjF2bAO3H9Z4cE3uAMsJcA2F
         UOj6HsoUZZ8zw3cc7GHZKtd+e0UtbEpEwtev2uWBhOz137E8TefWZ/jrAkifdr6v2gt1
         0+h9kr1Exy9gn1U7CePUshV1bntXgIL0abHj8gZ62VRtG7wmn/VzCX51HWucJqwCLzfu
         9fLoGppf1y0KzTMtgdRaxaSmfCdLsAp2bHLo5xLYDYPVE/nizaWS2QIsE2ZFm6os2kLl
         ub1w==
X-Forwarded-Encrypted: i=1; AL+hErGA9y68LD6Fu3g+Iy3YOwKCtV8ES7dkX6TtvY0AJD8AW7YpFtwBKtYC+1XPpP67Xd7R0qa8Vi+ETI0fv95mdQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFqX6g6ogG8C3IuOtHe/oBrLGdfTdk1OKM5JYAw9D5eJcfTF7Yr
	/UBePlVkMteGjHEqHJhu+zpsitEH3e7UVTCaoXkrMfN24LLJJtDVvhep
X-Gm-Gg: AZFdTZdq2oBihBcQMxVa1djpBr8zgbX6iJZORHFmdkUDxZf10Wxxdg+l5WkuqdtG4XY
	QjYKF1TgKoSzo9b/lgy9XYb6QM8su7/+8UNoR4zP0FGBJB7lkTS08n8/wz+PtQGh526khs0jGM8
	TTJiX6fSYaH6rWXckql24bTiBjN866G+g5ATJmghM4Y1E/oVZvyOfBbR65lqDNXa3wAnd8gjmtA
	NrjN16aYchDHH0RGDAlhlrAlXaUXj32rws5Heah6PGIRtaOlGzAEUDHL9az4ItUDLqB+lrAJcUw
	5u6/U4ANn/OLCGOSgNJirSOHQOC8AxWoAr8L4hTmRB7NCKCzNLVwHxnCsXkb2pc8XriD8qgXWqL
	41uQsdvno1dAOgrABDCuJ89kXAmgBd1froruwgw5xm2m23hxBDxS9lVVfQHW1LvdI0poOKInEvd
	2icOWgjwiUuYI+qYRC5MY4yHadyxdIzmeYX18ZG5MBkndEt21LGPPe2Oylues+bzZ0Ig4MJ24Fs
	54X3lcBSARdxUW7Px/7Av/2HqtQB9aU9ek2KujLCxDdvI9jjlpSRHwfEB9Oi38Tfi+xSrCpsEGy
	aI8wITmMNJOaQIEq261jnoMV89C+issbAxd+UvykfG9JCK9J6z0QdmnAnsz3OmDJaDnsRxfPPB5
	BIjHXKdMDmgQfXC8DB7PsLUdu1ArUV0dPyWTa97Xa+Y2EseumqjYPXUAfVvr3qT2EIGQImkLd+0
	n/
X-Received: by 2002:a05:600c:4e49:b0:4bd:c0f3:c07d with SMTP id 5b1f17b1804b1-4bdcf88fbaamr452407835e9.6.1798683581528;
        Wed, 30 Dec 2026 18:19:41 -0800 (PST)
Received: from kube-dc-bastion.. (static.47.218.99.88.clients.your-server.de. [88.99.218.47])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf43731596sm59832995e9.3.2026.12.30.18.19.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:19:40 -0800 (PST)
From: Bohdan Tsap <bohdaq@gmail.com>
To: deborah.brouwer@collabora.com
Cc: daniel.almeida@collabora.com,
	aliceryhl@google.com,
	dakr@kernel.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	ojeda@kernel.org,
	boris.brezillon@collabora.com,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] drm/tyr: add missing newlines to log messages
Date: Thu, 31 Dec 2026 03:19:37 +0100
Message-ID: <20261231021937.1075676-1-bohdaq@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <azV8XFvlW4uI4ULd@um790>
References: <azV8XFvlW4uI4ULd@um790>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 30, 2026, Deborah Brouwer wrote:
> I'm not sure this is correct. For example take the dev_err macro in
> device.rs. It calls:
[...]
> And in vprintk_store(), the dev_info argument is always non-null along
> this path, so that the LOG_NEWLINE flag is added automatically. And once
> LOG_NEWLINE is set, prb_final_commit() runs.
[...]
> So I don't think these changes are necessary? Or perhaps you have
> observed some different behaviour?

You're right, thanks for tracing it. I checked vprintk_store() and the
dev_printk path ends the record on its own, so the commit message is
wrong: nothing is merged or delayed, and I haven't seen any such
behaviour.

The only remaining reason is consistency with the C dev_*() calls and
the rest of the Rust code, which is the same reason nova-core gave in
commit 654826aa4a8f ("gpu: nova-core: add missing newlines to several
print strings").

If that's worth having for Tyr, I'll send a v2 with the commit message
fixed. If not, please drop it.

Thanks,
Bohdan
