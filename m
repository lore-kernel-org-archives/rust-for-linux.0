Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795948562;
	b=Pk7jcD6Do1C1aOLSaPBIPi5QEHLVkwSstjVDb2w8teZo1HzoSu5LsDvg0u4IiMi/pnur
	 4/e5MeVcA8OD52h61j4CoSpy1fMkCPv3vmI0aTx0xioi9FbucE/5TJN2KQpIOAbbgfrZF
	 eF4rD+3vXgv8vpBI9w1rqDNd2v7hw18NIUYJChSOBBiBJkPC6LLnsHG0Ax1Em+O5arDKV
	 2EgJBNz4WN9BxFxn4Kjw67y4IqUrh68yBVo3CfJEmKOMpNYcL4ekLB1TBKbtHK5Uy9OPH
	 5LUUQQMOYyZ80UxZFnFNqOabXqq1SS9/EqgLakGdlTDXziagmzRvyWfqncWStSlkEvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795948562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uazbbgNwEruPeLwiPYck4COTfabYotEdsp9t2r2TaSk=;
	b=jsIEYsuccGoukXsHqQs3BNT9dJZQEMcI9qk7nvomHxTikkUWciCRzeTJhnxxevydO4fn
	 m1Xy3nzLR5bDXavMzWAhX8RElxJmAsEaxQbXFIp17la4Bf2oeL354/Obyemy9gHrRQPDA
	 1TtbCtsCvL+6SCRR31zzauR9QX3Vynaz6d9nuPFlxtN1SVYy9sfwL+D8hxhe7iXIZJUTF
	 +var0N05mHRfWteixDyrbodq+IUCMHlH1E1XCxyDutf5+b/7m2O/yGBhN+utSbSAib0DB
	 OCvz2m8sTl8z4vSxmlhnkHzoNzPQUqDBu1k11MwjWPvE2Ylpa9exPzCvH0sLEM+XM2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aJSkHqEU;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA490606A325
	for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 10:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA490606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aJSkHqEU
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so23280085e9.3
        for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 02:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795948560; x=1796553360; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uazbbgNwEruPeLwiPYck4COTfabYotEdsp9t2r2TaSk=;
        b=aJSkHqEUJKuedZ9UgzbpmyFFxhkHh2adl6JY6Q2BbpPFxRWw/60+tngSPJo8hwR2Ts
         4RXd/WSEIOvUw8XUtN+SEu7od07BSjduwU+42twlfmK1dw+L+AI7xROgCPov1lsAd6ne
         2cRBXNz1JZSG2XUFLX1NYJ+EGtSE9Hx1oTQ48G8WGy9tII/aFzZHHU19Sa7wUjywEhNR
         H+MU6IUQCCJQjaNeZU6k8L0NQapWaFmHOXlpg/THkC/AZ8tND8RqBGb7sToje1uml/YT
         qk0TKsFcF+kkyWYfplkBSeDr0xEcycQNAYSTOwmH3EVXqeZCzH2megDd8N5OuYA79adn
         T6uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795948560; x=1796553360;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uazbbgNwEruPeLwiPYck4COTfabYotEdsp9t2r2TaSk=;
        b=ND9C/KT0f+4E0mP/QJbOnyZ7ZcOo3VMY9AAHEdGXyPoMszFZuvRSVvNIMYhM7F76V6
         z8GPcFPitquJRUP1cqSIpX1mr+CglVayOJQddOaBjweQkWFONLan7pmmieMgrevKSWcg
         FiuypoU2bzHjFcsYI66oeSQ9YgV6DMgMOeL0gyRpt+VxbH4SYQa9Dkj3VB7ag+omSoRn
         K45bnWKNlrdocMUKAaomF9QXY3DrVuFC6xpcJEx7G9vjyWrJNMLspLRqjQpG+s2V+FLp
         uMlPgP18cPvdG6LVI/7IjEJC+o0qIcfhpO9QMjBq7QqFQyaB0514B1zBVsc2iTPJ3hum
         VrBw==
X-Forwarded-Encrypted: i=1; AL+hErHVrQ8+q8lojNxLcgl2/kFSUHl7PCA6pgJWxa4HyApgBrIVTXX1YQz7TNT7Ahg6FAg1KZc8e05a1lmGt8FUTQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+g81dot80QYC+k+3QUBmMUH2eGmwLUd4OAXX9NAvB6qPzrQ3KQ
	kWJOgru0gFWjA0yKxvbVYzo4bMZmPmjxjIciV/9LSjyrimWKpqtOM8ujwoXtmhpE/7KZTjkOgMG
	x78ImQCmXaPvDBNAhMQ==
X-Received: from wmdd17.prod.google.com ([2002:a05:600c:a211:b0:4a1:e925:1a39])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:45d4:b0:4a2:84c:52f3 with SMTP id 5b1f17b1804b1-4bb8880988cmr625169685e9.6.1795948560247;
 Sun, 29 Nov 2026 02:36:00 -0800 (PST)
Date: Sun, 29 Nov 2026 10:35:59 +0000
In-Reply-To: <20261128153719.143637-1-adhyanshverma2010@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261128153719.143637-1-adhyanshverma2010@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129103559.918379-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust_binder: decrement requested_thread_count on
 BR_SPAWN_LOOPER write failure
From: Alice Ryhl <aliceryhl@google.com>
To: Adhyansh Verma <adhyanshverma2010@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Carlos Llamas <cmllamas@google.com>, 
	"=?UTF-8?q?Arve=20Hj=C3=B8nnev=C3=A5g?=" <arve@android.com>, Todd Kjos <tkjos@android.com>, 
	Christian Brauner <brauner@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

I don't think we should take this patch: in general, -EFAULT from an
illegal userspace buffer is fatal in Binder and we don't need to recover
from it. (Also, C Binder does not decrement proc->requested_threads on
put_user(BR_SPAWN_LOOPER) failure either.)

See also: https://lore.kernel.org/r/20261129103508.897811-1-aliceryhl@google.com

Alice
