Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796663809;
	b=HtFf8yB+q+B6RxsI6C5lgXN2OvTDEk7k5tROMh+zQRVvKJ62QhVvz7/WyAYcbK6Vw71k
	 u3c955mqwRyczyb7vaI1qyEtPV32DVGcL6Zk5GM1xl6Q4M6upAcuoR47oetDE/4pgkkRj
	 ljcOwGuPf9C5uF2KuBKAAyVFhRzhBm2Ey6VPc7oqlkBYJfxEFGz6xwfx82Z0Wjv3b6vL+
	 07prfx4u4SNvb/al1bZiIFohd5ug+Nn7qJU5JgrKAYEtdatsvq5kUZ32CzknQibUrqRQa
	 jST/nragMP3s9D/eLmhcaECxl2ASfEC6OHdUNF4awNPci9yyXu5qZHmANxJTlZ3/DQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663809;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wFJd1Pt5claTfZxhRTkiuisBgcxt5Nza5ifdxZy6VXI=;
	b=prIWmTYdb9RjsDL0huAmaoPaWdaarDAHrEEi8YPBuIEvI6lRv7p1kszmv4hOdfa5ToMJ
	 OlsbwPT42LZGIK/lvWYUNM831Z5PZtSnCcwJ4aAmdBXv+JzNtrPGYrAVq0gqJciIWA6bs
	 0iOAf82czGHhUvwVLFWqBLyADRjmsgVo6d0vkhq0w7kgmg4Lu8PoNpJRrGhkYP9Wwi/lC
	 meEcGuiiVFcs7HjXj9036xoezv2rbGhzS2GtUY2cNV0lqY8O7le2LU+FYflFmIbY3vdst
	 5zTn2OGwOeWMwBPY0ruFHXe+FFM11GVcPfo36DFmn6D452gY4dl3cMP/Yq1AD/GUW6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=KemiX9gn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4356606A31D;
	Mon,  7 Dec 2026 17:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4356606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=KemiX9gn
ARC-Seal: i=1; a=rsa-sha256; t=1796663789; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=JRsFMPtMOWWKTz7BpiM5yZiberUomvk0nbpCYYhOO9RXcSne3ZUsUQ76C0xhJsxxqO9zL/o0ALWeE65stjiuK0toeS980IPEYwZFrVdhegKUcCY0wqhvMNg7sHKwtuN1wuVu814KHQ7qZdaHvNIMrqzRNqMfHn+KbE2ZHCvRq10=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796663789; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=wFJd1Pt5claTfZxhRTkiuisBgcxt5Nza5ifdxZy6VXI=; 
	b=lhRzM1pUAOtQI6Y17qdFJO5eL3swgt/FDi9dCcmjoZLFf+SZFYEGmsins61dX1s+fwqTX28lDH//4Xs3KgOkpZpGWnENbyoY16r9SxYWvJArccGt4DS0Ry0bBAC3sJGyhCGOsLiRkFBd1alKZA1a62SXwv9T5Vj/1Mxp4JIQCsE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
	dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256; b=KemiX9gnClrP+0TOlBQGC1Mu4cWHR74//Afn+kxhYHv8rMlwDdslKjuQG5vuMW0m/Db1RsFrFR3DHhZ96XPkvqR/dQY2gP4WGG9T8ydTkreSTmtSE/urRN/lF7Qc5JSrgwF0wolPnfJ2UJCmoNihxImuLEt6LWLgkFQrLg1FGJ0=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=wFJd1Pt5claTfZxhRTkiuisBgcxt5Nza5ifdxZy6VXI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796663785113323.1241455333377;
	Mon, 7 Dec 2026 09:16:25 -0800 (PST)
From: Deborah Brouwer <deborah.brouwer@collabora.com>
Subject: [PATCH v2 0/2] drm/tyr: unmap regions out-of-sync with gpuvm
Date: Mon, 07 Dec 2026 10:16:02 -0700
Message-Id: <20261207-b4-mark_failed-v2-0-ff64d4da1553@collabora.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBBFf4XM2hpaHgZX/ochZvqSiUh1ikRD+
 HcrLly5PCe5584QHZOLsM9mYDdRpDAkUJsMTIfD2QmyiUHlqpYqL4UuxRX5cvJIvbPCa+kL1FI
 3Ow1pdGPn6bkGj+2X2d0fqTv+ZEdxDPxaTyf5sX/7kxS5KBqsrMHaVk15MKHvUQfGrQlXaJdle
 QMcGOo3xQAAAA==
X-Change-ID: 20261204-b4-mark_failed-fb1f3ab1b97b
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Deborah Brouwer <deborah.brouwer@collabora.com>, sunke@kylinos.cn, 
 alvin.sun@linux.dev, Sami Tolvanen <samitolvanen@google.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1048;
 i=deborah.brouwer@collabora.com; h=from:subject:message-id;
 bh=pSElvdeRQ30AICiuFtvdRjVujT0fMINRr729r7vsGM8=;
 b=owGbwMvMwCVWuULzOU9c7WvG02pJDNliL+8+6drZ8PLa4pS28w/+7Ziu7cqoFnHJ66lJTv0i5
 pnz5xlZdZSyMIhxMciKKbKctTfqEa96b6Q7/38zzBxWJpAhDFycAjCRKYWMDKeUJ3XdY2MW3HJw
 8W5TXWOnvkt7lKZ4MNqc+XMqiXPlw/WMDK+23WrWeTl5SR6zWq+1tqd1jrRD7BO3JxpXP53N2Lz
 EgAkA
X-Developer-Key: i=deborah.brouwer@collabora.com; a=openpgp;
 fpr=CD3F328C177AEF322D9FFF8379A829E70C5E7DEB

This series prepares for the introduction of the vm_bind ioctl [1]
by keeping track of regions that may be out of sync with
gpuvm and allowing these regions to be unmapped.

[1] [PATCH v7 00/10] drm/tyr: add VM and BO ioctl support
https://lore.kernel.org/rust-for-linux/20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev/

Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
---
Changes in v2:
- Rebased on drm-rust-next
- Drop dependencies that are now in drm-rust-next
- Link to v1: https://lore.kernel.org/r/20261204-b4-mark_failed-v1-0-39a5dca6d594@collabora.com

---
Deborah Brouwer (2):
      drm/tyr: get preallocated gpuva before mapping starts
      drm/tyr: unmap regions out-of-sync with gpuvm

 drivers/gpu/drm/tyr/vm.rs | 136 ++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 124 insertions(+), 12 deletions(-)
---
base-commit: 113a13cae8c3e8edc0af77df39aa473aef936cf8
change-id: 20261204-b4-mark_failed-fb1f3ab1b97b

Best regards,
-- 
Deborah Brouwer <deborah.brouwer@collabora.com>

